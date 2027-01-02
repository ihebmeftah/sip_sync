import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/errors/app_notice.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/app_status_views.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Leaves a form page after a save and confirms it.
///
/// A form opened from a link has nothing under it to pop, so it goes to
/// [parent] instead.
void closeFormPage(BuildContext context, {required GoRouteData parent}) {
  final message = AppLocalizations.of(context)!.noticeSaved;
  if (context.canPop()) {
    popWithSnackBar(context, message);
    return;
  }
  showAppSnackBar(context, message, kind: AppNoticeKind.success);
  parent.go(context);
}

/// Body of an edit page whose record is not here yet, or not at all.
class MissingRecordView extends StatelessWidget {
  const MissingRecordView({
    super.key,
    required this.loading,
    required this.error,
    required this.onRetry,
    required this.parent,
  });

  final bool loading;
  final Object? error;
  final VoidCallback onRetry;

  /// The list this record belongs to.
  final GoRouteData parent;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final failure = error;
    final Widget child;
    if (failure != null) {
      child = AppLoadErrorView(
        error: failure,
        retrying: loading,
        onRetry: onRetry,
      );
    } else if (loading) {
      child = const AppScreenLoader();
    } else {
      child = AppEmptyView(
        message: l10n.errorNotFound,
        icon: Icons.search_off_outlined,
        actionLabel: l10n.backToList,
        onAction: () => parent.go(context),
      );
    }
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: child,
        ),
      ),
    );
  }
}

/// Typed amount with a comma or a point. Null when it is not a usable number,
/// including "NaN" and "Infinity", which Dart would otherwise accept.
double? parseAmount(String? raw) {
  final value = double.tryParse((raw ?? '').trim().replaceAll(',', '.'));
  return value == null || !value.isFinite ? null : value;
}

/// Checks shared by the dialog and the full-page version of each form.
abstract final class ProductValidators {
  static String? text(
    String? value, {
    required int max,
    required String message,
    bool required = true,
  }) {
    final length = value?.trim().length ?? 0;
    return length > max || (required && length == 0) ? message : null;
  }

  static String? price(AppLocalizations l10n, String? value) {
    final price = parseAmount(value);
    return price == null || price <= 0 || price > 1000000
        ? l10n.validationArticlePrice
        : null;
  }

  static String? stock(AppLocalizations l10n, String? value) {
    final amount = parseAmount(value);
    if (amount == null || amount < 0) {
      return l10n.validationIngredientStock;
    }
    return amount > 100000000 ? l10n.validationNumberTooLarge : null;
  }

  static String? restock(AppLocalizations l10n, String? value) {
    final amount = parseAmount(value);
    if (amount == null || amount <= 0) {
      return l10n.validationIngredientRestock;
    }
    return amount > 100000000 ? l10n.validationNumberTooLarge : null;
  }

  static String? recipeQuantity(AppLocalizations l10n, String? value) {
    final amount = parseAmount(value);
    if (amount == null || amount <= 0) {
      return l10n.validationIngredientRestock;
    }
    return amount > 1000000 ? l10n.validationNumberTooLarge : null;
  }
}
