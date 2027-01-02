import '../../l10n/generated/app_localizations.dart';

/// Venue type in the reader's language. A type the owner typed stays as it is.
String venueTypeLabel(AppLocalizations l10n, String type) => switch (type) {
  'restaurant' => l10n.buildingTypeRestaurant,
  'lounge' => l10n.buildingTypeLounge,
  'bar' => l10n.buildingTypeBar,
  'cafe' => l10n.buildingTypeCafe,
  _ => type,
};
