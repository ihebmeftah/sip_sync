import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import '../../stats/view_models/stats_view_model.dart';
import '../pack_assignment.dart';
import 'buildings_view_model.dart';

part 'building_detail_view_model.g.dart';

/// One venue for the backoffice detail screen.
@riverpod
class BuildingDetailViewModel extends _$BuildingDetailViewModel {
  @override
  Future<AdminBuildingDetail> build(String buildingId) {
    return ref
        .read(adminBuildingRepositoryProvider)
        .detail(UuidValue.fromString(buildingId));
  }

  /// Puts this venue on [assignment] and refreshes the screen.
  Future<String?> assignPack(PackAssignment assignment) async {
    try {
      final detail = await ref
          .read(adminBuildingRepositoryProvider)
          .assignPack(
            UuidValue.fromString(buildingId),
            assignment.packId,
            billingPeriod: assignment.billingPeriod,
            expiresAt: assignment.expiresAt,
          );
      if (ref.mounted) {
        state = AsyncData(detail);
        _refreshOverviews();
      }
      return null;
    } catch (error) {
      final key = mapError(error).l10nKey;
      if (key == 'errorPackPaidActive' && ref.mounted) {
        // Someone else assigned a plan meanwhile: show it behind the dialog.
        ref.invalidateSelf();
      }
      return key;
    }
  }

  /// The pack name and the totals are also shown on screens kept in memory.
  void _refreshOverviews() {
    ref.invalidate(statsViewModelProvider, asReload: true);
    // Not invalidated: that would drop the search the admin came from.
    unawaited(ref.read(buildingsViewModelProvider.notifier).refresh());
  }
}
