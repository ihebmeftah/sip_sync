import 'package:flutter_test/flutter_test.dart';
import 'package:managment/core/widgets/app_phone_field.dart';
import 'package:managment/core/widgets/app_status_views.dart';
import 'package:managment/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import 'setup_support.dart';

void main() {
  FakeServer online() => FakeServer()
    ..answers['ownerAuth/me'] = ((_) => owner)
    ..answers['building/get'] = ((_) => venue(venueA));

  testWidgets('a venue that did not load is never shown as a blank form', (
    tester,
  ) async {
    final server = online()..answers['building/get'] = ((_) => serverError());
    final app = TestApp(tester, server);
    await app.open(session: owner);
    await app.go('/buildings/$venueA/edit');
    expect(find.byType(AppLoadErrorView), findsOneWidget);
    expect(find.text('Save building'), findsNothing);

    server.answers['building/get'] = (_) => venue(venueA);
    await app.tap(find.text('Retry'));
    expect(find.text('Cafe A'), findsOneWidget);
    await app.close();
  });

  testWidgets('saving a venue again after a failure updates it, and keeps '
      'what was typed', (tester) async {
    final server = online()
      ..answers['building/update'] = ((_) => serverError());
    final app = TestApp(tester, server);
    await app.open(session: owner);
    await app.go('/buildings/$venueA/edit');
    await tester.enterText(find.widgetWithText(TextFormField, 'Cafe A'), 'New');
    // The focused field scrolls itself back into view first.
    await app.settle();
    await app.tap(find.text('Save building'));
    expect(find.text('New'), findsOneWidget);
    // The notice floats over the button for a moment.
    await tester.pump(const Duration(seconds: 5));
    await app.settle();
    await app.tap(find.text('Save building'));
    expect(server.count('building/update'), 2);
    expect(server.count('building/create'), 0);
    await app.close();
  });

  testWidgets('an employee that did not load is never shown as a blank form', (
    tester,
  ) async {
    final server = online()..answers['employee/get'] = ((_) => serverError());
    final app = TestApp(tester, server);
    await app.open(session: owner);
    await app.go('/b/$venueA/employees/$staffId/edit');
    expect(find.text('Save employee'), findsNothing);
    server.answers['employee/get'] = (_) => staff();
    await app.tap(find.text('Retry'));
    expect(find.text('Sam'), findsOneWidget);
    await app.close();
  });

  testWidgets('deleting an access profile goes back to the list', (
    tester,
  ) async {
    var deleted = false;
    final server = online()
      ..answers['employeeAccess/list'] = ((_) => EmployeeAccessPage(
        items: [if (!deleted) access()],
        total: deleted ? 0 : 1,
        limit: 100,
        offset: 0,
      ))
      ..answers['employeeAccess/delete'] = (_) {
        deleted = true;
        return null;
      };
    final app = TestApp(tester, server);
    await app.open(session: owner);
    await app.go('/b/$venueA/access/$accessId/edit');
    await app.tap(find.text('Delete access'));
    await app.tap(find.text('Delete access').last);
    expect(deleted, isTrue);
    expect(app.location, '/b/$venueA/access');
    await app.close();
  });

  testWidgets('a country that shares its dial code stays selected', (
    tester,
  ) async {
    var value = '+15145550100';
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => AppPhoneField(
              label: 'Phone',
              value: value,
              onChanged: (next) => setState(() => value = next),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final country = tester.widget<DropdownButtonFormField<String>>(
      find.byType(DropdownButtonFormField<String>),
    );
    country.onChanged!('CA');
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '5145550199');
    await tester.pumpAndSettle();
    expect(value, '+15145550199');
    expect(find.textContaining('Canada'), findsOneWidget);
  });
}
