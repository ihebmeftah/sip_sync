import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/app_tokens.dart';
import 'app_controls.dart';

/// Split daylight panel + form on wide windows; stacked hero + form on compact.
class AuthShell extends StatelessWidget {
  const AuthShell({super.key, required this.form});

  final Widget form;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= AppBreakpoints.expanded;
            final l10n = AppLocalizations.of(context)!;
            if (wide) {
              return Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: _HeroPanel(l10n: l10n, expanded: true),
                  ),
                  Expanded(
                    flex: 4,
                    child: ColoredBox(
                      color: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerLowest,
                      child: _FormPane(form: form),
                    ),
                  ),
                ],
              );
            }
            // An open keyboard leaves little room, and the form needs it. The
            // box stays in the tree so the form below keeps its focus.
            final roomy = constraints.maxHeight >= 480;
            return Column(
              children: [
                SizedBox(
                  height: roomy
                      ? math.min(184, constraints.maxHeight * 0.24)
                      : 0,
                  width: double.infinity,
                  child: roomy ? _HeroPanel(l10n: l10n, expanded: false) : null,
                ),
                Expanded(
                  child: ColoredBox(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerLowest,
                    // The hero already covers the status bar.
                    child: _FormPane(form: form, topInset: !roomy),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FormPane extends StatelessWidget {
  const _FormPane({required this.form, this.topInset = true});

  final Widget form;
  final bool topInset;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: topInset,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppBreakpoints.formMax),
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.lg,
              AppSpacing.xl,
              AppSpacing.xxl,
            ),
            children: [
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: LocaleSwitcher(),
              ),
              const SizedBox(height: AppSpacing.lg),
              form,
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.l10n, required this.expanded});

  final AppLocalizations l10n;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        const CustomPaint(painter: _DaylightPainter()),
        SafeArea(
          child: Padding(
            padding: expanded
                ? const EdgeInsets.all(AppSpacing.xxl)
                : const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.sm,
                    AppSpacing.xl,
                    AppSpacing.lg,
                  ),
            child: Align(
              alignment: AlignmentDirectional.bottomStart,
              child: _ShrinkToFit(
                maxWidth: 460,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/branding/logo.png',
                      height: expanded ? 52 : 40,
                      fit: BoxFit.contain,
                      alignment: AlignmentDirectional.centerStart,
                      semanticLabel: l10n.appTitle,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      l10n.atmosphereTitle,
                      style: expanded ? text.displaySmall : text.headlineSmall,
                    ),
                    if (expanded) ...[
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        l10n.atmosphereBody,
                        style: text.bodyLarge?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Scales the hero copy down when a long translation or a short window leaves
/// it less height than it needs.
class _ShrinkToFit extends StatelessWidget {
  const _ShrinkToFit({required this.maxWidth, required this.child});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.bottomStart,
        child: SizedBox(
          width: math.min(maxWidth, constraints.maxWidth),
          child: child,
        ),
      ),
    );
  }
}

class _DaylightPainter extends CustomPainter {
  const _DaylightPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = AppColors.paper);
    canvas.drawCircle(
      Offset(size.width * 0.12, size.height * 0.08),
      size.shortestSide * 0.42,
      Paint()..color = AppColors.clay.withValues(alpha: 0.95),
    );
    canvas.drawCircle(
      Offset(size.width * 0.92, size.height * 0.92),
      size.shortestSide * 0.38,
      Paint()..color = AppColors.mist.withValues(alpha: 0.95),
    );
    canvas.drawCircle(
      Offset(size.width * 0.72, size.height * 0.28),
      size.shortestSide * 0.16,
      Paint()..color = AppColors.apricot.withValues(alpha: 0.16),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
