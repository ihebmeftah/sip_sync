import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/app_status_views.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/categories_view_model.dart';
import 'category_dialog.dart';

/// Category choice for both versions of the article form.
///
/// An article cannot be saved without one, so a failed load offers a retry and
/// an empty menu offers to add the first category.
class ArticleCategoryField extends ConsumerWidget {
  const ArticleCategoryField({
    super.key,
    required this.buildingId,
    required this.value,
    required this.onChanged,
  });

  final String buildingId;
  final UuidValue? value;
  final ValueChanged<UuidValue?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(categoryCatalogProvider(buildingId));
    final categories = async.value;
    if (categories == null) {
      if (!async.hasError) {
        return const AppScreenLoader(compact: true);
      }
      return AppLoadErrorView(
        error: async.error!,
        retrying: async.isLoading,
        onRetry: () => ref.invalidate(categoryCatalogProvider(buildingId)),
      );
    }
    if (categories.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppErrorBanner(message: l10n.articlesNeedCategory),
          OutlinedButton.icon(
            onPressed: () => openCategoryForm(context, buildingId: buildingId),
            icon: const Icon(Icons.add),
            label: AppButtonLabel(l10n.addCategory),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      );
    }
    final known = categories.any((category) => category.id == value);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: DropdownButtonFormField<UuidValue>(
        isExpanded: true,
        initialValue: known ? value : null,
        decoration: InputDecoration(
          labelText: l10n.articleCategory,
          prefixIcon: const Icon(Icons.category_outlined),
        ),
        items: [
          for (final category in categories)
            DropdownMenuItem(
              value: category.id,
              child: Text(category.name, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: onChanged,
        validator: (value) =>
            value == null ? l10n.validationArticleCategory : null,
      ),
    );
  }
}
