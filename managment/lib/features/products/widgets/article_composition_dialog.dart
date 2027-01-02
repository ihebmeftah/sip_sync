import 'package:material_ui/material_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/form_presentation.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'article_composition_editor.dart';

/// Opens composition — full screen on mobile, dialog on wide layouts.
Future<void> openArticleComposition(
  BuildContext context, {
  required String buildingId,
  required MenuArticleView article,
}) {
  if (!useFormDialog(context)) {
    return ArticleCompositionRoute(
      buildingId: buildingId,
      articleId: article.id.uuid,
    ).push<void>(context);
  }
  return showArticleCompositionDialog(
    context,
    buildingId: buildingId,
    article: article,
  );
}

/// Owner/employee sheet to view optional recipe lines; owner can mutate.
Future<void> showArticleCompositionDialog(
  BuildContext context, {
  required String buildingId,
  required MenuArticleView article,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) =>
        _CompositionDialog(buildingId: buildingId, article: article),
  );
}

class _CompositionDialog extends StatelessWidget {
  const _CompositionDialog({required this.buildingId, required this.article});

  final String buildingId;
  final MenuArticleView article;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.articleCompositionTitle(article.name)),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.articleCompositionHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            ArticleCompositionEditor(
              buildingId: buildingId,
              articleId: article.id.uuid,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.close),
        ),
      ],
    );
  }
}
