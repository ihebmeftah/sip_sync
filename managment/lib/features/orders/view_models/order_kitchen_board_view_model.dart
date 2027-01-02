import 'dart:async';
import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/paging/list_paging.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../../products/view_models/ingredients_view_model.dart';
import '../../tables/view_models/tables_view_model.dart';
import '../../cash_register/view_models/cash_register_view_model.dart';
import '../order_list_day.dart';

part 'order_kitchen_board_view_model.g.dart';

/// Open tickets on the floor board, plus which ones just arrived.
class KitchenBoardState {
  const KitchenBoardState({
    required this.orders,
    required this.newOrderIds,
    required this.addedItemIds,
    this.live = false,
    this.registerClosed = false,
  });

  final List<OrderView> orders;

  /// Tickets created after the board opened.
  final Set<String> newOrderIds;

  /// Lines appended to a ticket that was already open.
  final Set<String> addedItemIds;
  final bool live;

  /// The venue requires a register and none is open.
  final bool registerClosed;

  KitchenBoardState copyWith({
    List<OrderView>? orders,
    Set<String>? newOrderIds,
    Set<String>? addedItemIds,
    bool? live,
    bool? registerClosed,
  }) {
    return KitchenBoardState(
      orders: orders ?? this.orders,
      newOrderIds: newOrderIds ?? this.newOrderIds,
      addedItemIds: addedItemIds ?? this.addedItemIds,
      live: live ?? this.live,
      registerClosed: registerClosed ?? this.registerClosed,
    );
  }
}

/// What one board subscription covers: an open register, or one local day.
typedef _BoardScope = ({UuidValue? sessionId, DateTime? from, DateTime? to});

/// Floor board for one building. History is the stream, not a poll.
///
/// A dropped stream keeps the tickets on screen and reconnects by itself.
@Riverpod(keepAlive: true)
class OrderKitchenBoard extends _$OrderKitchenBoard {
  /// The server does not announce a register opened or closed elsewhere.
  static const _registerCheck = Duration(seconds: 45);
  static const _maxReconnectSeconds = 30;

  /// How long the board waits for the stream before it asks for the tickets
  /// with a plain request.
  static const _slowStream = Duration(seconds: 1);

  StreamSubscription<OrderBoardEvent>? _live;
  Timer? _reconnectTimer;
  var _attempt = 0;

  /// Grows on every rebuild, so work left over from an older build stops
  /// instead of opening a second subscription.
  var _run = 0;
  _BoardScope? _scope;
  var _board = _empty;

  static const _empty = KitchenBoardState(
    orders: [],
    newOrderIds: {},
    addedItemIds: {},
  );

  @override
  Future<KitchenBoardState> build(String buildingId) async {
    final run = ++_run;
    _attempt = 0;
    _scope = null;
    _board = _empty;
    // The server picks the tickets for the person who is signed in.
    ref.watch(signedInActorIdProvider);
    ref.listen(buildingSelectionProvider, (previous, next) {
      if (previous?.strictMode != next?.strictMode ||
          previous?.cashRegisterEnabled != next?.cashRegisterEnabled) {
        ref.invalidateSelf();
      }
    });
    ref.onDispose(() {
      _run++;
      _stop();
    });
    if (buildingId.isEmpty) {
      return _board;
    }
    final building = ref.read(buildingSelectionProvider);
    final registerRequired =
        building?.cashRegisterEnabled == true &&
        building?.id.uuid == buildingId;
    UuidValue? sessionId;
    if (registerRequired) {
      final session = await ref.watch(
        openCashRegisterProvider(buildingId).future,
      );
      if (run != _run) {
        return _empty;
      }
      _followRegister(run, session?.id);
      if (session == null) {
        return _board = _empty.copyWith(registerClosed: true);
      }
      sessionId = session.id;
    }
    final day = orderListDayWindow(
      const OrderListDaySelection.today(),
      DateTime.now(),
    );
    if (!registerRequired) {
      var untilMidnight = day.to.difference(DateTime.now());
      if (untilMidnight <= Duration.zero) {
        untilMidnight = const Duration(seconds: 1);
      }
      final rollDay = Timer(untilMidnight, ref.invalidateSelf);
      ref.onDispose(rollDay.cancel);
    }
    _scope = (
      sessionId: sessionId,
      from: sessionId == null ? day.from : null,
      to: sessionId == null ? day.to : null,
    );
    final ready = Completer<void>();
    _connect(first: ready);
    final slow = Timer(_slowStream, () => _loadWithoutStream(run, ready));
    ref.onDispose(slow.cancel);
    await ready.future;
    return _board;
  }

  /// Loads the board again after a failure, register included.
  void retry() {
    ref.invalidate(openCashRegisterProvider(buildingId));
    ref.invalidateSelf();
  }

