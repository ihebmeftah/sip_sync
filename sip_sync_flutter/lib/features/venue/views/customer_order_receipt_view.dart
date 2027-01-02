import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/errors/app_notice.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_info_band.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/back_fallback.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../orders/order_cancellation_label.dart';
import '../menu_price.dart';
import '../view_models/customer_order_view_model.dart';
import '../../orders/widgets/order_status_chip.dart';
import '../widgets/venue_chrome.dart';

/// The order the venue received: ticket, table, and prices.
class CustomerOrderReceiptView extends ConsumerWidget {
  const CustomerOrderReceiptView({
    super.key,
    required this.buildingId,
    required this.orderId,
  });

  final String buildingId;
  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final order = ref.watch(customerOrderDetailProvider(orderId));
    return BackFallback(
      onBack: () => goToVisitParent(context, buildingId: buildingId),
      child: Scaffold(
        body: SafeArea(
          child: order.when(
            loading: () => const AppScreenLoader(),
            error: (error, _) => Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: VenueBackButton(buildingId: buildingId),
                  ),
                  const Spacer(),
                  LoadFailureNotice(error: error),
                  AppErrorBanner(
                    message: lookupError(l10n, mapError(error).l10nKey),
                  ),
                  AppTonalButton(
                    label: l10n.retry,
                    busy: order.isLoading,
                    onPressed: () =>
                        ref.invalidate(customerOrderDetailProvider(orderId)),
                  ),
                  const Spacer(),
                ],
              ),
            ),
            data: (page) {
              final text = Theme.of(context).textTheme;
              final scheme = Theme.of(context).colorScheme;
              return Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.sm,
                      AppSpacing.lg,
                      AppSpacing.xl,
                    ),
                    children: [
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: VenueBackButton(buildingId: buildingId),
                      ),
                      Text(l10n.orderRef(page.ref), style: text.displaySmall),
                      const SizedBox(height: AppSpacing.sm),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: OrderStatusChip(status: page.status),
                      ),
                      if (page.status == OrderStatus.progress) ...[
                        const SizedBox(height: AppSpacing.md),
                        AppInfoBand(message: l10n.orderCancelWindowNote),
                      ],
                      if (page.cancellationReason != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          orderCancellationReasonLabel(
                            l10n,
                            page.cancellationReason!,
                          ),
                          style: text.bodyLarge?.copyWith(
                            color: AppColors.rose,
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.lg),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.mist,
                          borderRadius: BorderRadius.circular(AppRadii.lg),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Row(
                            children: [
                              const Icon(AppIcons.table, color: AppColors.moss),
                              const SizedBox(width: AppSpacing.md),
                              Text(
                                l10n.tableNumber(page.tableNumber),
                                style: text.titleMedium?.copyWith(
                                  color: AppColors.moss,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      for (final line in page.lines) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    line.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: text.titleMedium,
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  OrderItemStatusChip(status: line.status),
                                  if (line.cancellationReason != null) ...[
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      orderCancellationReasonLabel(
                                        l10n,
                                        line.cancellationReason!,
                                      ),
                                      style: text.bodySmall?.copyWith(
                                        color: AppColors.rose,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Text(
                              formatMenuPrice(
                                line.unitPrice,
                                page.currencyCode,
                              ),
                              style: text.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                      const Divider(),
                      Row(
                        children: [
                          Expanded(
                            child: Text(l10n.total, style: text.titleLarge),
                          ),
                          Text(
                            formatMenuPrice(
                              page.totalAmount,
                              page.currencyCode,
                            ),
                            style: text.titleLarge?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
