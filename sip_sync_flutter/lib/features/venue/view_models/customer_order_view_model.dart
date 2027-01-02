import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../data/repositories/customer_order_repository.dart';
import '../../../data/repositories/live_feed.dart';
import '../../auth/view_models/auth_view_model.dart';
import 'order_cart_view_model.dart';
import 'seated_table_view_model.dart';

part 'customer_order_view_model.g.dart';

/// The server never said whether an order arrived. Sending again could make
/// a second one, so the next attempt first looks for it.
class OrderUnanswered implements Exception {
  const OrderUnanswered();
}

/// What was sent when no answer came back.
class _Unanswered {
  const _Unanswered({required this.lines, this.open});

  final List<CartLine> lines;

  /// The order these dishes were added to. Null for a new order.
  final CustomerOrderView? open;

  /// True when [order] holds these dishes on top of what it had before.
  bool arrivedIn(CustomerOrderView order) {
    return lines.every((line) {
      final before = open == null ? 0 : _units(open!, line.articleId);
      return _units(order, line.articleId) - before >= line.quantity;
    });
  }

  static int _units(CustomerOrderView order, String articleId) =>
      order.lines.where((row) => row.articleId.uuid == articleId).length;
}

/// Sends the cart for one venue. Dishes leave the cart only once the server
/// has them.
///
/// Kept alive so leaving the review while an order is on its way still clears
/// the cart, and coming back does not offer to send it again.
@Riverpod(keepAlive: true)
class OrderPass extends _$OrderPass {
  _Unanswered? _unanswered;

  @override
  FutureOr<void> build(String buildingId) {}

  CustomerOrderRepository get _repository =>
      ref.read(customerOrderRepositoryProvider);

  /// Places the current cart at [tableId]. Returns the receipt, or null when
  /// an order is already on its way.
  Future<CustomerOrderView?> submit(UuidValue tableId) {
    return _send(
      null,
      (items) => _repository.place(
        buildingId: UuidValue.fromString(buildingId),
        tableId: tableId,
        items: items,
      ),
    );
  }

  /// Adds the cart onto [open], which must still be in progress.
  Future<CustomerOrderView?> append(CustomerOrderView open) {
    return _send(
      open,
      (items) => _repository.append(orderId: open.id, items: items),
    );
  }

  Future<CustomerOrderView?> _send(
    CustomerOrderView? open,
    Future<CustomerOrderView> Function(List<CustomerOrderItem> items) request,
  ) async {
    // Two taps in one frame both see an idle button, so check here too.
    if (state.isLoading) {
      return null;
    }
    var sent = ref.read(orderCartProvider(buildingId));
    if (sent.isEmpty) {
      return null;
    }
    state = const AsyncLoading();
    try {
      var order = await _findUnanswered();
      if (order != null) {
        sent = _unanswered!.lines;
      } else {
        try {
          order = await request([
            for (final line in sent)
              for (var unit = 0; unit < line.quantity; unit++)
                CustomerOrderItem(
                  articleId: UuidValue.fromString(line.articleId),
                ),
          ]);
        } catch (error) {
          if (!_mayHaveArrived(error)) {
            rethrow;
          }
          _unanswered = _Unanswered(lines: sent, open: open);
          throw const OrderUnanswered();
        }
      }
      _unanswered = null;
      final cart = ref.read(orderCartProvider(buildingId).notifier);
      for (final line in sent) {
        cart.take(line.articleId, line.quantity);
      }
      if (order.status == OrderStatus.progress) {
        ref.read(openCustomerOrderProvider.notifier).adopt(order);
      }
      ref.invalidate(customerOrderDetailProvider(order.id.uuid));
      state = const AsyncData(null);
      return order;
    } catch (error, stack) {
      state = AsyncError(error, stack);
      rethrow;
    }
  }

  /// The order from an earlier attempt that got no answer, if it did arrive.
  Future<CustomerOrderView?> _findUnanswered() async {
    final earlier = _unanswered;
    if (earlier == null) {
      return null;
    }
    final open = earlier.open;
    final CustomerOrderView? order;
    try {
      order = open == null
          ? await _repository.current()
          : await _repository.getOrder(open.id);
    } catch (error) {
      throw _mayHaveArrived(error) ? const OrderUnanswered() : error;
    }
    if (order == null ||
        order.buildingId.uuid != buildingId ||
        !earlier.arrivedIn(order)) {
      return null;
    }
    return order;
  }

