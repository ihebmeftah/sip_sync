// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_reservations_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Upcoming bookings for the signed-in customer.

@ProviderFor(MyReservations)
final myReservationsProvider = MyReservationsProvider._();

/// Upcoming bookings for the signed-in customer.
final class MyReservationsProvider
    extends $AsyncNotifierProvider<MyReservations, List<ReservationView>> {
  /// Upcoming bookings for the signed-in customer.
  MyReservationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myReservationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myReservationsHash();

  @$internal
  @override
  MyReservations create() => MyReservations();
}

String _$myReservationsHash() => r'54eb73fc4ff924c8aa3ec90b545312a3fd708b8a';

/// Upcoming bookings for the signed-in customer.

abstract class _$MyReservations extends $AsyncNotifier<List<ReservationView>> {
  FutureOr<List<ReservationView>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<ReservationView>>, List<ReservationView>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ReservationView>>,
                List<ReservationView>
              >,
              AsyncValue<List<ReservationView>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
