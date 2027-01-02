import '../../l10n/generated/app_localizations.dart';

/// Display name for a stored venue type. Owners can also type their own, which
/// is shown as written.
String buildingTypeLabel(AppLocalizations l10n, String type) {
  return switch (type) {
    'cafe' => l10n.buildingTypeCafe,
    'restaurant' => l10n.buildingTypeRestaurant,
    'lounge' => l10n.buildingTypeLounge,
    'bar' => l10n.buildingTypeBar,
    _ => type,
  };
}
