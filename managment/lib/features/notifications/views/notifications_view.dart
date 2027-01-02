import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/errors/app_notice.dart';
import '../../../core/paging/list_paging.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/app_status_views.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../notification_copy.dart';
import '../view_models/notification_inbox_view_model.dart';

/// Stored alerts for the signed-in owner or employee.
///
/// Stays on [buildingId]: the venue the owner has open, or the building the
/// employee works in. The chips can limit that to this month or unread rows.
class NotificationsView extends ConsumerStatefulWidget {
  const NotificationsView({super.key, required this.buildingId});

  final String buildingId;

  @override
  ConsumerState<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends ConsumerState<NotificationsView> {
  Object? _error;
  var _focusing = false;

  /// As the server spells it. An address typed in capitals must still match.
  UuidValue get _buildingId => UuidValue.fromString(widget.buildingId);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus());
  }

  @override
  void didUpdateWidget(covariant NotificationsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.buildingId != widget.buildingId) {
      _focus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final inbox = ref.watch(notificationInboxProvider);
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppBreakpoints.pageMax),
          child: inbox.when(
            loading: () => const AppScreenLoader(),
            error: (error, _) => AppLoadErrorView(
              error: error,
              retrying: inbox.isLoading,
              onRetry: () => ref.invalidate(notificationInboxProvider),
            ),
            data: (page) {
              if (page.appliedBuildingId != _buildingId.uuid) {
                final error = _error;
                return error == null
                    ? const AppScreenLoader()
                    : AppLoadErrorView(
                        error: error,
                        retrying: _focusing,
                        onRetry: _focus,
                      );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Filters(
                    page: page,
                    onMonth: (value) => _run(
                      () => ref
                          .read(notificationInboxProvider.notifier)
                          .setCurrentMonth(value),
                    ),
                    onUnread: (value) => _run(
                      () => ref
                          .read(notificationInboxProvider.notifier)
                          .setUnreadOnly(value),
                    ),
                    onMarkAll: page.markingAll || page.unread == 0
                        ? null
                        : _markAll,
                  ),
                  Expanded(
                    child: page.items.isEmpty
                        ? AppEmptyView(
                            icon: Icons.notifications_none_outlined,
                            message: page.currentMonth || page.unreadOnly
                                ? l10n.notificationsFilterEmpty
                                : l10n.notificationsReady,
                          )
                        : NotificationListener<ScrollNotification>(
                            onNotification: (notification) {
                              if (!page.moreFailed &&
                                  nearListEnd(notification)) {
                                ref
                                    .read(notificationInboxProvider.notifier)
                                    .loadMore();
                              }
                              return false;
                            },
                            child: ListView.separated(
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              itemCount:
                                  page.items.length +
                                  (page.loadingMore || page.moreFailed ? 1 : 0),
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: AppSpacing.sm),
                              itemBuilder: (context, index) {
                                if (index >= page.items.length) {
                                  return page.loadingMore
                                      ? const AppScreenLoader(compact: true)
                                      : Center(
                                          child: TextButton(
                                            onPressed: () => ref
                                                .read(
                                                  notificationInboxProvider
                                                      .notifier,
                                                )
                                                .loadMore(),
                                            child: Text(l10n.retry),
                                          ),
                                        );
                                }
                                final row = page.items[index];
                                final when = DateFormat.yMMMd(
                                  Localizations.localeOf(context).toString(),
                                ).add_Hm().format(row.createdAt.toLocal());
                                return _NotificationRow(
                                  row: row,
                                  body: _body(l10n, row),
                                  when: when,
                                  onTap: () => _open(row),
                                );
                              },
                            ),
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _focus() async {
    if (!mounted) {
      return;
    }
    setState(() => _focusing = true);
    Object? failure;
    try {
      await ref
          .read(notificationInboxProvider.notifier)
          .focusBuilding(_buildingId);
    } catch (error) {
      failure = error;
    }
    if (mounted) {
      setState(() {
        _focusing = false;
        _error = failure;
      });
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } catch (error) {
      if (mounted) {
        showFailureSnackBar(context, error);
      }
    }
  }

  Future<void> _markAll() =>
      _run(() => ref.read(notificationInboxProvider.notifier).markAllRead());

  String _body(AppLocalizations l10n, AppNotificationView row) {
    return notificationBody(l10n, row);
  }

  void _open(AppNotificationView row) {
    if (!row.read) {
      // Opening the order matters more than the read mark. If this fails the
      // row simply stays unread.
      unawaited(
        ref
            .read(notificationInboxProvider.notifier)
            .markRead(row.id)
            .catchError((_) {}),
      );
    }
    switch (row.kind) {
      case AppNotificationKind.reservation:
        ReservationsRoute(buildingId: row.buildingId.uuid).go(context);
      case AppNotificationKind.order:
      case AppNotificationKind.orderItem:
        OrderDetailRoute(
          buildingId: row.buildingId.uuid,
          orderId: row.subjectId.uuid,
        ).go(context);
    }
  }
}

/// Unread rows are filled, bold and carry a dot; read rows are quiet.
class _NotificationRow extends StatelessWidget {
  const _NotificationRow({
    required this.row,
    required this.body,
    required this.when,
    required this.onTap,
  });

  final AppNotificationView row;
  final String body;
  final String when;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final unread = !row.read;
    final ink = unread ? scheme.onPrimaryContainer : scheme.onSurfaceVariant;
    return Material(
      color: unread ? scheme.primaryContainer : scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.md),
        side: BorderSide(
          color: unread ? scheme.primary : scheme.outlineVariant,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(
          row.kind == AppNotificationKind.reservation
              ? Icons.event_available_outlined
              : Icons.receipt_long_outlined,
          color: ink,
        ),
        title: Text(
          body,
          style: text.titleSmall?.copyWith(
            color: ink,
            fontWeight: unread ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
        subtitle: Text(
          '${row.venueName} · $when',
          style: text.bodySmall?.copyWith(color: ink),
        ),
        trailing: unread
            ? Icon(
                Icons.circle,
                size: 12,
                color: scheme.primary,
                semanticLabel: l10n.notificationUnreadOnly,
              )
            : null,
        onTap: onTap,
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  const _Filters({
    required this.page,
    required this.onMonth,
    required this.onUnread,
    required this.onMarkAll,
  });

  final NotificationInboxState page;
  final ValueChanged<bool> onMonth;
  final ValueChanged<bool> onUnread;
  final VoidCallback? onMarkAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.notifications,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              AppFilterChip(
                label: l10n.notificationThisMonth,
                selected: page.currentMonth,
                onSelected: onMonth,
              ),
              AppFilterChip(
                label: l10n.notificationUnreadOnly,
                selected: page.unreadOnly,
                onSelected: onUnread,
              ),
              TextButton(
                onPressed: onMarkAll,
                child: Text(l10n.notificationMarkAllRead),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
