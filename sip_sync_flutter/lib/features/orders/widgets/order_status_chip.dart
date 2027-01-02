import 'package:material_ui/material_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Status of a whole order. Each status has its own icon, so it never depends
/// on colour alone.
class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (status) {
      OrderStatus.progress => _Chip(
        label: l10n.orderStatusProgress,
        icon: AppIcons.schedule,
        background: AppColors.clay,
        foreground: AppColors.apricotDeep,
      ),
      OrderStatus.payed => _Chip.paid(l10n),
      OrderStatus.cancelled => _Chip.cancelled(l10n),
    };
  }
}

/// Status of one dish, from waiting to paid.
class OrderItemStatusChip extends StatelessWidget {
  const OrderItemStatusChip({super.key, required this.status});

  final OrderItemStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (status) {
      OrderItemStatus.progress => _Chip(
        label: l10n.orderStatusProgress,
        icon: AppIcons.schedule,
        background: AppColors.sand,
        foreground: AppColors.ink,
      ),
      OrderItemStatus.picked => _Chip(
        label: l10n.itemStatusPicked,
        icon: AppIcons.restaurant,
        background: AppColors.clay,
        foreground: AppColors.apricotDeep,
      ),
      // The one status the customer waits for, so it is the strongest.
      OrderItemStatus.ready => _Chip(
        label: l10n.itemStatusReady,
        icon: AppIcons.notifications,
        background: AppColors.moss,
        foreground: AppColors.paper,
      ),
      OrderItemStatus.served => _Chip(
        label: l10n.itemStatusServed,
        icon: AppIcons.check,
        background: AppColors.mist,
        foreground: AppColors.moss,
      ),
      OrderItemStatus.payed => _Chip.paid(l10n),
      OrderItemStatus.cancelled => _Chip.cancelled(l10n),
    };
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    this.outlined = false,
  });

  _Chip.paid(AppLocalizations l10n)
    : this(
        label: l10n.orderStatusPayed,
        icon: AppIcons.receipt,
        background: AppColors.field,
        foreground: AppColors.ink,
        outlined: true,
      );

  _Chip.cancelled(AppLocalizations l10n)
    : this(
        label: l10n.orderStatusCancelled,
        icon: AppIcons.close,
        background: AppColors.field,
        foreground: AppColors.rose,
        outlined: true,
      );

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: outlined
            ? Border.all(color: foreground.withValues(alpha: 0.5))
            : null,
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.sm,
          AppSpacing.xs,
          AppSpacing.md,
          AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: foreground),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
