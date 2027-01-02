import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/access/floor_access.dart';
import '../../../core/di/app_providers.dart';
import '../../../core/errors/app_notice.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/app_status_views.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/order_draft_view_model.dart';
import '../view_models/order_kitchen_board_view_model.dart';
import '../view_models/orders_view_model.dart';
import '../widgets/cancellation_reason_dialog.dart';
import '../widgets/order_item_info_sheet.dart';
import '../widgets/order_item_workflow.dart';
import '../widgets/order_status_labels.dart';

/// Full-screen order detail: compact item actions, table summary, add lines.
class OrderDetailView extends ConsumerStatefulWidget {
  const OrderDetailView({
    super.key,
    required this.buildingId,
    required this.orderId,
  });

  final String buildingId;
  final String orderId;

  @override
  ConsumerState<OrderDetailView> createState() => _OrderDetailViewState();
}

class _OrderDetailViewState extends ConsumerState<OrderDetailView> {
  String? _errorKey;
  UuidValue? _busyItemId;
  var _cancellingOrder = false;

  /// Result of the last change made here. The list may have dropped the ticket
  /// by then, because it no longer matches the chosen filter.
  OrderView? _saved;

  /// Newest copy among the live board, the list, and the server lookup.
  OrderView? _newest(Iterable<OrderView?> copies) {
    OrderView? newest;
    for (final copy in copies) {
      if (copy == null || copy.id.uuid != widget.orderId) {
        continue;
      }
      if (newest == null || copy.updatedAt.isAfter(newest.updatedAt)) {
        newest = copy;
      }
    }
    return newest;
  }

  void _back() => OrdersRoute(buildingId: widget.buildingId).go(context);

  Future<void> _advance(OrderItemView item) async {
    final building = ref.read(buildingSelectionProvider);
    final next = nextOrderItemStatusForBuilding(
      item.status,
      strictMode: building?.strictMode ?? false,
      steps: normalizeStrictModeSteps(building?.strictModeSteps),
    );
    if (next == null || _busyItemId != null) return;
    await _setItemStatus(item, next);
  }

  Future<void> _pay(OrderItemView item) async {
    if (_busyItemId != null) return;
    await _setItemStatus(item, OrderItemStatus.payed);
  }