  bool _mayHaveArrived(Object error) =>
      error is ServerpodClientNetworkException ||
      error is TimeoutException ||
      (error is ServerpodClientHttpException && error.statusCode >= 500);
}

/// The customer's open order, kept live while they are signed in.
///
/// Staff status changes, payment, and cancellation arrive on the same
/// stream, so the visit unlocks without a refresh. The first load is a plain
/// request, so a network that blocks sockets does not hold up ordering.
@Riverpod(keepAlive: true)
class OpenCustomerOrder extends _$OpenCustomerOrder {
  UuidValue? _customerId;
  Completer<CustomerOrderView?> _first = Completer();

  /// Counts what the stream and [adopt] delivered, so a slower request does
  /// not overwrite newer data.
  var _news = 0;

  @override
  Future<CustomerOrderView?> build() async {
    // Only the customer matters. Watching the whole state would reopen the
    // stream on every sign-in spinner.
    final customerId = ref.watch(signedInCustomerIdProvider);
    if (customerId == null) {
      return null;
    }
    final previous = _customerId;
    _customerId = customerId;
    if (previous != null && previous != customerId) {
      // Another customer on this device must not inherit the cart or seat.
      Future.microtask(() {
        ref.invalidate(orderCartProvider);
        ref.invalidate(orderPassProvider);
        ref.invalidate(seatedTableProvider);
      });
    }
    final first = _first = Completer<CustomerOrderView?>();
    final scope = ref;
    final live = LiveFeed<CustomerOrderLive>(
      open: ref.read(customerOrderRepositoryProvider).watchCurrent,
      onEvent: (event) {
        if (!scope.mounted) {
          return;
        }
        final changed = event.changed;
        if (changed != null) {
          _applyDetail(changed);
          _releaseSeat(changed);
        }
        _put(event.open);
      },
      resync: refresh,
    );
    ref.onDispose(live.close);
    live.start();
    unawaited(
      refresh().catchError((Object error, StackTrace stack) {
        if (!first.isCompleted) {
          first.completeError(error, stack);
        }
      }),
    );
    return first.future;
  }

  /// Shows [order] at once, before the stream repeats it.
  void adopt(CustomerOrderView order) => _put(order);

  /// Asks the server for the open order, for when the stream may have missed
  /// a change.
  Future<void> refresh() async {
    final scope = ref;
    final news = _news;
    final open = await ref.read(customerOrderRepositoryProvider).current();
    if (!scope.mounted || news != _news) {
      return;
    }
    final before = state.value;
    if (before != null && before.id != open?.id) {
      // It was paid or cancelled while the stream was down.
      ref.invalidate(customerOrderDetailProvider(before.id.uuid));
      ref.read(seatedTableProvider.notifier).leave();
    }
    if (open != null) {
      _applyDetail(open);
    }
    _put(open);
  }

  void _put(CustomerOrderView? open) {
    _news++;
    if (!_first.isCompleted) {
      _first.complete(open);
    }
    state = AsyncData(open);
  }

  void _applyDetail(CustomerOrderView order) {
    final detail = customerOrderDetailProvider(order.id.uuid);
    if (ref.read(detail.exists)) {
      ref.read(detail.notifier).apply(order);
    }
  }

  /// A paid or cancelled visit ends the scan. The next order starts at the sticker.
  void _releaseSeat(CustomerOrderView order) {
    if (order.status != OrderStatus.payed &&
        order.status != OrderStatus.cancelled) {
      return;
    }
    ref.read(seatedTableProvider.notifier).leave();
  }
}

/// The receipt for an order this customer placed.
@riverpod
class CustomerOrderDetail extends _$CustomerOrderDetail {
  @override
  Future<CustomerOrderView> build(String orderId) {
    return ref
        .read(customerOrderRepositoryProvider)
        .getOrder(UuidValue.fromString(orderId));
  }

  /// Replaces the receipt when the live visit already has the new lines.
  void apply(CustomerOrderView order) {
    state = AsyncData(order);
  }
}
