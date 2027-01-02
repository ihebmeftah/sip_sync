import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/app_status_views.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/access_profiles_view_model.dart';
import 'access_profile_form_view.dart';

/// Loads an access profile from the building list, then shows the edit form.
class AccessProfileEditPage extends ConsumerWidget {
  const AccessProfileEditPage({
    super.key,
    required this.buildingId,
    required this.accessId,
  });

  final String buildingId;
  final String accessId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(accessCatalogProvider(buildingId));

    return async.when(
      loading: () => ColoredBox(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: const AppScreenLoader(),
      ),
      error: (error, _) => AppLoadErrorView(
        error: error,
        retrying: async.isLoading,
        onRetry: () => ref.invalidate(accessCatalogProvider(buildingId)),
      ),
      data: (profiles) {
        EmployeeAccessView? existing;
        for (final p in profiles) {
          if (p.id.uuid == accessId.toLowerCase()) {
            existing = p;
            break;
          }
        }
        if (existing == null) {
          return AppEmptyView(
            message: l10n.errorNotFound,
            actionLabel: l10n.navAccessProfiles,
            onAction: () =>
                AccessProfilesRoute(buildingId: buildingId).go(context),
          );
        }
        return AccessProfileFormView(
          key: ValueKey(accessId),
          buildingId: buildingId,
          existing: existing,
        );
      },
    );
  }
}
