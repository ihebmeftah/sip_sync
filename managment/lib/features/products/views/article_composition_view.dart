import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/articles_view_model.dart';
import '../widgets/article_composition_editor.dart';
import '../widgets/form_support.dart';

/// Full-screen article composition (mobile); wide layouts still use the dialog.
///
/// Named `…FormView` so it does not collide with the client DTO
/// [ArticleCompositionView].
class ArticleCompositionFormView extends ConsumerWidget {
  const ArticleCompositionFormView({
    super.key,
    required this.buildingId,
    required this.articleId,
  });

  final String buildingId;
  final String articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final articles = ref.watch(articlesViewModelProvider(buildingId));
    MenuArticleView? article;
    for (final row in articles.value ?? const <MenuArticleView>[]) {
      if (row.id.uuid == articleId) {
        article = row;
      }
    }
    if (article == null) {
      return MissingRecordView(
        loading: articles.isLoading,
        error: articles.error,
        onRetry: ref
            .read(articlesViewModelProvider(buildingId).notifier)
            .refresh,
        parent: ArticlesRoute(buildingId: buildingId),
      );
    }

    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SizedBox.expand(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppBreakpoints.formMax),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              children: [
                Text(
                  l10n.articleCompositionTitle(article.name),
                  style: text.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(l10n.articleCompositionHint, style: text.bodyMedium),
                const SizedBox(height: AppSpacing.lg),
                ArticleCompositionEditor(
                  buildingId: buildingId,
                  articleId: articleId,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
