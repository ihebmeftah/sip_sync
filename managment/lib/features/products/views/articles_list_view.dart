import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/app_notice.dart';
import '../../../core/errors/async_lists.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/pack_locked_action.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/app_status_views.dart';
import '../../../core/widgets/refresh_on_appear.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../orders/widgets/order_item_info_sheet.dart';
import '../widgets/list_header.dart';
import '../view_models/articles_view_model.dart';
import '../view_models/categories_view_model.dart';
import '../widgets/article_composition_dialog.dart';
import '../widgets/article_dialog.dart';
import '../widgets/category_dialog.dart';

/// Per-building article list with owner create/edit dialogs.
class ArticlesListView extends ConsumerStatefulWidget {
  const ArticlesListView({super.key, required this.buildingId});

  final String buildingId;

  @override
  ConsumerState<ArticlesListView> createState() => _ArticlesListViewState();
}

class _ArticlesListViewState extends ConsumerState<ArticlesListView> {
  @override
  void initState() {
    super.initState();
    final articlesAlive = ref.read(
      articlesViewModelProvider(widget.buildingId).exists,
    );
    refreshCachedListOnAppear(
      this,
      providerAlreadyAlive: articlesAlive,
      refresh: () async {
        ref.invalidate(categoryCatalogProvider(widget.buildingId));
        if (articlesAlive) {
          await ref
              .read(articlesViewModelProvider(widget.buildingId).notifier)
              .refresh();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final isOwner = ref.watch(appSessionStoreProvider).isOwner;
    final building = ref.watch(buildingSelectionProvider);
    final currency = building?.currencyCode ?? '';
    final async = ref.watch(articlesViewModelProvider(widget.buildingId));
    final inventoryLocked = building?.pack.inventory == false;
    final addLocked = packCapReached(
      max: building?.pack.maxArticles,
      current: async.value?.length ?? 0,
    );
    final categoriesAsync = ref.watch(
      categoryCatalogProvider(widget.buildingId),
    );

    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppBreakpoints.pageMax),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: [
              ListHeader(
                title: l10n.navArticles,
                hint: l10n.articlesHint,
                actions: [
                  if (isOwner)
                    PackLockedAction(
                      locked: addLocked,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, 44),
                        ),
                        onPressed: addLocked
                            ? null
                            : () => openArticleForm(
                                context,
                                buildingId: widget.buildingId,
                              ),
                        icon: const Icon(Icons.add),
                        label: AppButtonLabel(l10n.addArticle),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              if (isOwner &&
                  categoriesAsync.hasError &&
                  !categoriesAsync.hasValue)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      LoadFailureNotice(error: categoriesAsync.error),
                      AppErrorBanner(
                        message: lookupError(
                          l10n,
                          mapError(categoriesAsync.error!).l10nKey,
                        ),
                      ),
                      TextButton(
                        onPressed: categoriesAsync.isLoading
                            ? null
                            : () => ref.invalidate(
                                categoryCatalogProvider(widget.buildingId),
                              ),
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
                )
              else if (isOwner && isSettledEmpty(categoriesAsync))
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppErrorBanner(message: l10n.articlesNeedCategory),
                      OutlinedButton.icon(
                        onPressed: () => openCategoryForm(
                          context,
                          buildingId: widget.buildingId,
                        ),
                        icon: const Icon(Icons.add),
                        label: AppButtonLabel(l10n.addCategory),
                      ),
                    ],
                  ),
                ),
              // A failed refresh keeps the list; this says it failed.
              if (async.hasValue) LoadFailureNotice(error: async.error),
              async.when(
                skipError: true,
                loading: () => const AppScreenLoader(),
                error: (error, _) => AppLoadErrorView(
                  error: error,
                  retrying: async.isLoading,
                  onRetry: ref
                      .read(
                        articlesViewModelProvider(widget.buildingId).notifier,
                      )
                      .refresh,
                ),
                data: (articles) {
                  if (articles.isEmpty) {
                    return AppSurfaceCard(
                      child: Text(
                        isOwner ? l10n.articlesEmptyOwner : l10n.articlesEmpty,
                      ),
                    );
                  }
                  return AppSurfaceCard(
                    child: Column(
                      children: [
                        for (final article in articles)
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: CircleAvatar(
                                  backgroundColor: scheme.secondaryContainer,
                                  foregroundColor: scheme.onSecondaryContainer,
                                  child: const Icon(
                                    Icons.restaurant_menu_outlined,
                                  ),
                                ),
                                title: Text(article.name),
                                subtitle: Text(
                                  [
                                    article.categoryName,
                                    if (article.description
                                            ?.trim()
                                            .isNotEmpty ??
                                        false)
                                      article.description!,
                                  ].join(' · '),
                                ),
                                trailing: Text(
                                  formatOrderMoney(article.price, currency),
                                  style: text.titleSmall?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                onTap: isOwner
                                    ? () => openArticleForm(
                                        context,
                                        buildingId: widget.buildingId,
                                        existing: article,
                                      )
                                    : null,
                              ),
                              // Starts under the article name.
                              Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  start: 44,
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: PackLockedAction(
                                    locked: inventoryLocked,
                                    child: TextButton.icon(
                                      onPressed: inventoryLocked
                                          ? null
                                          : () => openArticleComposition(
                                              context,
                                              buildingId: widget.buildingId,
                                              article: article,
                                            ),
                                      icon: const Icon(Icons.blender_outlined),
                                      label: Text(
                                        article.compositionLineCount == 0
                                            ? l10n.compositionNone
                                            : l10n.compositionCount(
                                                article.compositionLineCount,
                                              ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              if (article != articles.last) const Divider(),
                            ],
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
