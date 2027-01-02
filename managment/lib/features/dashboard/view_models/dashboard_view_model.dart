import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../cash_register/view_models/cash_register_view_model.dart';

part 'dashboard_view_model.g.dart';

/// Today's house counts for one building.
///
/// The local calendar day is sent as UTC midnight, matching the reservation list.
/// A new visit loads fresh counts; pull to refresh does the same while the screen stays open.
@riverpod
class DashboardViewModel extends _$DashboardViewModel {
  @override
  Future<DashboardSummary> build(String buildingId) {
    return _load(buildingId);
  }

  /// Reloads counts without clearing the numbers already on screen.
  ///
  /// Also reloads the open register so a shift opened on another device
  /// retargets this band and the order board. Throws when the numbers on screen
  /// could not be replaced, so the caller can say they are old.
  Future<void> refresh() async {
    ref.invalidate(openCashRegisterProvider(buildingId));
    try {
      final next = await _load(buildingId);
      if (ref.mounted) {
        state = AsyncData(next);
      }
    } catch (error, stackTrace) {
      if (!ref.mounted) {
        return;
      }
      if (state.hasValue) {
        rethrow;
      }
      state = AsyncError(error, stackTrace);
    }
  }

  Future<DashboardSummary> _load(String buildingId) {
    final now = DateTime.now();
    final day = DateTime.utc(now.year, now.month, now.day);
    return ref
        .read(dashboardRepositoryProvider)
        .summary(UuidValue.fromString(buildingId), day);
  }
}
