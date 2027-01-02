import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../errors/error_mapper.dart';
import '../theme/app_tokens.dart';
import 'app_controls.dart';

/// Shown in place of content that failed to load. It always offers a way on.
class AppLoadErrorView extends StatelessWidget {
  const AppLoadErrorView({
    super.key,
    required this.error,
    required this.onRetry,
    this.retrying = false,
  });

  final Object error;
  final VoidCallback onRetry;

  /// Pass the provider's `isLoading`. A refresh keeps the old error on screen,
  /// so without this the retry button looks as if it did nothing.
  final bool retrying;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _StatusView(
      icon: LucideIcons.cloudOff,
      message: lookupError(l10n, mapError(error).l10nKey),
      actionLabel: l10n.retry,
      onAction: onRetry,
      busy: retrying,
    );
  }
}

/// Shown when a load succeeded and there is nothing to list.
class AppEmptyView extends StatelessWidget {
  const AppEmptyView({
    super.key,
    required this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return _StatusView(
      icon: icon ?? LucideIcons.inbox,
      message: message,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }
}

/// Full page for an address the app does not have.
class AppRouteErrorView extends StatelessWidget {
  const AppRouteErrorView({super.key, required this.onHome});

  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: _StatusView(
            icon: LucideIcons.compass,
            message: l10n.pageNotFound,
            actionLabel: l10n.goHome,
            onAction: onHome,
          ),
        ),
      ),
    );
  }
}

class _StatusView extends StatelessWidget {
  const _StatusView({
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.busy = false,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final muted = ShadTheme.of(context).colorScheme.mutedForeground;
    final label = actionLabel;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        // Scrolls so the button stays reachable on a phone held sideways.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: muted),
              const SizedBox(height: AppSpacing.md),
              Semantics(
                liveRegion: true,
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(color: muted),
                ),
              ),
              if (label != null && onAction != null) ...[
                const SizedBox(height: AppSpacing.lg),
                AppFilledButton(label: label, onPressed: onAction, busy: busy),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
