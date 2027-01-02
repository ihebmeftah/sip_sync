import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';

part 'customer_reservations_view_model.g.dart';

/// Upcoming bookings for the signed-in customer.
@riverpod
class MyReservations extends _$MyReservations {
  @override
  Future<List<ReservationView>> build() {
    return ref.watch(customerReservationRepositoryProvider).listMine();
  }

  /// Puts a booking the customer just sent at the top of the list.
  void remember(ReservationView view) {
    final current = state.asData?.value;
    if (current == null) {
      // The list never loaded, so load it with the new booking in it.
      ref.invalidateSelf();
      return;
    }
    state = AsyncData([
      view,
      for (final row in current)
        if (row.id != view.id) row,
    ]);
  }

  /// Drops a future request or confirmed reservation the customer owns.
  ///
  /// Replaces that row so the rest of the list stays put.
  Future<void> cancel(UuidValue id) async {
    final scope = ref;
    final updated = await ref
        .read(customerReservationRepositoryProvider)
        .cancel(id);
    if (!scope.mounted) {
      return;
    }
    final current = state.asData?.value;
    if (current == null) {
      ref.invalidateSelf();
      return;
    }
    state = AsyncData([
      for (final row in current)
        if (row.id == id) updated else row,
    ]);
  }
}
