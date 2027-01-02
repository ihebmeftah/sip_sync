import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/errors/app_notice.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/articles_view_model.dart';
import '../view_models/categories_view_model.dart';
import '../widgets/article_category_field.dart';
import '../widgets/form_support.dart';

/// Full-screen create/edit article (mobile); wide layouts still use the dialog.
class ArticleFormView extends ConsumerStatefulWidget {
  const ArticleFormView({super.key, required this.buildingId, this.articleId});

  final String buildingId;
  final String? articleId;

  @override
  ConsumerState<ArticleFormView> createState() => _ArticleFormViewState();
}

class _ArticleFormViewState extends ConsumerState<ArticleFormView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _description;
  late final TextEditingController _price;
  UuidValue? _categoryId;
  var _saving = false;
  var _filled = false;
  String? _errorKey;

  bool get _isEdit => (widget.articleId ?? '').isNotEmpty;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController();
    _description = TextEditingController();
    _price = TextEditingController();
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _price.dispose();
    super.dispose();
  }

  String _formatPrice(double price) {
    if (price == price.roundToDouble()) {
      return '${price.round()}';
    }
    // All decimals: the dinar has three, and rounding here would be saved.
    return '$price';
  }

  void _fillFromList(List<MenuArticleView> articles) {
    if (!_isEdit || _filled) {
      return;
    }
    for (final article in articles) {
      if (article.id.uuid == widget.articleId) {
        _name.text = article.name;
        _description.text = article.description ?? '';
        _price.text = _formatPrice(article.price);
        _categoryId = article.categoryId;
        _filled = true;
        return;
      }
    }
  }

  Future<void> _submit(MenuArticleView? existing) async {
    if (_saving || !validateAndReveal(_formKey)) {
      return;
    }
    final categoryId = _categoryId;
    if (categoryId == null) {
      setState(() => _errorKey = 'validationArticleCategory');
      return;
    }
    final price = parseAmount(_price.text);
    if (price == null) {
      setState(() => _errorKey = 'errorInvalidInput');
      return;
    }
    setState(() {
      _saving = true;
      _errorKey = null;
    });
    final description = _description.text.trim();
    try {
      final vm = ref.read(
        articlesViewModelProvider(widget.buildingId).notifier,
      );
      if (_isEdit) {
        final id = existing?.id ?? UuidValue.fromString(widget.articleId!);
        await vm.updateArticle(
          id: id,
          categoryId: categoryId,
          name: _name.text,
          description: description.isEmpty ? null : description,
          price: price,
        );
      } else {
        await vm.createArticle(
          categoryId: categoryId,
          name: _name.text,
          description: description.isEmpty ? null : description,
          price: price,
        );
      }
      if (!mounted) {
        return;
      }
      closeFormPage(
        context,
        parent: ArticlesRoute(buildingId: widget.buildingId),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _saving = false;
        _errorKey = captureError(context, error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final articlesAsync = ref.watch(
      articlesViewModelProvider(widget.buildingId),
    );
    final categoriesAsync = ref.watch(
      categoryCatalogProvider(widget.buildingId),
    );
    final articles = articlesAsync.value ?? const <MenuArticleView>[];
    final canSave = categoriesAsync.value?.isNotEmpty ?? false;
    _fillFromList(articles);

    MenuArticleView? existing;
    if (_isEdit) {
      for (final article in articles) {
        if (article.id.uuid == widget.articleId) {
          existing = article;
          break;
        }
      }
    }

    if (_isEdit && !_filled) {
      return MissingRecordView(
        loading: articlesAsync.isLoading,
        error: articlesAsync.error,
        onRetry: () => ref
            .read(articlesViewModelProvider(widget.buildingId).notifier)
            .refresh(),
        parent: ArticlesRoute(buildingId: widget.buildingId),
      );
    }

    return PopScope(
      canPop: !_saving,
      child: ColoredBox(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SizedBox.expand(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.formMax,
              ),
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                children: [
                  Text(
                    _isEdit ? l10n.editArticle : l10n.addArticle,
                    style: text.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(l10n.articleFormHint, style: text.bodyMedium),
                  const SizedBox(height: AppSpacing.lg),
                  AppSurfaceCard(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ArticleCategoryField(
                            buildingId: widget.buildingId,
                            value: _categoryId,
                            onChanged: (value) =>
                                setState(() => _categoryId = value),
                          ),
                          AppTextField(
                            controller: _name,
                            label: l10n.articleName,
                            prefixIcon: Icons.restaurant_menu_outlined,
                            validator: (value) => ProductValidators.text(
                              value,
                              max: 80,
                              message: l10n.validationArticleName,
                            ),
                          ),
                          AppTextField(
                            controller: _description,
                            label: l10n.articleDescription,
                            prefixIcon: Icons.notes_outlined,
                            helperText: l10n.optionalFieldHint,
                            validator: (value) => ProductValidators.text(
                              value,
                              max: 500,
                              required: false,
                              message: l10n.validationDescription,
                            ),
                          ),
                          AppTextField(
                            controller: _price,
                            label: l10n.articlePrice,
                            prefixIcon: Icons.payments_outlined,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: (value) =>
                                ProductValidators.price(l10n, value),
                          ),
                          if (_errorKey != null)
                            AppErrorBanner(
                              message: _errorKey == 'validationArticleCategory'
                                  ? l10n.validationArticleCategory
                                  : lookupError(l10n, _errorKey!),
                            ),
                          const SizedBox(height: AppSpacing.md),
                          AppFilledButton(
                            label: _isEdit ? l10n.saveArticle : l10n.addArticle,
                            busy: _saving,
                            onPressed: canSave ? () => _submit(existing) : null,
                          ),
                        ],
                      ),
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
}
