import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/paging/list_paging.dart';
import '../../auth/view_models/auth_view_model.dart';

part 'buildings_view_model.g.dart';

@Riverpod(keepAlive: true)
class BuildingsViewModel extends _$BuildingsViewModel {
  var _offset = 0;

  @override
  Future<BuildingPage> build() async {
    _offset = 0;
    ref.watch(signedInActorIdProvider);
    // The token decides, not the profile: an owner whose profile has not loaded
    // yet must not be told to add a first venue.
    if (!ref.read(sessionStoreProvider).isSignedIn) {
      return BuildingPage(
        items: const [],
        total: 0,
        limit: listPageSize,
        offset: 0,
      );
    }
    return _load();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }

  Future<void> previousPage() => _show(_offset - listPageSize);

  Future<void> nextPage() => _show(_offset + listPageSize);

  /// A page that fails to load brings back the one on screen, then throws.
  Future<void> _show(int offset) async {
    final shown = state;
    final shownOffset = _offset;
    _offset = offset < 0 ? 0 : offset;
    state = const AsyncLoading();
    try {
      state = AsyncData(await _load());
    } catch (_) {
      _offset = shownOffset;
      state = shown;
      rethrow;
    }
  }

  Future<BuildingPage> _load() async {
    final page = await ref
        .read(buildingRepositoryProvider)
        .listMine(limit: listPageSize, offset: _offset);
    if (page.items.isEmpty && page.offset > 0 && page.total > 0) {
      _offset = ((page.total - 1) ~/ listPageSize) * listPageSize;
      return _load();
    }
    ref.read(buildingSessionProvider).showPage(page.items);
    return page;
  }
}

@riverpod
class BuildingFormViewModel extends _$BuildingFormViewModel {
  @override
  Future<BuildingView?> build(String buildingId) async {
    if (buildingId.isEmpty) {
      return null;
    }
    return ref
        .read(buildingRepositoryProvider)
        .get(UuidValue.fromString(buildingId));
  }

  /// Creates the venue, or updates the one this form was opened for.
  ///
  /// A failure is rethrown and the loaded venue is kept. Dropping it would make
  /// the next try create a second venue.
  Future<BuildingView> save({
    required String name,
    required String type,
    required String address,
    required double latitude,
    required double longitude,
    required int openingMinutes,
    required int closingMinutes,
    required String currencyCode,
    required String phoneNumber,
    String? whatsapp,
    String? instagram,
    String? facebook,
    required List<String> otherLinks,
    required bool tableMultiOrder,
    required bool allowAppendingItemsToOrder,
    required bool strictMode,
    required List<StrictModeStep> strictModeSteps,
    required double reservationFee,
    required bool customerOrderingEnabled,
    required bool reservationsEnabled,
    required bool allowOutOfStockOrders,
    required bool cashRegisterEnabled,
  }) async {
    // Read before the save: this screen may be gone when it finishes.
    final session = ref.read(buildingSessionProvider);
    final repository = ref.read(buildingRepositoryProvider);
    final list = ref.read(buildingsViewModelProvider.notifier);
    late final BuildingView saved;
    if (buildingId.isEmpty) {
      saved = await repository.create(
        name: name,
        type: type,
        address: address,
        latitude: latitude,
        longitude: longitude,
        openingMinutes: openingMinutes,
        closingMinutes: closingMinutes,
        currencyCode: currencyCode,
        phoneNumber: phoneNumber,
        whatsapp: whatsapp,
        instagram: instagram,
        facebook: facebook,
        otherLinks: otherLinks,
        tableMultiOrder: tableMultiOrder,
        allowAppendingItemsToOrder: allowAppendingItemsToOrder,
        strictMode: strictMode,
        strictModeSteps: strictModeSteps,
        reservationFee: reservationFee,
        customerOrderingEnabled: customerOrderingEnabled,
        reservationsEnabled: reservationsEnabled,
        allowOutOfStockOrders: allowOutOfStockOrders,
        cashRegisterEnabled: cashRegisterEnabled,
      );
    } else {
      saved = await repository.update(
        id: UuidValue.fromString(buildingId),
        name: name,
        type: type,
        address: address,
        latitude: latitude,
        longitude: longitude,
        openingMinutes: openingMinutes,
        closingMinutes: closingMinutes,
        currencyCode: currencyCode,
        phoneNumber: phoneNumber,
        whatsapp: whatsapp,
        instagram: instagram,
        facebook: facebook,
        otherLinks: otherLinks,
        tableMultiOrder: tableMultiOrder,
        allowAppendingItemsToOrder: allowAppendingItemsToOrder,
        strictMode: strictMode,
        strictModeSteps: strictModeSteps,
        reservationFee: reservationFee,
        customerOrderingEnabled: customerOrderingEnabled,
        reservationsEnabled: reservationsEnabled,
        allowOutOfStockOrders: allowOutOfStockOrders,
        cashRegisterEnabled: cashRegisterEnabled,
      );
    }
    session.upsert(saved);
    unawaited(list.refresh());
    return saved;
  }

  /// Writes only the venue switches. Identity fields stay as last loaded.
  ///
  /// A failure is rethrown so the form keeps the loaded venue and can retry.
  Future<BuildingView> saveConfiguration({
    required bool tableMultiOrder,
    required bool allowAppendingItemsToOrder,
    required bool strictMode,
    required List<StrictModeStep> strictModeSteps,
    required double reservationFee,
    required bool customerOrderingEnabled,
    required bool reservationsEnabled,
    required bool allowOutOfStockOrders,
    required bool cashRegisterEnabled,
  }) async {
    // Read before the save: this screen may be gone when it finishes.
    final session = ref.read(buildingSessionProvider);
    final list = ref.read(buildingsViewModelProvider.notifier);
    final existing = state.asData?.value;
    if (existing == null) {
      throw StateError('Venue configuration is not loaded.');
    }
    final saved = await ref
        .read(buildingRepositoryProvider)
        .update(
          id: existing.id,
          name: existing.name,
          type: existing.type,
          address: existing.address,
          latitude: existing.latitude,
          longitude: existing.longitude,
          openingMinutes: existing.openingMinutes,
          closingMinutes: existing.closingMinutes,
          currencyCode: existing.currencyCode,
          phoneNumber: existing.phoneNumber,
          whatsapp: existing.whatsapp,
          instagram: existing.instagram,
          facebook: existing.facebook,
          otherLinks: existing.otherLinks,
          tableMultiOrder: tableMultiOrder,
          allowAppendingItemsToOrder: allowAppendingItemsToOrder,
          strictMode: strictMode,
          strictModeSteps: strictModeSteps,
          reservationFee: reservationFee,
          customerOrderingEnabled: customerOrderingEnabled,
          reservationsEnabled: reservationsEnabled,
          allowOutOfStockOrders: allowOutOfStockOrders,
          cashRegisterEnabled: cashRegisterEnabled,
        );
    session.upsert(saved);
    if (ref.mounted) {
      state = AsyncData(saved);
    }
    unawaited(list.refresh());
    return saved;
  }
}
