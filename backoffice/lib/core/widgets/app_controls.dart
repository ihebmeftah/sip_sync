import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../di/locale_controller.dart';
import '../errors/error_mapper.dart';
import '../theme/app_tokens.dart';
import 'app_loader.dart';

class AppFilledButton extends StatelessWidget {
  const AppFilledButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final foreground = ShadTheme.of(context).colorScheme.primaryForeground;
    return ShadButton(
      width: double.infinity,
      onPressed: busy ? null : onPressed,
      child: busy
          ? SizedBox(
              height: 16,
              width: 16,
              child: AppBusyIndicator(color: foreground),
            )
          : Text(label),
    );
  }
}

/// Button text that turns into a spinner while [busy], for dialog actions.
class AppBusyLabel extends StatelessWidget {
  const AppBusyLabel({super.key, required this.label, required this.busy});

  final String label;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    if (!busy) {
      return Text(label);
    }
    return SizedBox(
      height: 16,
      width: 16,
      child: AppBusyIndicator(
        color: ShadTheme.of(context).colorScheme.primaryForeground,
      ),
    );
  }
}

/// Scrolls a long form so the widget behind [key] is on screen.
///
/// Save stays pinned at the bottom, so without this a rejected field above the
/// fold looks as if the button did nothing.
void revealFormField(GlobalKey key) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final target = key.currentContext;
    if (target == null || !target.mounted) {
      return;
    }
    Scrollable.ensureVisible(
      target,
      alignment: 0.1,
      duration: const Duration(milliseconds: 200),
    );
  });
}

/// Label above a shadcn input. Forms stay readable when the field has a value.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.obscure = false,
    this.keyboardType,
    this.prefixIcon,
    this.textInputAction,
    this.hint,
    this.error,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final bool obscure;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final TextInputAction? textInputAction;
  final String? hint;

  /// Shown under the field when the view rejected the value before a request.
  final String? error;
  final ValueChanged<String>? onChanged;

  /// Enter on the keyboard. Set it on the last field to send the form.
  final ValueChanged<String>? onSubmitted;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = ShadTheme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.label, style: theme.textTheme.small),
          if (widget.hint != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(widget.hint!, style: theme.textTheme.muted),
          ],
          const SizedBox(height: AppSpacing.sm),
          ShadInput(
            controller: widget.controller,
            obscureText: _hidden,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
            leading: widget.prefixIcon == null
                ? null
                : Icon(widget.prefixIcon, size: 16),
            trailing: widget.obscure
                ? Tooltip(
                    message: _hidden ? l10n.showPassword : l10n.hidePassword,
                    // Kept small so both sign-in fields have the same height.
                    child: ShadIconButton.ghost(
                      width: 24,
                      height: 20,
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        _hidden ? LucideIcons.eye : LucideIcons.eyeOff,
                        size: 16,
                      ),
                      onPressed: () => setState(() => _hidden = !_hidden),
                    ),
                  )
                : null,
          ),
          if (widget.error != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              widget.error!,
              style: theme.textTheme.small.copyWith(
                color: theme.colorScheme.destructive,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class AppErrorBanner extends StatelessWidget {
  const AppErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.destructive.withValues(alpha: 0.08),
          borderRadius: theme.radius,
          border: Border.all(
            color: theme.colorScheme.destructive.withValues(alpha: 0.35),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Text(
            message,
            style: theme.textTheme.small.copyWith(
              color: theme.colorScheme.destructive,
            ),
          ),
        ),
      ),
    );
  }
}

/// Above rows that are still shown after their refresh failed.
class AppRefreshErrorBanner extends StatelessWidget {
  const AppRefreshErrorBanner({
    super.key,
    required this.error,
    required this.onRetry,
  });

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppErrorBanner(message: lookupError(l10n, mapError(error).l10nKey)),
          ShadButton.outline(onPressed: onRetry, child: Text(l10n.retry)),
        ],
      ),
    );
  }
}

class AppSurfaceCard extends StatelessWidget {
  const AppSurfaceCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.card,
        borderRadius: theme.radius,
        border: Border.all(color: theme.colorScheme.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: child,
      ),
    );
  }
}

class LocaleSwitcher extends ConsumerWidget {
  const LocaleSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(localeControllerProvider);
    const locales = [Locale('en'), Locale('fr'), Locale('ar')];
    return Wrap(
      spacing: AppSpacing.sm,
      children: [
        for (final locale in locales)
          ShadButton.raw(
            variant: current.languageCode == locale.languageCode
                ? ShadButtonVariant.secondary
                : ShadButtonVariant.ghost,
            size: ShadButtonSize.sm,
            onPressed: () =>
                ref.read(localeControllerProvider.notifier).setLocale(locale),
            child: Text(locale.languageCode.toUpperCase()),
          ),
      ],
    );
  }
}

class LocaleMenuButton extends ConsumerWidget {
  const LocaleMenuButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return PopupMenuButton<Locale>(
      tooltip: l10n.language,
      icon: const Icon(LucideIcons.languages, size: 18),
      onSelected: (locale) =>
          ref.read(localeControllerProvider.notifier).setLocale(locale),
      itemBuilder: (context) => const [
        PopupMenuItem(value: Locale('en'), child: Text('EN')),
        PopupMenuItem(value: Locale('fr'), child: Text('FR')),
        PopupMenuItem(value: Locale('ar'), child: Text('AR')),
      ],
    );
  }
}