  /// Called when the board comes back on screen: picks up whatever it missed.
  void resume() {
    final board = state.value;
    if (state.isLoading) {
      return;
    }
    if (state.hasError || board == null || board.registerClosed) {
      retry();
    } else if (!board.live) {
      reconnect();
    }
  }

  /// Reconnects now instead of waiting for the next attempt.
  void reconnect() {
    if (_scope != null && _live == null) {
      _connect();
    }
  }

  void _stop() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    unawaited(_live?.cancel());
    _live = null;
  }

  /// Another device can open or close the register, and the board would then
  /// wait on a shift that gets no more tickets.
  void _followRegister(int run, UuidValue? sessionId) {
    final check = Timer.periodic(_registerCheck, (_) async {
      try {
        final open = await ref
            .read(cashRegisterRepositoryProvider)
            .current(UuidValue.fromString(buildingId));
        if (run == _run && open?.id != sessionId) {
          ref.invalidate(openCashRegisterProvider(buildingId));
        }
      } catch (_) {
        // The next check asks again. The board itself is still usable.
      }
    });
    ref.onDispose(check.cancel);
  }

  /// Opens the stream. [first] is set while [build] waits for the first load.
  void _connect({Completer<void>? first}) {
    final scope = _scope;
    if (scope == null) {
      return;
    }
    _stop();
    final run = _run;
    var loaded = _empty;
    var synced = false;
    _live = ref
        .read(orderRepositoryProvider)
        .watchBoard(
          UuidValue.fromString(buildingId),
          createdFrom: scope.from,
          createdTo: scope.to,
          cashRegisterSessionId: scope.sessionId,
        )
        .listen(
          (event) {
            if (run != _run) {
              return;
            }
            if (synced) {
              _board = _reduce(_board, event);
              state = AsyncData(_board);
              unawaited(_refreshOutOfStock());
              return;
            }
            if (event.kind != OrderBoardEventKind.synced) {
              final order = event.order;
              if (order != null) {
                loaded = _place(loaded, order);
              }
              return;
            }
            synced = true;
            _attempt = 0;
            if (first != null && !first.isCompleted) {
              _board = loaded.copyWith(live: true);
              first.complete();
            } else {
              _board = _caughtUp(loaded);
              state = AsyncData(_board);
              unawaited(_refreshOutOfStock());
              unawaited(
                ref
                    .read(tablesViewModelProvider(buildingId).notifier)
                    .refresh(),
              );
            }
          },
          onError: (Object error, StackTrace stack) =>
              _dropped(run, first, error, stack),
          // A lost connection can close the stream without an error.
          onDone: () => _dropped(
            run,
            first,
            const WebSocketClosedException(),
            StackTrace.current,
          ),
        );
  }

  /// Shows the tickets while the stream is still connecting. On a network that
  /// blocks streams the board would otherwise only ever show a spinner.
  Future<void> _loadWithoutStream(int run, Completer<void> first) async {
    final scope = _scope;
    if (run != _run || first.isCompleted || scope == null) {
      return;
    }
    try {
      final repository = ref.read(orderRepositoryProvider);
      final orders = await collectPages(
        load: (offset) async {
          final page = await repository.list(
            UuidValue.fromString(buildingId),
            createdFrom: scope.from,
            createdTo: scope.to,
            cashRegisterSessionId: scope.sessionId,
            limit: 100,
            offset: offset,
          );
          return (items: page.items, total: page.total);
        },
      );
      if (run != _run || first.isCompleted) {
        return;
      }
      _board = orders.fold(_empty, _place);
      first.complete();
    } catch (_) {
      // The stream is still trying, and reports its own failure.
    }
  }

  void _dropped(
    int run,
    Completer<void>? first,
    Object error,
    StackTrace stack,
  ) {
    if (run != _run) {
      return;
    }
    _stop();
    if (isSessionRejected(error)) {
      // Streams skip the client's failed-call hook, which normally does this.
      unawaited(ref.read(sessionStoreProvider).expire());
    }
    if (first != null && !first.isCompleted) {
      first.completeError(error, stack);
      return;
    }
    _board = _board.copyWith(live: false);
    state = AsyncData(_board);
    if (!const {
      'errorCannotReachServer',
      'errorServer',
      'errorGeneric',
    }.contains(mapError(error).l10nKey)) {
      // Refused, not dropped. Asking again would get the same answer.
      state = AsyncError(error, stack);
      return;
    }
    final seconds = min(1 << min(_attempt++, 5), _maxReconnectSeconds);
    _reconnectTimer = Timer(Duration(seconds: seconds), _connect);
  }

  /// Flags what arrived while the stream was down, as a live event would.
  KitchenBoardState _caughtUp(KitchenBoardState loaded) {
    final known = {
      for (final order in _board.orders)
        order.id.uuid: {for (final item in order.items) item.id.uuid},
    };
    final newOrderIds = <String>{};
    final addedItemIds = <String>{};
    for (final order in loaded.orders) {
      final id = order.id.uuid;
      final items = known[id];
      if (order.status != OrderStatus.progress) {
        continue;
      }
      if (items == null || _board.newOrderIds.contains(id)) {
        newOrderIds.add(id);
      }
      for (final item in order.items) {
        if (_board.addedItemIds.contains(item.id.uuid) ||
            (items != null && !items.contains(item.id.uuid))) {
          addedItemIds.add(item.id.uuid);
        }
      }
    }
    return loaded.copyWith(
      live: true,
      newOrderIds: newOrderIds,
      addedItemIds: addedItemIds,
    );
  }

  /// Moves one line to [status]. The server still checks the step is allowed.
  Future<void> advance(UuidValue itemId, OrderItemStatus status) async {
    final saved = await ref
        .read(orderRepositoryProvider)
        .updateItemStatus(id: itemId, status: status);
    _apply(saved, clearItemId: itemId.uuid);
  }

  /// Cancels one open line. The server still requires cancel access and a reason.
  Future<void> cancelItem(
    UuidValue itemId,
    OrderCancellationReason reason,
  ) async {
    final saved = await ref
        .read(orderRepositoryProvider)
        .updateItemStatus(
          id: itemId,
          status: OrderItemStatus.cancelled,
          cancellationReason: reason,
        );
    _apply(saved, clearItemId: itemId.uuid);
    unawaited(_refreshOutOfStock());
  }

  /// Cancels every open line on the ticket and frees the table.
  Future<void> cancelOrder(
    UuidValue orderId,
    OrderCancellationReason reason,
  ) async {
    final saved = await ref
        .read(orderRepositoryProvider)
        .cancel(orderId, reason);
    _apply(saved);
    unawaited(_refreshOutOfStock());
  }

  Future<void> _refreshOutOfStock() {
    if (buildingId.isEmpty) return Future.value();
    return ref
        .read(outOfStockIngredientCountProvider(buildingId).notifier)
        .refresh();
  }

  void _apply(OrderView saved, {String? clearItemId}) {
    _reinitTable(saved);
    if (!state.hasValue) {
      return;
    }
    _board = _place(
      _board,
      saved,
      acknowledgeOrder: true,
      clearItemId: clearItemId,
    );
    state = AsyncData(_board);
  }

  KitchenBoardState _reduce(KitchenBoardState current, OrderBoardEvent event) {
    final order = event.order;
    if (order == null) {
      return current;
    }
    _reinitTable(order);
    final next = _place(current, order);
    if (event.kind == OrderBoardEventKind.orderOpened) {
      return next.copyWith(newOrderIds: {...next.newOrderIds, order.id.uuid});
    }
    if (event.kind == OrderBoardEventKind.itemsAdded) {
      return next.copyWith(
        addedItemIds: {
          ...next.addedItemIds,
          for (final id in event.itemIds) id.uuid,
        },
      );
    }
    return next;
  }

  /// A paid or cancelled ticket frees its table on the floor map.
  void _reinitTable(OrderView order) {
    if (order.status != OrderStatus.payed &&
        order.status != OrderStatus.cancelled) {
      return;
    }
    if (buildingId.isEmpty) {
      return;
    }
    unawaited(ref.read(tablesViewModelProvider(buildingId).notifier).refresh());
  }

  KitchenBoardState _place(
    KitchenBoardState current,
    OrderView order, {
    bool acknowledgeOrder = false,
    String? clearItemId,
  }) {
    final orders = [...current.orders];
    final index = orders.indexWhere((row) => row.id == order.id);
    final keepPayed = ref.read(buildingSelectionProvider)?.strictMode == false;
    final drop =
        order.status == OrderStatus.cancelled ||
        (order.status == OrderStatus.payed && !keepPayed) ||
        (order.status != OrderStatus.progress &&
            order.status != OrderStatus.payed);
    if (drop) {
      if (index >= 0) {
        orders.removeAt(index);
      }
    } else if (index >= 0) {
      orders[index] = order;
    } else {
      orders.insert(0, order);
    }
    final newOrderIds = {...current.newOrderIds};
    final addedItemIds = {...current.addedItemIds};
    if (drop || acknowledgeOrder) {
      newOrderIds.remove(order.id.uuid);
    }
    if (clearItemId != null) {
      addedItemIds.remove(clearItemId);
    }
    if (drop) {
      for (final item in order.items) {
        addedItemIds.remove(item.id.uuid);
      }
    }
    return current.copyWith(
      orders: orders,
      newOrderIds: newOrderIds,
      addedItemIds: addedItemIds,
    );
  }
}
