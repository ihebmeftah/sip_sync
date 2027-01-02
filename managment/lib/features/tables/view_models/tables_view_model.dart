import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../auth/view_models/auth_view_model.dart';

part 'tables_view_model.g.dart';

@Riverpod(keepAlive: true)
class TablesViewModel extends _$TablesViewModel {
  late String _buildingId;
  TableListFilter _filter = TableListFilter.all;

  /// Filter the tables on screen were loaded with.
  TableListFilter _shown = TableListFilter.all;

  /// Grows with each reload, so a slow answer for an older chip is dropped.
  var _request = 0;

  /// Current floor chip filter.
  TableListFilter get filter => _filter;

  @override
  Future<List<VenueTableView>> build(String buildingId) async {
    _buildingId = buildingId;
    ref.watch(signedInActorIdProvider);
    if (buildingId.isEmpty) {
      return const [];
    }
    final request = ++_request;
    final filter = _filter;
    final tables = await ref
        .read(venueTableRepositoryProvider)
        .list(UuidValue.fromString(buildingId), filter: filter);
    if (request == _request) {
      _shown = filter;
    }
    return tables;
  }

  /// Changes the floor chip and reloads from the server.
  Future<void> setFilter(TableListFilter filter) async {
    if (_filter == filter) return;
    _filter = filter;
    state = const AsyncLoading();
    await refresh();
  }

  /// Remount: reset chip to All and refetch (keepAlive otherwise keeps the filter).
  Future<void> onScreenAppeared() async {
    if (_filter != TableListFilter.all) {
      await setFilter(TableListFilter.all);
      return;
    }
    await refresh();
  }

  /// Reloads the current chip. A failure keeps the tables already shown, and
  /// puts back the chip they belong to.
  Future<void> refresh() async {
    final request = ++_request;
    if (!state.hasValue) {
      state = const AsyncLoading();
    }
    final filter = _filter;
    final next = await AsyncValue.guard(() async {
      if (_buildingId.isEmpty) {
        return const <VenueTableView>[];
      }
      return ref
          .read(venueTableRepositoryProvider)
          .list(UuidValue.fromString(_buildingId), filter: filter);
    });
    if (request != _request || !ref.mounted) {
      return;
    }
    if (!next.hasError) {
      _shown = filter;
    } else if (state.hasValue) {
      _filter = _shown;
    }
    state = next;
  }

  /// Unfiltered list for QR sticker export (all tables in the building).
  Future<List<VenueTableView>> listAllForExport() {
    if (_buildingId.isEmpty) {
      return Future.value(const []);
    }
    return ref
        .read(venueTableRepositoryProvider)
        .list(UuidValue.fromString(_buildingId), filter: TableListFilter.all);
  }

  /// Creates [count] tables with sequential numbers assigned by the server.
  Future<List<VenueTableView>> createBatch({
    required int count,
    required int maxSeats,
    required bool isActive,
  }) async {
    final saved = await ref
        .read(venueTableRepositoryProvider)
        .create(
          buildingId: UuidValue.fromString(_buildingId),
          count: count,
          maxSeats: maxSeats,
          isActive: isActive,
        );
    await refresh();
    return saved;
  }

  /// Updates seats / active; table number cannot change.
  Future<VenueTableView> updateTable({
    required UuidValue id,
    required int maxSeats,
    required bool isActive,
  }) async {
    final saved = await ref
        .read(venueTableRepositoryProvider)
        .update(id: id, maxSeats: maxSeats, isActive: isActive);
    await refresh();
    return saved;
  }
}
