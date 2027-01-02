// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_order_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Sends the cart for one venue. Dishes leave the cart only once the server
/// has them.
///
/// Kept alive so leaving the review while an order is on its way still clears
/// the cart, and coming back does not offer to send it again.

@ProviderFor(OrderPass)
final orderPassProvider = OrderPassFamily._();

/// Sends the cart for one venue. Dishes leave the cart only once the server
/// has them.
///
/// Kept alive so leaving the review while an order is on its way still clears
/// the cart, and coming back does not offer to send it again.
final class OrderPassProvider extends $AsyncNotifierProvider<OrderPass, void> {
  /// Sends the cart for one venue. Dishes leave the cart only once the server
  /// has them.
  ///
  /// Kept alive so leaving the review while an order is on its way still clears
  /// the cart, and coming back does not offer to send it again.
  OrderPassProvider._({
    required OrderPassFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'orderPassProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$orderPassHash();

  @override
  String toString() {
    return r'orderPassProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OrderPass create() => OrderPass();

  @override
  bool operator ==(Object other) {
    return other is OrderPassProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$orderPassHash() => r'c628988ecf8aa997653588c04fffb939ee68e08d';

/// Sends the cart for one venue. Dishes leave the cart only once the server
/// has them.
///
/// Kept alive so leaving the review while an order is on its way still clears
/// the cart, and coming back does not offer to send it again.

final class OrderPassFamily extends $Family
    with
        $ClassFamilyOverride<
          OrderPass,
          AsyncValue<void>,
          void,
          FutureOr<void>,
          String
        > {
  OrderPassFamily._()
    : super(
        retry: null,
        name: r'orderPassProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Sends the cart for one venue. Dishes leave the cart only once the server
  /// has them.
  ///
  /// Kept alive so leaving the review while an order is on its way still clears
  /// the cart, and coming back does not offer to send it again.

  OrderPassProvider call(String buildingId) =>
      OrderPassProvider._(argument: buildingId, from: this);

  @override
  String toString() => r'orderPassProvider';
}

/// Sends the cart for one venue. Dishes leave the cart only once the server
/// has them.
///
/// Kept alive so leaving the review while an order is on its way still clears
/// the cart, and coming back does not offer to send it again.

abstract class _$OrderPass extends $AsyncNotifier<void> {
  late final _$args = ref.$arg as String;
  String get buildingId => _$args;

  FutureOr<void> build(String buildingId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// The customer's open order, kept live while they are signed in.
///
/// Staff status changes, payment, and cancellation arrive on the same
/// stream, so the visit unlocks without a refresh. The first load is a plain
/// request, so a network that blocks sockets does not hold up ordering.

@ProviderFor(OpenCustomerOrder)
final openCustomerOrderProvider = OpenCustomerOrderProvider._();

/// The customer's open order, kept live while they are signed in.
///
/// Staff status changes, payment, and cancellation arrive on the same
/// stream, so the visit unlocks without a refresh. The first load is a plain
/// request, so a network that blocks sockets does not hold up ordering.
final class OpenCustomerOrderProvider
    extends $AsyncNotifierProvider<OpenCustomerOrder, CustomerOrderView?> {
  /// The customer's open order, kept live while they are signed in.
  ///
  /// Staff status changes, payment, and cancellation arrive on the same
  /// stream, so the visit unlocks without a refresh. The first load is a plain
  /// request, so a network that blocks sockets does not hold up ordering.
  OpenCustomerOrderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openCustomerOrderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openCustomerOrderHash();

  @$internal
  @override
  OpenCustomerOrder create() => OpenCustomerOrder();
}

String _$openCustomerOrderHash() => r'8788737096b1122962e713abebf5088119d8a907';

/// The customer's open order, kept live while they are signed in.
///
/// Staff status changes, payment, and cancellation arrive on the same
/// stream, so the visit unlocks without a refresh. The first load is a plain
/// request, so a network that blocks sockets does not hold up ordering.

abstract class _$OpenCustomerOrder extends $AsyncNotifier<CustomerOrderView?> {
  FutureOr<CustomerOrderView?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CustomerOrderView?>, CustomerOrderView?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CustomerOrderView?>, CustomerOrderView?>,
              AsyncValue<CustomerOrderView?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The receipt for an order this customer placed.

@ProviderFor(CustomerOrderDetail)
final customerOrderDetailProvider = CustomerOrderDetailFamily._();

/// The receipt for an order this customer placed.
final class CustomerOrderDetailProvider
    extends $AsyncNotifierProvider<CustomerOrderDetail, CustomerOrderView> {
  /// The receipt for an order this customer placed.
  CustomerOrderDetailProvider._({
    required CustomerOrderDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'customerOrderDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$customerOrderDetailHash();

  @override
  String toString() {
    return r'customerOrderDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CustomerOrderDetail create() => CustomerOrderDetail();

  @override
  bool operator ==(Object other) {
    return other is CustomerOrderDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$customerOrderDetailHash() =>
    r'21378aafa720ff8612cbe5c8f61787cccb801cb4';

/// The receipt for an order this customer placed.

final class CustomerOrderDetailFamily extends $Family
    with
        $ClassFamilyOverride<
          CustomerOrderDetail,
          AsyncValue<CustomerOrderView>,
          CustomerOrderView,
          FutureOr<CustomerOrderView>,
          String
        > {
  CustomerOrderDetailFamily._()
    : super(
        retry: null,
        name: r'customerOrderDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The receipt for an order this customer placed.

  CustomerOrderDetailProvider call(String orderId) =>
      CustomerOrderDetailProvider._(argument: orderId, from: this);

  @override
  String toString() => r'customerOrderDetailProvider';
}

/// The receipt for an order this customer placed.

abstract class _$CustomerOrderDetail extends $AsyncNotifier<CustomerOrderView> {
  late final _$args = ref.$arg as String;
  String get orderId => _$args;

  FutureOr<CustomerOrderView> build(String orderId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CustomerOrderView>, CustomerOrderView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CustomerOrderView>, CustomerOrderView>,
              AsyncValue<CustomerOrderView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
