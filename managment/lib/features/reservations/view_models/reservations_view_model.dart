import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/access/floor_access.dart';
import '../../../core/di/app_providers.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../../notifications/view_models/notification_inbox_view_model.dart';

part 'reservations_view_model.g.dart';

/// One UTC calendar day of bookings for a venue.
class ReservationDay {
  const ReservationDay({required this.day, required this.items});

  /// Midnight UTC of the day being shown.
  final DateTime day;
  final List<ReservationView> items;
}

/// Staff list of reservations. The server enforces who may open it.
@Riverpod(keepAlive: true)
class ReservationsViewModel extends _$ReservationsViewModel {
  late String _buildingId;
  late DateTime _day;

  /// Grows with each load. Tapping through days quickly must end on the last
  /// one, whichever answer arrives first.
  var _request = 0;

  /// Midnight UTC of the day asked for, also while it loads or after it failed.
  DateTime get day => _day;

  @override
  Future<ReservationDay> build(String buildingId) async {
    _buildingId = buildingId;
    final now = DateTime.now();
    _day = DateTime.utc(now.year, now.month, now.day);
    _request++;
    ref.watch(signedInActorIdProvider);
    return _load();
  }

  Future<void> refresh() async {
    final request = ++_request;
    if (!state.hasValue || state.hasError) {
      state = const AsyncLoading();
    }
    final next = await AsyncValue.guard(_load);
    if (request == _request && ref.mounted) {
      state = next;
    }
  }

  Future<void> shiftDay(int delta) => showDay(_day.add(Duration(days: delta)));

  /// Opens the day [date] falls on. Only its calendar date is used.
  Future<void> showDay(DateTime date) {
    _day = DateTime.utc(date.year, date.month, date.day);
    state = const AsyncLoading();
    return refresh();
  }

  /// Accepts a customer request. The table is assigned afterwards.
  ///
  /// Replaces that row. The rest of the day stays on screen.
  Future<void> confirm(UuidValue id) async {
    final updated = await ref.read(reservationRepositoryProvider).confirm(id);
    _replace(updated);
    unawaited(_refreshPending());
  }

  /// Attaches tables to a confirmed reservation.
  Future<void> assignTables(UuidValue id, List<UuidValue> tableIds) async {
    final updated = await ref
        .read(reservationRepositoryProvider)
        .assignTables(id, tableIds);
    _replace(updated);
  }

  Future<void> cancel(UuidValue id) async {
    final updated = await ref.read(reservationRepositoryProvider).cancel(id);
    _replace(updated);
    unawaited(_refreshPending());
  }

  void _replace(ReservationView updated) {
    final current = state.value;
    if (current == null || state.isLoading) {
      return;
    }
    state = AsyncData(
      ReservationDay(
        day: current.day,
        items: [
          for (final row in current.items)
            if (row.id == updated.id) updated else row,
        ],
      ),
    );
  }

  Future<void> _refreshPending() {
    return ref
        .read(pendingReservationCountProvider(_buildingId).notifier)
        .refresh();
  }

  Future<ReservationDay> _load() {
    if (_buildingId.isEmpty) {
      return Future.value(ReservationDay(day: _day, items: const []));
    }
    final day = _day;
    return ref
        .read(reservationRepositoryProvider)
        .listForDay(UuidValue.fromString(_buildingId), day)
        .then((items) => ReservationDay(day: day, items: items));
  }
}

/// Open customer requests for one venue. Owners and reservation staff only.
@Riverpod(keepAlive: true)
class PendingReservationCount extends _$PendingReservationCount {
  late String _buildingId;

  @override
  Future<int> build(String buildingId) async {
    _buildingId = buildingId;
    final store = ref.watch(appSessionStoreProvider);
    ref.listen(notificationInboxProvider, (previous, next) {
      final before = previous?.asData?.value.unread;
      final after = next.asData?.value.unread;
      if (before == null || after == null || before == after) {
        return;
      }
      unawaited(refresh());
    });
    if (!store.isSignedIn ||
        buildingId.isEmpty ||
        !FloorAccess.fromSession(store).canManageReservations) {
      return 0;
    }
    return _fetch(buildingId);
  }

  /// Reloads the count without clearing the badge while the request runs.
  Future<void> refresh() async {
    final store = ref.read(appSessionStoreProvider);
    if (!store.isSignedIn ||
        _buildingId.isEmpty ||
        !FloorAccess.fromSession(store).canManageReservations) {
      state = const AsyncData(0);
      return;
    }
    try {
      state = AsyncData(await _fetch(_buildingId));
    } catch (_) {
      // Keep the last count. The reservations screen reports action errors.
    }
  }

  Future<int> _fetch(String buildingId) {
    return ref
        .read(reservationRepositoryProvider)
        .pendingCount(UuidValue.fromString(buildingId));
  }
}