  Future<void> _setItemStatus(
    OrderItemView item,
    OrderItemStatus status, {
    OrderCancellationReason? reason,
  }) async {
    setState(() {
      _busyItemId = item.id;
      _errorKey = null;
    });
    try {
      final saved = await ref
          .read(ordersViewModelProvider(widget.buildingId).notifier)
          .updateItemStatus(
            id: item.id,
            status: status,
            cancellationReason: reason,
          );
      if (!mounted) return;
      setState(() => _saved = saved);
      if (status == OrderItemStatus.cancelled) showSavedSnackBar(context);
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorKey = captureError(context, error));
    } finally {
      if (mounted) setState(() => _busyItemId = null);
    }
  }

  Future<void> _cancelLine(OrderItemView item) async {
    if (_busyItemId != null) return;
    final reason = await showCancellationReasonDialog(context);
    if (reason == null || !mounted) return;
    await _setItemStatus(item, OrderItemStatus.cancelled, reason: reason);
  }

  void _addArticles(OrderView order) {
    if (order.venueTableId == null || order.tableNumber == null) return;
    ref
        .read(orderDraftViewModelProvider(widget.buildingId).notifier)
        .beginAppend(
          orderId: order.id,
          tableId: order.venueTableId!,
          tableNumber: order.tableNumber!,
        );
    OrderCreateArticlesRoute(buildingId: widget.buildingId).go(context);
  }

  Future<void> _cancelOrder(OrderView order) async {
    if (_cancellingOrder) return;
    final reason = await showCancellationReasonDialog(context);
    if (reason == null || !mounted) return;
    setState(() {
      _cancellingOrder = true;
      _errorKey = null;
    });
    try {
      final saved = await ref
          .read(ordersViewModelProvider(widget.buildingId).notifier)
          .cancelOrder(order.id, reason);
      if (!mounted) return;
      setState(() {
        _cancellingOrder = false;
        _saved = saved;
      });
      showSavedSnackBar(context);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _cancellingOrder = false;
        _errorKey = captureError(context, error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final currency = ref.watch(buildingSelectionProvider)?.currencyCode ?? '';
    final lookup = ref.watch(orderByIdProvider(widget.orderId));
    final order = _newest([
      _saved,
      ...?ref.watch(orderKitchenBoardProvider(widget.buildingId)).value?.orders,
      ...?ref.watch(ordersViewModelProvider(widget.buildingId)).value?.orders,
      lookup.value,
    ]);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          order == null ? l10n.navOrders : l10n.orderRefTitle(order.ref),
        ),
        actions: [
          IconButton(
            tooltip: l10n.orderInfo,
            visualDensity: VisualDensity.compact,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            padding: EdgeInsets.zero,
            onPressed: order == null
                ? null
                : () => showOrderInfoDialog(
                    context,
                    order: order,
                    currency: currency,
                  ),
            icon: const Icon(Icons.info_outline, size: 20),
          ),
        ],
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back),
          onPressed: _back,
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppBreakpoints.pageMax),
          child: Builder(
            builder: (context) {
              if (order == null) {
                return _missing(l10n, lookup);
              }
              return ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  96,
                ),
                children: [
                  _OrderHeaderCard(
                    order: order,
                    currency: currency,
                    cancelling: _cancellingOrder,
                    busyItem: _busyItemId != null,
                    onOpenTables: () =>
                        TablesRoute(buildingId: widget.buildingId).go(context),
                    onAddArticles:
                        order.status == OrderStatus.progress &&
                            order.venueTableId != null &&
                            FloorAccess.fromSession(
                              ref.watch(appSessionStoreProvider),
                            ).canCreateOrders
                        ? () => _addArticles(order)
                        : null,
                    addArticlesEnabled:
                        ref
                            .watch(buildingSelectionProvider)
                            ?.allowAppendingItemsToOrder ??
                        true,
                    onCancelOrder:
                        order.status == OrderStatus.progress &&
                            FloorAccess.fromSession(
                              ref.watch(appSessionStoreProvider),
                            ).canCancel &&
                            !orderCancelLocked(order)
                        ? () => _cancelOrder(order)
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.orderItemsHeading,
                    style: text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  for (final item in order.items)
                    _OrderItemCard(
                      key: ValueKey(item.id.uuid),
                      order: order,
                      item: item,
                      currency: currency,
                      orderOpen: order.status == OrderStatus.progress,
                      busy: _busyItemId == item.id,
                      actionsLocked: _cancellingOrder,
                      floorAccess: FloorAccess.fromSession(
                        ref.watch(appSessionStoreProvider),
                      ),
                      isOwner: ref.watch(appSessionStoreProvider).isOwner,
                      seesAll:
                          ref.watch(appSessionStoreProvider).isOwner ||
                          FloorAccess.fromSession(
                            ref.watch(appSessionStoreProvider),
                          ).canConsultAll,
                      actorType: ref.watch(appSessionStoreProvider).actorType,
                      actorId: ref.watch(appSessionStoreProvider).actorId,
                      strictMode:
                          ref.watch(buildingSelectionProvider)?.strictMode ??
                          false,
                      strictModeSteps: normalizeStrictModeSteps(
                        ref.watch(buildingSelectionProvider)?.strictModeSteps,
                      ),
                      onAdvance: () => _advance(item),
                      onPay: () => _pay(item),
                      onCancel: () => _cancelLine(item),
                      onInfo: () => showOrderItemInfoDialog(
                        context,
                        item: item,
                        currency: currency,
                        steps: normalizeStrictModeSteps(
                          ref.read(buildingSelectionProvider)?.strictModeSteps,
                        ),
                      ),
                    ),
                  if (_errorKey != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    AppErrorBanner(message: lookupError(l10n, _errorKey!)),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  /// No copy of the ticket anywhere: still loading, gone, or unreachable.
  Widget _missing(AppLocalizations l10n, AsyncValue<OrderView> lookup) {
    final error = lookup.error;
    if (error == null) {
      return const AppScreenLoader();
    }
    final key = mapError(error).l10nKey;
    if (const {
      'errorNotFound',
      'errorNotAuthorized',
      'errorOrderPermissionDenied',
    }.contains(key)) {
      return AppEmptyView(
        icon: Icons.receipt_long_outlined,
        message: lookupError(l10n, key),
        actionLabel: l10n.backToList,
        onAction: _back,
      );
    }
    return AppLoadErrorView(
      error: error,
      retrying: lookup.isLoading,
      onRetry: () => ref.invalidate(orderByIdProvider(widget.orderId)),
    );
  }
}

class _OrderHeaderCard extends StatelessWidget {
  const _OrderHeaderCard({
    required this.order,
    required this.currency,
    required this.onOpenTables,
    required this.cancelling,
    required this.busyItem,
    this.onAddArticles,
    this.addArticlesEnabled = true,
    this.onCancelOrder,
  });

  final OrderView order;
  final String currency;
  final VoidCallback onOpenTables;
  final bool cancelling;
  final bool busyItem;
  final VoidCallback? onAddArticles;
  final bool addArticlesEnabled;
  final VoidCallback? onCancelOrder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Material(
                color: scheme.secondaryContainer,
                borderRadius: BorderRadius.circular(AppRadii.md),
                child: InkWell(
                  onTap: onOpenTables,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.table_restaurant_outlined,
                          size: 20,
                          color: scheme.onSecondaryContainer,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Flexible(
                          child: Text(
                            order.tableNumber == null
                                ? l10n.orderNoTable
                                : l10n.orderTableNumber(order.tableNumber!),
                            style: text.titleSmall?.copyWith(
                              color: scheme.onSecondaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Text(
                formatOrderMoney(order.totalAmount, currency),
                style: text.titleMedium?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              OrderStatusChip(status: order.status),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  l10n.orderLaunchedBy(
                    formatOrderActor(l10n, order.launchedBy),
                  ),
                  style: text.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (order.lastPaidBy != null)
                Expanded(
                  child: Text(
                    l10n.orderLastPaidBy(
                      formatOrderActor(l10n, order.lastPaidBy!),
                    ),
                    style: text.bodySmall,
                    textAlign: TextAlign.end,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
          if (order.cancelledBy != null) ...[
            const SizedBox(height: 4),
            Text(
              l10n.orderCancelledBy(formatOrderActor(l10n, order.cancelledBy!)),
              style: text.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (order.cancellationReason != null)
              Text(
                orderCancellationReasonLabel(l10n, order.cancellationReason!),
                style: text.bodySmall?.copyWith(color: scheme.error),
              ),
          ],
          if (onAddArticles != null || onCancelOrder != null) ...[
            const SizedBox(height: AppSpacing.md),
            AppActionsWrap(
              children: [
                if (onAddArticles != null)
                  Tooltip(
                    message: addArticlesEnabled
                        ? l10n.orderAppendArticles
                        : l10n.orderAppendArticlesDisabled,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 44),
                      ),
                      onPressed: cancelling || busyItem || !addArticlesEnabled
                          ? null
                          : onAddArticles,
                      icon: const Icon(Icons.add, size: 18),
                      label: AppButtonLabel(l10n.orderAppendArticles),
                    ),
                  ),
                if (onCancelOrder != null)
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: scheme.error,
                      side: BorderSide(
                        color: scheme.error.withValues(alpha: 0.5),
                      ),
                      minimumSize: const Size(0, 44),
                    ),
                    onPressed: cancelling || busyItem ? null : onCancelOrder,
                    icon: cancelling
                        ? SizedBox(
                            width: 14,
                            height: 14,
                            child: AppBusyIndicator(color: scheme.error),
                          )
                        : const Icon(Icons.cancel_outlined, size: 18),
                    label: AppButtonLabel(l10n.cancelOrder),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _OrderItemCard extends StatelessWidget {
  const _OrderItemCard({
    super.key,
    required this.order,
    required this.item,
    required this.currency,
    required this.orderOpen,
    required this.busy,
    required this.actionsLocked,
    required this.floorAccess,
    required this.isOwner,
    required this.seesAll,
    required this.actorType,
    required this.actorId,
    required this.strictMode,
    required this.strictModeSteps,
    required this.onAdvance,
    required this.onPay,
    required this.onCancel,
    required this.onInfo,
  });

  final OrderView order;
  final OrderItemView item;
  final String currency;
  final bool orderOpen;
  final bool busy;
  final bool actionsLocked;
  final FloorAccess floorAccess;
  final bool isOwner;
  final bool seesAll;
  final ActorType? actorType;
  final UuidValue? actorId;
  final bool strictMode;
  final List<StrictModeStep> strictModeSteps;
  final VoidCallback onAdvance;
  final VoidCallback onPay;
  final VoidCallback onCancel;
  final VoidCallback onInfo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final next = nextOrderItemStatusForBuilding(
      item.status,
      strictMode: strictMode,
      steps: strictModeSteps,
    );
    final showPay =
        canJumpToPayed(
          item.status,
          strictMode: strictMode,
          steps: strictModeSteps,
        ) &&
        canAdvanceWorkflowItem(
          order: order,
          item: item,
          next: OrderItemStatus.payed,
          access: floorAccess,
          isOwner: isOwner,
          seesAll: seesAll,
          actorType: actorType,
          actorId: actorId,
        );
    final canAct =
        orderOpen &&
        item.status != OrderItemStatus.payed &&
        item.status != OrderItemStatus.cancelled;
    final showAdvance =
        canAct &&
        canAdvanceWorkflowItem(
          order: order,
          item: item,
          next: next,
          access: floorAccess,
          isOwner: isOwner,
          seesAll: seesAll,
          actorType: actorType,
          actorId: actorId,
        );
    final showCancel =
        canAct && floorAccess.canCancel && !lineCancelLocked(item);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: AppSurfaceCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.articleName,
                        style: text.titleMedium,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      OrderItemStatusChip(status: item.status),
                      if (item.cancellationReason != null)
                        Text(
                          orderCancellationReasonLabel(
                            l10n,
                            item.cancellationReason!,
                          ),
                          style: text.bodySmall?.copyWith(color: scheme.error),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  formatOrderMoney(item.unitPrice, currency),
                  style: text.labelLarge?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  tooltip: l10n.orderItemInfo,
                  onPressed: onInfo,
                  icon: const Icon(Icons.info_outline, size: 20),
                ),
              ],
            ),
            if (showCancel || showAdvance || (canAct && showPay)) ...[
              const SizedBox(height: AppSpacing.md),
              // Cancel sits at the far side from the step tapped all day.
              Row(
                children: [
                  if (showCancel)
                    IconButton(
                      tooltip: l10n.cancelOrderItem,
                      onPressed: busy || actionsLocked ? null : onCancel,
                      color: scheme.error,
                      icon: const Icon(Icons.cancel_outlined),
                    ),
                  Expanded(
                    child: Wrap(
                      alignment: WrapAlignment.end,
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        if (canAct && showPay)
                          OutlinedButton(
                            onPressed: busy || actionsLocked ? null : onPay,
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 44),
                            ),
                            child: AppButtonLabel(l10n.orderItemPayNow),
                          ),
                        if (showAdvance)
                          FilledButton.icon(
                            onPressed: busy || actionsLocked ? null : onAdvance,
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(0, 44),
                            ),
                            iconAlignment: IconAlignment.end,
                            icon: busy
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: AppBusyIndicator(),
                                  )
                                : Icon(
                                    next == OrderItemStatus.payed
                                        ? Icons.payments_outlined
                                        : Icons.arrow_forward,
                                    size: 18,
                                  ),
                            label: AppButtonLabel(
                              next == OrderItemStatus.payed
                                  ? l10n.orderItemPayNow
                                  : orderItemStatusLabel(l10n, next!),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
