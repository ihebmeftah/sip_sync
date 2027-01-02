import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/errors/app_notice.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_info_band.dart';
import '../../../core/widgets/app_status_views.dart';
import '../../../core/widgets/back_fallback.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../menu_price.dart';
import '../order_failure.dart';
import '../view_models/customer_order_view_model.dart';
import '../view_models/order_cart_view_model.dart';
import '../view_models/seated_table_view_model.dart';
import '../view_models/venue_menu_view_model.dart';
import '../widgets/quantity_stepper.dart';
import '../widgets/venue_chrome.dart';

/// Selected dishes, the scanned table, and the action that sends the order.
class OrderReviewView extends ConsumerStatefulWidget {
  const OrderReviewView({
    super.key,
    required this.buildingId,
    this.venueName,
    this.currencyCode = '',
  });

  final String buildingId;
  final String? venueName;
  final String currencyCode;

  @override
  ConsumerState<OrderReviewView> createState() => _OrderReviewViewState();
}

class _OrderReviewViewState extends ConsumerState<OrderReviewView> {
  /// Why the last attempt failed. Stays until the customer changes something.
  Object? _failure;

  @override
  Widget build(BuildContext context) {
    final buildingId = widget.buildingId;
    final venueName = widget.venueName;
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final cart = ref.watch(orderCartProvider(buildingId));
    final menu = ref.watch(venueMenuViewModelProvider(buildingId)).value;
    final orderingClosed = menu?.orderingClosedByVenue == true;
    // A link opened without the currency still gets it from the menu.
    final currencyCode = widget.currencyCode.isEmpty
        ? menu?.currencyCode ?? ''
        : widget.currencyCode;
    final soldOut = {
      if (menu != null && !menu.allowOutOfStockOrders)
        for (final article in menu.articles)
          if (article.outOfStockIngredientNames.isNotEmpty) article.id.uuid,
    };
    // Dishes the menu still offers, by id. The others can only be removed.
    final addable = {
      if (menu != null && !orderingClosed)
        for (final article in menu.articles)
          if (!soldOut.contains(article.id.uuid)) article.id.uuid: article,
    };
    ref.listen(orderCartProvider(buildingId), (_, _) => _forgetFailure());
    ref.listen(seatedTableProvider, (previous, next) {
      if (next != null && next.table.tableId != previous?.table.tableId) {
        _forgetFailure();
      }
    });
    final passing = ref.watch(orderPassProvider(buildingId)).isLoading;
    final notice = ref.watch(seatedTableProvider);
    final seated = notice != null && notice.table.buildingId.uuid == buildingId
        ? notice.table
        : null;
    final openAsync = ref.watch(openCustomerOrderProvider);
    final open = openAsync.asData?.value;
    final appending =
        open != null &&
        open.buildingId.uuid == buildingId &&
        open.status == OrderStatus.progress;
    final title = (venueName == null || venueName.trim().isEmpty)
        ? l10n.yourOrder
        : venueName.trim();
    final failure = _failure;

    void scan() {
      TableScanRoute(changing: true, buildingId: buildingId).push(context);
    }

    Future<void> passOrder() async {
      if (cart.isEmpty || passing || openAsync.isLoading) {
        return;
      }
      if (!appending && seated == null) {
        return;
      }
      setState(() => _failure = null);
      try {
        final notifier = ref.read(orderPassProvider(buildingId).notifier);
        final order = appending
            ? await notifier.append(open)
            : await notifier.submit(seated!.tableId);
        if (!context.mounted || order == null) {
          return;
        }
        showAppSnackBar(
          context,
          l10n.orderSent,
          kind: AppNoticeKind.success,
        );
        CustomerOrderRoute(
          id: buildingId,
          orderId: order.id.uuid,
        ).go(context);
      } catch (error) {
        if (!context.mounted) {
          return;
        }
        setState(() => _failure = error);
        if (error is OrderException) {
          // The menu marks what ran out, and an order closed or opened
          // elsewhere changes what this page can do.
          ref.invalidate(venueMenuViewModelProvider(buildingId));
          unawaited(
            ref
                .read(openCustomerOrderProvider.notifier)
                .refresh()
                .catchError((_) {}),
          );
        }
      }
    }

    return BackFallback(
      onBack: () => goToVisitParent(context, buildingId: buildingId),
      child: Scaffold(
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.lg,
                      ),
                      children: [
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: VenueBackButton(buildingId: buildingId),
                        ),
                        Text(
                          l10n.yourOrder,
                          style: text.labelLarge?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: text.displaySmall,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        if (cart.isEmpty)
                          const SizedBox.shrink()
                        else if (appending)
                          _TableBand(number: open.tableNumber)
                        else if (seated == null)
                          AppInfoBand(
                            message: l10n.scanTableToOrder,
                            icon: AppIcons.qrScan,
                          )
                        else
                          _TableBand(
                            number: seated.number,
                            onChange: passing ? null : scan,
                          ),
                        const SizedBox(height: AppSpacing.lg),
                        if (cart.isEmpty)
                          // The cart is gone after a web refresh. Lead back to
                          // the dishes instead of a page that can do nothing.
                          AppEmptyView(
                            message: l10n.orderEmpty,
                            icon: AppIcons.menuBook,
                            actionLabel: l10n.browseMenu,
                            onAction: () {
                              if (context.canPop()) {
                                context.pop();
                                return;
                              }
                              VenueMenuRoute(
                                id: buildingId,
                                venueName: venueName,
                              ).go(context);
                            },
                          )
                        else
                          for (final line in cart) ...[
                            _ReviewLine(
                              line: line,
                              currencyCode: currencyCode,
                              unavailable: soldOut.contains(line.articleId),
                              onAdd:
                                  passing ||
                                      !addable.containsKey(
                                        line.articleId,
                                      )
                                  ? null
                                  : () {
                                      final added = ref
                                          .read(
                                            orderCartProvider(
                                              buildingId,
                                            ).notifier,
                                          )
                                          .add(addable[line.articleId]!);
                                      if (!added) {
                                        showAppSnackBar(
                                          context,
                                          l10n.cartLimit,
                                        );
                                      }
                                    },
                              onRemove: passing
                                  ? null
                                  : () => ref
                                        .read(
                                          orderCartProvider(
                                            buildingId,
                                          ).notifier,
                                        )
                                        .remove(line.articleId),
                            ),
                            const Divider(height: AppSpacing.xl),
                          ],
                      ],
                    ),
                  ),
                  if (cart.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.lg,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (failure != null)
                            AppErrorBanner(
                              message: orderFailureMessage(l10n, failure),
                            )
                          else if (orderingClosed)
                            AppErrorBanner(
                              message: l10n.errorCustomerOrderingDisabled,
                            ),

                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.total,
                                  style: text.titleMedium,
                                ),
                              ),
                              Text(
                                formatMenuPrice(cartTotal(cart), currencyCode),
                                style: text.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          if (!appending && seated == null)
                            AppFilledButton(
                              label: l10n.scanTable,
                              icon: AppIcons.qrScan,
                              onPressed: openAsync.isLoading ? null : scan,
                            )
                          else
                            AppFilledButton(
                              label: appending
                                  ? l10n.addToOrder
                                  : l10n.passOrder,
                              icon: AppIcons.check,
                              busy: passing || openAsync.isLoading,
                              onPressed: orderingClosed
                                  ? null
                                  : () => passOrder(),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _forgetFailure() {
    if (_failure != null) {
      setState(() => _failure = null);
    }
  }
}

class _TableBand extends StatelessWidget {
  const _TableBand({required this.number, this.onChange});

  final int number;

  /// Scans another table. Null while an open order holds this one.
  final VoidCallback? onChange;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.mist,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.moss.withValues(alpha: 0.28)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            const Icon(AppIcons.table, color: AppColors.moss),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.yourTable,
                    style: text.labelLarge?.copyWith(
                      color: AppColors.moss,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    l10n.seatedAt(number),
                    style: text.titleMedium?.copyWith(color: AppColors.moss),
                  ),
                ],
              ),
            ),
            if (onChange != null)
              Flexible(
                child: TextButton(
                  onPressed: onChange,
                  child: Text(l10n.changeTable, textAlign: TextAlign.center),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// One dish with its count. The server still gets one line per unit.
class _ReviewLine extends StatelessWidget {
  const _ReviewLine({
    required this.line,
    required this.currencyCode,
    required this.onAdd,
    required this.onRemove,
    this.unavailable = false,
  });

  final CartLine line;
  final String currencyCode;
  final VoidCallback? onAdd;
  final VoidCallback? onRemove;

  /// The menu says this dish ran out since it was added.
  final bool unavailable;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                line.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.titleMedium,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              formatMenuPrice(line.lineTotal, currencyCode),
              style: text.titleMedium,
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                unavailable
                    ? l10n.dishUnavailable
                    : line.quantity > 1
                    ? '${line.quantity} × ${formatMenuPrice(line.unitPrice, currencyCode)}'
                    : '',
                style: text.bodyMedium?.copyWith(
                  color: unavailable ? scheme.error : scheme.onSurfaceVariant,
                ),
              ),
            ),
            QuantityStepper(
              quantity: line.quantity,
              onAdd: onAdd,
              onRemove: onRemove,
            ),
          ],
        ),
      ],
    );
  }
}
