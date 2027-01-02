import 'dart:async';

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

part 'orders_view_model.g.dart';

/// Floor orders loaded so far, newest first.
class OrderBoardState {
  const OrderBoardState({
    required this.orders,
    required this.total,
    this.loadingMore = false,
    this.moreErrorKey,
  });

  final List<OrderView> orders;
  final int total;
  final bool loadingMore;
  final String? moreErrorKey;

  bool get hasMore => orders.length < total;

  OrderBoardState copyWith({
    List<OrderView>? orders,
    int? total,
    bool? loadingMore,
    String? moreErrorKey,
    bool clearMoreError = false,
  }) {
    return OrderBoardState(
      orders: orders ?? this.orders,
      total: total ?? this.total,
      loadingMore: loadingMore ?? this.loadingMore,
      moreErrorKey: clearMoreError ? null : (moreErrorKey ?? this.moreErrorKey),
    );
  }
}

@Riverpod(keepAlive: true)
class OrdersViewModel extends _$OrdersViewModel {
  late String _buildingId;
  OrderStatus? _statusFilter;
  OrderListDaySelection _dayFilter = const OrderListDaySelection.today();
  var _followRegister = true;

  /// Current list chip filter (`null` = all).
  OrderStatus? get statusFilter => _statusFilter;

  /// Day chip. Defaults to today and is sent for every caller.
  OrderListDaySelection get dayFilter => _dayFilter;

  /// True while the list follows the open cash register instead of a day chip.
  bool get followingRegister => _followRegister;

  /// Grows with each reload. An answer for an older one is dropped, so a slow
  /// request cannot fill the list with tickets from the previous filter.
  var _request = 0;

  /// Chips the tickets on screen were loaded with.
  ({OrderStatus? status, OrderListDaySelection day, bool follow})? _shown;

  void _markShown() => _shown = (
    status: _statusFilter,
    day: _dayFilter,
    follow: _followRegister,
  );

  @override
  Future<OrderBoardState> build(String buildingId) async {
    _buildingId = buildingId;
    _request++;
    ref.watch(signedInActorIdProvider);
    ref.listen(buildingSelectionProvider, (previous, next) {
      // After a deep link the venue arrives later than this list.
      if (_followRegister &&
          (previous?.cashRegisterEnabled ?? false) !=
              (next?.cashRegisterEnabled ?? false)) {
        ref.invalidateSelf();
      }
    });
    if (buildingId.isEmpty) {
      return const OrderBoardState(orders: [], total: 0);
    }
    // Keeps the shift alive while [_fetch] waits for it.
    ref.listen(openCashRegisterProvider(buildingId), (_, _) {});
    final request = _request;
    final page = await _fetch(0);
    if (request == _request) {
      _markShown();
    }
    return OrderBoardState(orders: page.items, total: page.total);
  }

  /// Changes the status chip and reloads from the first page.
  Future<void> setStatusFilter(OrderStatus? status) async {
    if (_statusFilter == status) return;
    await _filter(() => _statusFilter = status);
  }

  /// Changes the day chip and reloads from the first page.
  Future<void> setDayFilter(OrderListDaySelection selection) async {
    if (!_followRegister && _dayFilter == selection) return;
    await _filter(() {
      _followRegister = false;
      _dayFilter = selection;
    });
  }

  /// Follows the open register again. The day chips stay for another lookup.
  Future<void> followRegister() async {
    if (_followRegister) return;
    await _filter(() => _followRegister = true);
  }

  /// Applies [change] and loads. If that fails, the old chips come back with
  /// the old tickets, so the list never shows one filter under another's name.
  Future<void> _filter(void Function() change) {
    change();
    state = const AsyncLoading();
    return _reload();
  }

  /// Remount: reset chips to All and the open register, or today.
  Future<void> onScreenAppeared() async {
    if (_statusFilter == null && _followRegister) {
      await refresh();
      return;
    }
    await _filter(() {
      _statusFilter = null;
      _dayFilter = const OrderListDaySelection.today();
      _followRegister = true;
    });
  }

  Future<void> refresh() {
    if (!state.hasValue) {
      state = const AsyncLoading();
    }
    return _reload();
  }

  Future<void> _reload() async {
    final request = ++_request;
    ref.invalidate(openCashRegisterProvider(_buildingId));
    final next = await AsyncValue.guard(() async {
      if (_buildingId.isEmpty) {
        return const OrderBoardState(orders: [], total: 0);
      }
      final page = await _fetch(0);
      return OrderBoardState(orders: page.items, total: page.total);
    });
    if (request != _request || !ref.mounted) {
      return;
    }
    final shown = _shown;
    if (!next.hasError) {
      _markShown();
    } else if (state.hasValue && shown != null) {
      _statusFilter = shown.status;
      _dayFilter = shown.day;
      _followRegister = shown.follow;
    }
    state = next;
  }

