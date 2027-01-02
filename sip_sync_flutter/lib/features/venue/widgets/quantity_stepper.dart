import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Minus, count, plus. Plus stays in the same place when the first unit is
/// added, so it can be tapped again without looking.
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  final int quantity;
  final VoidCallback? onAdd;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (quantity > 0) ...[
          IconButton(
            tooltip: l10n.removeArticle,
            onPressed: onRemove,
            icon: const Icon(AppIcons.remove),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: AppSpacing.xl),
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
        IconButton.filledTonal(
          tooltip: l10n.addArticle,
          onPressed: onAdd,
          style: IconButton.styleFrom(
            backgroundColor: scheme.primaryContainer,
            foregroundColor: scheme.onPrimaryContainer,
          ),
          icon: const Icon(AppIcons.add),
        ),
      ],
    );
  }
}
