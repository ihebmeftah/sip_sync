// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OrdersViewModel)
final ordersViewModelProvider = OrdersViewModelFamily._();

final class OrdersViewModelProvider
    extends $AsyncNotifierProvider<OrdersViewModel, OrderBoardState> {
  OrdersViewModelProvider._({
    required OrdersViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'ordersViewModelProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ordersViewModelHash();

  @override
  String toString() {
    return r'ordersViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OrdersViewModel create() => OrdersViewModel();

  @override
  bool operator ==(Object other) {
    return other is OrdersViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ordersViewModelHash() => r'b983438c9240005920a55ff1dc40700050ee208f';

final class OrdersViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          OrdersViewModel,
          AsyncValue<OrderBoardState>,
          OrderBoardState,
          FutureOr<OrderBoardState>,
          String
        > {
  OrdersViewModelFamily._()
    : super(
        retry: null,
        name: r'ordersViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  OrdersViewModelProvider call(String buildingId) =>
      OrdersViewModelProvider._(argument: buildingId, from: this);

  @override
  String toString() => r'ordersViewModelProvider';
}

abstract class _$OrdersViewModel extends $AsyncNotifier<OrderBoardState> {
  late final _$args = ref.$arg as String;
  String get buildingId => _$args;

  FutureOr<OrderBoardState> build(String buildingId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<OrderBoardState>, OrderBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OrderBoardState>, OrderBoardState>,
              AsyncValue<OrderBoardState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// One ticket straight from the server.
///
/// The board and the list only hold the current day or shift, so a ticket
/// opened from an alert, a link, or another filter is often in neither.

@ProviderFor(orderById)
final orderByIdProvider = OrderByIdFamily._();

/// One ticket straight from the server.
///
/// The board and the list only hold the current day or shift, so a ticket
/// opened from an alert, a link, or another filter is often in neither.

final class OrderByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<OrderView>,
          OrderView,
          FutureOr<OrderView>
        >
    with $FutureModifier<OrderView>, $FutureProvider<OrderView> {
  /// One ticket straight from the server.
  ///
  /// The board and the list only hold the current day or shift, so a ticket
  /// opened from an alert, a link, or another filter is often in neither.
  OrderByIdProvider._({
    required OrderByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'orderByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$orderByIdHash();

  @override
  String toString() {
    return r'orderByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<OrderView> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<OrderView> create(Ref ref) {
    final argument = this.argument as String;
    return orderById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OrderByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$orderByIdHash() => r'edb579c62971db9a08662e4ec521686b823c3171';

/// One ticket straight from the server.
///
/// The board and the list only hold the current day or shift, so a ticket
/// opened from an alert, a link, or another filter is often in neither.

final class OrderByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<OrderView>, String> {
  OrderByIdFamily._()
    : super(
        retry: null,
        name: r'orderByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One ticket straight from the server.
  ///
  /// The board and the list only hold the current day or shift, so a ticket
  /// opened from an alert, a link, or another filter is often in neither.

  OrderByIdProvider call(String orderId) =>
      OrderByIdProvider._(argument: orderId, from: this);

  @override
  String toString() => r'orderByIdProvider';
}
