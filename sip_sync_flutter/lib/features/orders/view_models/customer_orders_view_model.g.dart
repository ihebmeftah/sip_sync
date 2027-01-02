// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_orders_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Which history window the orders tab is showing. Last month is the start.

@ProviderFor(OrderHistoryFilterController)
final orderHistoryFilterControllerProvider =
    OrderHistoryFilterControllerProvider._();

/// Which history window the orders tab is showing. Last month is the start.
final class OrderHistoryFilterControllerProvider
    extends
        $NotifierProvider<OrderHistoryFilterController, OrderHistoryFilter> {
  /// Which history window the orders tab is showing. Last month is the start.
  OrderHistoryFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'orderHistoryFilterControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orderHistoryFilterControllerHash();

  @$internal
  @override
  OrderHistoryFilterController create() => OrderHistoryFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrderHistoryFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrderHistoryFilter>(value),
    );
  }
}

String _$orderHistoryFilterControllerHash() =>
    r'94d11d369e83e55e4f8af126aa52a606e6e308ff';

/// Which history window the orders tab is showing. Last month is the start.

abstract class _$OrderHistoryFilterController
    extends $Notifier<OrderHistoryFilter> {
  OrderHistoryFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OrderHistoryFilter, OrderHistoryFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OrderHistoryFilter, OrderHistoryFilter>,
              OrderHistoryFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Orders the signed-in customer placed in the selected window, all venues.

@ProviderFor(CustomerOrders)
final customerOrdersProvider = CustomerOrdersProvider._();

/// Orders the signed-in customer placed in the selected window, all venues.
final class CustomerOrdersProvider
    extends $AsyncNotifierProvider<CustomerOrders, CustomerOrderBoard> {
  /// Orders the signed-in customer placed in the selected window, all venues.
  CustomerOrdersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerOrdersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerOrdersHash();

  @$internal
  @override
  CustomerOrders create() => CustomerOrders();
}

String _$customerOrdersHash() => r'c3a4d8a04a569f78d007aab587bd81e2042079f5';

/// Orders the signed-in customer placed in the selected window, all venues.

abstract class _$CustomerOrders extends $AsyncNotifier<CustomerOrderBoard> {
  FutureOr<CustomerOrderBoard> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CustomerOrderBoard>, CustomerOrderBoard>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CustomerOrderBoard>, CustomerOrderBoard>,
              AsyncValue<CustomerOrderBoard>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
