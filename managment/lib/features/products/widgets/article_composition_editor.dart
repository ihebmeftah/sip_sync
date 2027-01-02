import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/app_notice.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/app_status_views.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/article_composition_view_model.dart';
import '../view_models/ingredients_view_model.dart';
import 'form_support.dart';
import 'ingredient_dialog.dart';
import 'unit_labels.dart';

/// Recipe lines of one article, and the form that adds one.
///
/// The dialog and the full page both show this, so they behave the same. It
/// does not scroll by itself: the host does.
class ArticleCompositionEditor extends ConsumerStatefulWidget {
  const ArticleCompositionEditor({
    super.key,
    required this.buildingId,
    required this.articleId,
  });

  final String buildingId;
  final String articleId;

  @override
  ConsumerState<ArticleCompositionEditor> createState() =>
      _ArticleCompositionEditorState();
}

class _ArticleCompositionEditorState
    extends ConsumerState<ArticleCompositionEditor> {
  final _formKey = GlobalKey<FormState>();
  final _qty = TextEditingController(text: '1');
  UuidValue? _ingredientId;
  var _adding = false;
  String? _errorKey;

  /// Line being changed or removed. One at a time.
  UuidValue? _busyLine;

  @override
  void dispose() {
    _qty.dispose();
    super.dispose();
  }

  ArticleCompositionViewModel get _notifier => ref.read(
    articleCompositionViewModelProvider(
      buildingId: widget.buildingId,
      articleId: widget.articleId,
    ).notifier,
  );

  Future<void> _add(UuidValue ingredientId) async {
    if (_adding || !validateAndReveal(_formKey)) {
      return;
    }
    setState(() {
      _adding = true;
      _errorKey = null;
    });
    try {
      await _notifier.addLine(
        ingredientId: ingredientId,
        quantity: parseAmount(_qty.text)!,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _ingredientId = null;
        _qty.text = '1';
      });
      showSavedSnackBar(context);
    } catch (error) {
      if (mounted) {
        setState(() => _errorKey = captureError(context, error));
      }
    } finally {
      if (mounted) {
        setState(() => _adding = false);
      }
    }
  }

  Future<void> _editQuantity(ArticleCompositionView line) async {
    final quantity = await showDialog<double>(
      context: context,
      builder: (context) => _QuantityDialog(initial: _formatQty(line.quantity)),
    );
    if (quantity == null || !mounted) {
      return;
    }
    await _changeLine(line, () async {
      await _notifier.updateQuantity(id: line.id, quantity: quantity);
      if (mounted) {
        showSavedSnackBar(context);
      }
    });
  }

  Future<void> _delete(ArticleCompositionView line) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.removeCompositionLine),
        content: Text(l10n.removeCompositionLineConfirm(line.ingredientName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) {
      return;
    }
    await _changeLine(line, () async {
      await _notifier.removeLine(line.id);
      if (mounted) {
        showRemovedSnackBar(context);
      }
    });
  }

  Future<void> _changeLine(
    ArticleCompositionView line,
    Future<void> Function() action,
  ) async {
    if (_busyLine != null) {
      return;
    }
    setState(() {
      _busyLine = line.id;
      _errorKey = null;
    });
    try {
      await action();
    } catch (error) {
      if (mounted) {
        setState(() => _errorKey = captureError(context, error));
      }
    } finally {
      if (mounted) {
        setState(() => _busyLine = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isOwner = ref.watch(appSessionStoreProvider).isOwner;
    final async = ref.watch(
      articleCompositionViewModelProvider(
        buildingId: widget.buildingId,
        articleId: widget.articleId,
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (async.hasValue) LoadFailureNotice(error: async.error),
        async.when(
          skipError: true,
          loading: () => const AppScreenLoader(),
          error: (error, _) => AppLoadErrorView(
            error: error,
            retrying: async.isLoading,
            onRetry: _notifier.refresh,
          ),
          data: (lines) => AppSurfaceCard(
            child: lines.isEmpty
                ? Text(l10n.compositionEmpty)
                : Column(
                    children: [
                      for (final line in lines)
                        _lineTile(l10n, line, isOwner: isOwner),
                    ],
                  ),
          ),
        ),
        // The list of free ingredients depends on the lines above.
        if (isOwner && async.hasValue) ...[
          const SizedBox(height: AppSpacing.lg),
          AppSurfaceCard(child: _addForm(l10n, async.requireValue)),
        ],
        if (_errorKey != null) ...[
          const SizedBox(height: AppSpacing.md),
          AppErrorBanner(message: lookupError(l10n, _errorKey!)),
        ],
      ],
    );
  }

  Widget _lineTile(
    AppLocalizations l10n,
    ArticleCompositionView line, {
    required bool isOwner,
  }) {
    final locked = _busyLine != null;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(line.ingredientName),
      subtitle: Text(
        '${_formatQty(line.quantity)} ${unitTypeAbbrev(l10n, line.unit)}',
      ),
      trailing: !isOwner
          ? null
          : _busyLine == line.id
          ? const SizedBox(width: 24, height: 24, child: AppBusyIndicator())
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: l10n.editCompositionQuantity,
                  onPressed: locked ? null : () => _editQuantity(line),
                  icon: const Icon(Icons.edit_outlined),
                ),
                IconButton(
                  tooltip: l10n.removeCompositionLine,
                  onPressed: locked ? null : () => _delete(line),
                  icon: Icon(
                    Icons.delete_outline,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ],
            ),
    );
  }

  Widget _addForm(AppLocalizations l10n, List<ArticleCompositionView> lines) {
    final async = ref.watch(ingredientCatalogProvider(widget.buildingId));
    final ingredients = async.value;
    if (ingredients == null) {
      if (!async.hasError) {
        return const AppScreenLoader(compact: true);
      }
      return AppLoadErrorView(
        error: async.error!,
        retrying: async.isLoading,
        onRetry: () =>
            ref.invalidate(ingredientCatalogProvider(widget.buildingId)),
      );
    }
    final used = {for (final line in lines) line.ingredientId};
    final available = [
      for (final ingredient in ingredients)
        if (!used.contains(ingredient.id)) ingredient,
    ];
    if (available.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            ingredients.isEmpty
                ? l10n.compositionNeedIngredients
                : l10n.compositionAllIngredientsUsed,
          ),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton.icon(
            onPressed: () =>
                openIngredientForm(context, buildingId: widget.buildingId),
            icon: const Icon(Icons.add),
            label: AppButtonLabel(l10n.addIngredient),
          ),
        ],
      );
    }
    final selected = available.any((row) => row.id == _ingredientId)
        ? _ingredientId!
        : available.first.id;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppDropdownField<UuidValue>(
            label: l10n.compositionIngredient,
            value: selected,
            items: [
              for (final ingredient in available)
                DropdownMenuItem(
                  value: ingredient.id,
                  child: Text(
                    '${ingredient.name} (${unitTypeAbbrev(l10n, ingredient.unit)})',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) => setState(() => _ingredientId = value),
          ),
          AppTextField(
            controller: _qty,
            label: l10n.compositionQuantity,
            prefixIcon: Icons.scale_outlined,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (value) => ProductValidators.recipeQuantity(l10n, value),
            onSubmitted: () => _add(selected),
          ),
          AppFilledButton(
            label: l10n.addCompositionLine,
            busy: _adding,
            onPressed: () => _add(selected),
          ),
        ],
      ),
    );
  }
}

/// Every decimal stays: rounding would show 0.005 as 0.01, and editing the line
/// would then save that.
String _formatQty(double value) =>
    value == value.roundToDouble() ? '${value.round()}' : '$value';

/// Asks for a new quantity and returns it only when it is usable.
class _QuantityDialog extends StatefulWidget {
  const _QuantityDialog({required this.initial});

  final String initial;

  @override
  State<_QuantityDialog> createState() => _QuantityDialogState();
}

class _QuantityDialogState extends State<_QuantityDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _qty = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _qty.dispose();
    super.dispose();
  }

  void _save() {
    if (validateAndReveal(_formKey)) {
      Navigator.of(context).pop(parseAmount(_qty.text));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.editCompositionQuantity),
      content: Form(
        key: _formKey,
        child: AppTextField(
          controller: _qty,
          label: l10n.compositionQuantity,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: (value) => ProductValidators.recipeQuantity(l10n, value),
          onSubmitted: _save,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }
}