  /// Appends the next page when the list is near the end.
  Future<void> loadMore() async {
    final current = state.value;
    if (state.isLoading ||
        current == null ||
        current.loadingMore ||
        !current.hasMore) {
      return;
    }
    final request = _request;
    state = AsyncData(
      current.copyWith(loadingMore: true, clearMoreError: true),
    );
    try {
      final page = await _fetch(current.orders.length);
      if (request != _request) {
        return;
      }
      // A ticket may have changed while the page was loading.
      final latest = state.value ?? current;
      final seen = {for (final order in latest.orders) order.id};
      state = AsyncData(
        latest.copyWith(
          orders: [
            ...latest.orders,
            for (final order in page.items)
              if (!seen.contains(order.id)) order,
          ],
          total: page.total,
          loadingMore: false,
        ),
      );
    } catch (error) {
      if (request != _request) {
        return;
      }
      state = AsyncData(
        (state.value ?? current).copyWith(
          loadingMore: false,
          moreErrorKey: mapError(error).l10nKey,
        ),
      );
    }
  }

  Future<OrderPage> _fetch(int offset) async {
    final building = ref.read(buildingSelectionProvider);
    if (_followRegister && building?.cashRegisterEnabled == true) {
      final session = await ref.read(
        openCashRegisterProvider(_buildingId).future,
      );
      if (session == null) {
        return OrderPage(
          items: const [],
          total: 0,
          limit: listPageSize,
          offset: offset,
        );
      }
      return ref
          .read(orderRepositoryProvider)
          .list(
            UuidValue.fromString(_buildingId),
            status: _statusFilter,
            cashRegisterSessionId: session.id,
            limit: listPageSize,
            offset: offset,
          );
    }
    final window = orderListDayWindow(_dayFilter, DateTime.now());
    return ref
        .read(orderRepositoryProvider)
        .list(
          UuidValue.fromString(_buildingId),
          status: _statusFilter,
          createdFrom: window.from,
          createdTo: window.to,
          limit: listPageSize,
          offset: offset,
        );
  }

  Future<OrderView> createOrder({
    UuidValue? venueTableId,
    required List<OrderItemCreateLine> items,
  }) async {
    final saved = await ref
        .read(orderRepositoryProvider)
        .create(
          buildingId: UuidValue.fromString(_buildingId),
          venueTableId: venueTableId,
          items: items,
        );
    _refreshAfterChange();
    return saved;
  }

  /// The change is already saved, so the person does not wait for these, and
  /// a failure here must not look like the change failed.
  void _refreshAfterChange({bool tables = true}) {
    if (tables) {
      unawaited(refresh());
      unawaited(_refreshTables());
    }
    unawaited(_refreshOutOfStock());
  }

  Future<OrderView> addItems({
    required UuidValue orderId,
    required List<OrderItemCreateLine> items,
  }) async {
    final saved = await ref
        .read(orderRepositoryProvider)
        .addItems(orderId: orderId, items: items);
    _patchOrder(saved);
    _refreshAfterChange(tables: false);
    return saved;
  }

  Future<OrderView> updateItemStatus({
    required UuidValue id,
    required OrderItemStatus status,
    OrderCancellationReason? cancellationReason,
  }) async {
    final saved = await ref
        .read(orderRepositoryProvider)
        .updateItemStatus(
          id: id,
          status: status,
          cancellationReason: cancellationReason,
        );
    _patchOrder(saved);
    if (saved.status == OrderStatus.payed ||
        saved.status == OrderStatus.cancelled) {
      _refreshAfterChange();
    } else if (status == OrderItemStatus.cancelled) {
      _refreshAfterChange(tables: false);
    }
    return saved;
  }

  Future<OrderView> cancelOrder(
    UuidValue orderId,
    OrderCancellationReason reason,
  ) async {
    final saved = await ref
        .read(orderRepositoryProvider)
        .cancel(orderId, reason);
    _patchOrder(saved);
    _refreshAfterChange();
    return saved;
  }

  Future<void> _refreshTables() async {
    if (_buildingId.isEmpty) return;
    await ref.read(tablesViewModelProvider(_buildingId).notifier).refresh();
  }

  Future<void> _refreshOutOfStock() {
    if (_buildingId.isEmpty) return Future.value();
    return ref
        .read(outOfStockIngredientCountProvider(_buildingId).notifier)
        .refresh();
  }

  /// Open ([OrderStatus.progress]) orders seated on [tableId].
  Future<List<OrderView>> openOrdersForTable(UuidValue tableId) async {
    if (_buildingId.isEmpty) {
      return const [];
    }
    return ref
        .read(orderRepositoryProvider)
        .openForTable(UuidValue.fromString(_buildingId), tableId);
  }

  void _patchOrder(OrderView saved) {
    final current = state.value;
    if (current == null || state.isLoading) {
      return;
    }
    if (!current.orders.any((order) => order.id == saved.id)) {
      return;
    }
    if (_statusFilter != null && saved.status != _statusFilter) {
      state = AsyncData(
        current.copyWith(
          orders: [
            for (final order in current.orders)
              if (order.id != saved.id) order,
          ],
          total: current.total > 0 ? current.total - 1 : 0,
        ),
      );
      return;
    }
    state = AsyncData(
      current.copyWith(
        orders: [
          for (final order in current.orders)
            if (order.id == saved.id) saved else order,
        ],
      ),
    );
  }
}

/// One ticket straight from the server.
///
/// The board and the list only hold the current day or shift, so a ticket
/// opened from an alert, a link, or another filter is often in neither.
@riverpod
Future<OrderView> orderById(Ref ref, String orderId) {
  ref.watch(signedInActorIdProvider);
  return ref.read(orderRepositoryProvider).get(UuidValue.fromString(orderId));
}
