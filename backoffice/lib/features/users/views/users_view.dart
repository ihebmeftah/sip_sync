import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/errors/app_notice.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/isolated_text.dart';
import '../../../core/widgets/list_page_bar.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../../console/views/console_shell.dart';
import '../view_models/users_view_model.dart';
import 'user_form_dialog.dart';

/// Lists backoffice users and opens create or update dialogs.
class UsersView extends ConsumerStatefulWidget {
  const UsersView({super.key});

  @override
  ConsumerState<UsersView> createState() => _UsersViewState();
}

class _UsersViewState extends ConsumerState<UsersView> {
  String? _bannerKey;

  /// Rows with a request in flight. Their buttons are off until it ends.
  final _busy = <UuidValue>{};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final users = ref.watch(usersViewModelProvider);
    final selfId = ref.watch(authViewModelProvider).session?.id;
    final theme = ShadTheme.of(context);

    return ConsolePage(
      title: l10n.usersTitle,
      subtitle: l10n.usersSubtitle,
      action: ShadButton(
        leading: const Icon(LucideIcons.plus, size: 16),
        onPressed: () => showShadDialog<void>(
          context: context,
          // A stray click outside must not throw away a half-filled form.
          barrierDismissible: false,
          builder: (_) => const UserFormDialog(),
        ),
        child: Text(l10n.createUser),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_bannerKey != null)
            AppErrorBanner(message: lookupError(l10n, _bannerKey!)),
          if (users.hasValue && users.hasError && !users.isLoading)
            AppRefreshErrorBanner(
              error: users.error!,
              onRetry: () =>
                  ref.read(usersViewModelProvider.notifier).refresh(),
            ),
          users.when(
            // A failed refresh keeps the rows, under the banner above.
            skipError: true,
            loading: () => const AppScreenLoader(),
            error: (error, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppErrorBanner(
                  message: lookupError(l10n, mapError(error).l10nKey),
                ),
                ShadButton.outline(
                  onPressed: () =>
                      ref.read(usersViewModelProvider.notifier).refresh(),
                  child: Text(l10n.retry),
                ),
              ],
            ),
            data: (page) {
              final rows = page.items;
              if (rows.isEmpty) {
                return Text(l10n.empty, style: theme.textTheme.muted);
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.card,
                      borderRadius: theme.radius,
                      border: Border.all(color: theme.colorScheme.border),
                    ),
                    child: Column(
                      children: [
                        for (var i = 0; i < rows.length; i++) ...[
                          if (i > 0)
                            const ShadSeparator.horizontal(
                              margin: EdgeInsets.zero,
                            ),
                          _UserRow(
                            user: rows[i],
                            locked:
                                rows[i].isSystemDefault || rows[i].id == selfId,
                            onEdit: () => showShadDialog<void>(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => UserFormDialog(user: rows[i]),
                            ),
                            busy: _busy.contains(rows[i].id),
                            onToggle: (enabled) =>
                                _setEnabled(rows[i], enabled),
                            // Deleting yourself would lock you out at once.
                            onDelete:
                                rows[i].isSystemDefault || rows[i].id == selfId
                                ? null
                                : () => _confirmDelete(rows[i]),
                          ),
                        ],
                      ],
                    ),
                  ),
                  ListPageBar(
                    total: page.total,
                    limit: page.limit,
                    offset: page.offset,
                    onPrevious: () => _turnPage(
                      ref.read(usersViewModelProvider.notifier).previousPage(),
                    ),
                    onNext: () => _turnPage(
                      ref.read(usersViewModelProvider.notifier).nextPage(),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _setEnabled(SuperAdminView user, bool enabled) async {
    final error = await _runOn(
      user.id,
      () => ref
          .read(usersViewModelProvider.notifier)
          .setEnabled(user.id, enabled),
    );
    if (!mounted) return;
    setState(() => _bannerKey = error);
    if (error == null) {
      showSavedSnackBar(context);
    } else {
      showErrorKey(context, error);
    }
  }

  Future<String?> _runOn(UuidValue id, Future<String?> Function() run) async {
    setState(() => _busy.add(id));
    try {
      return await run();
    } finally {
      _busy.remove(id);
      if (mounted) {
        setState(() {});
      }
    }
  }

  Future<void> _turnPage(Future<String?> load) async {
    final error = await load;
    if (error != null && mounted) {
      showErrorKey(context, error);
    }
  }

  Future<void> _confirmDelete(SuperAdminView user) async {
    final l10n = AppLocalizations.of(context)!;
    final name = '${user.firstName} ${user.lastName}'.trim();
    final confirmed = await showShadDialog<bool>(
      context: context,
      builder: (context) => ShadDialog.alert(
        title: Text(l10n.deleteUser),
        description: Text(l10n.deleteUserConfirm(name)),
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          ShadButton.destructive(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.deleteUser),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final error = await _runOn(
      user.id,
      () => ref.read(usersViewModelProvider.notifier).delete(user.id),
    );
    if (!mounted) return;
    setState(() => _bannerKey = error);
    if (error == null) {
      showRemovedSnackBar(context);
    } else {
      showErrorKey(context, error);
    }
  }
}

class _UserRow extends StatelessWidget {
  const _UserRow({
    required this.user,
    required this.locked,
    required this.busy,
    required this.onEdit,
    required this.onToggle,
    required this.onDelete,
  });

  final SuperAdminView user;
  final bool locked;
  final bool busy;
  final VoidCallback onEdit;
  final ValueChanged<bool> onToggle;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = ShadTheme.of(context);
    final initial = user.firstName.isEmpty
        ? '?'
        : user.firstName.characters.first;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.lg,
      ),
      child: Row(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.secondary,
              shape: BoxShape.circle,
            ),
            child: SizedBox(
              width: 36,
              height: 36,
              child: Center(child: Text(initial, style: theme.textTheme.small)),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${user.firstName} ${user.lastName}',
                  style: theme.textTheme.small,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  user.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.muted,
                ),
                Text(
                  isolateNumber(user.phoneNumber),
                  style: theme.textTheme.muted,
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    if (user.isSystemDefault)
                      ShadBadge.outline(child: Text(l10n.defaultAdminFlag)),
                    user.isEnabled
                        ? ShadBadge.secondary(child: Text(l10n.enabled))
                        : ShadBadge.outline(child: Text(l10n.disabled)),
                  ],
                ),
              ],
            ),
          ),
          ShadSwitch(
            value: user.isEnabled,
            enabled: !locked && !busy,
            onChanged: locked || busy ? null : onToggle,
          ),
          ShadIconButton.ghost(
            icon: const Icon(LucideIcons.pencil, size: 16),
            onPressed: busy ? null : onEdit,
          ),
          if (onDelete != null)
            ShadIconButton.ghost(
              foregroundColor: theme.colorScheme.destructive,
              icon: Icon(
                LucideIcons.trash2,
                size: 16,
                color: theme.colorScheme.destructive,
              ),
              onPressed: busy ? null : onDelete,
            ),
        ],
      ),
    );
  }
}
