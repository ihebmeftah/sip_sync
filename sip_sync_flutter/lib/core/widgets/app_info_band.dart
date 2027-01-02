import 'package:material_ui/material_ui.dart';

import '../theme/app_icons.dart';
import '../theme/app_tokens.dart';

/// Neutral note: why something is unavailable, or what to do next.
///
/// Failures use `AppErrorBanner` instead.
class AppInfoBand extends StatelessWidget {
  const AppInfoBand({
    super.key,
    required this.message,
    this.icon = AppIcons.error,
  });

  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: scheme.onSurface),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
