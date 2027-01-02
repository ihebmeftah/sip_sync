import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_icons.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Opens the page above a visit screen when there is nothing to pop: the
/// venue when [buildingId] is known, otherwise home.
void goToVisitParent(BuildContext context, {String? buildingId}) {
  if (buildingId != null) {
    VenueRoute(id: buildingId).go(context);
    return;
  }
  const HomeRoute().go(context);
}

/// Keeps a phone number or a Latin address in its own reading order inside
/// Arabic text. Without it, "+216…" shows as "216…+".
String isolateText(String value) => '\u2068$value\u2069';

/// The same for a value that always reads left to right, such as a number.
String isolateNumber(String value) => '\u2066$value\u2069';

/// Goes back one page, or to the parent page when this screen was opened
/// directly.
class VenueBackButton extends StatelessWidget {
  const VenueBackButton({super.key, this.buildingId, this.color});

  /// Venue this screen belongs to. Null on the venue page itself.
  final String? buildingId;

  /// Needed on a dark page: the button theme ignores the ambient icon colour.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return IconButton(
      tooltip: l10n.back,
      color: color,
      onPressed: () {
        if (context.canPop()) {
          context.pop();
          return;
        }
        goToVisitParent(context, buildingId: buildingId);
      },
      // The icon mirrors itself in Arabic.
      icon: const Icon(AppIcons.back),
    );
  }
}
