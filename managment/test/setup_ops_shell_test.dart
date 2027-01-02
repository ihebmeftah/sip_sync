import 'package:flutter_test/flutter_test.dart';
import 'package:managment/core/di/app_providers.dart';
import 'package:managment/core/widgets/app_status_views.dart';
import 'package:managment/core/widgets/ops_shell.dart';
import 'package:managment/core/widgets/pack_banner.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import 'setup_support.dart';

const _phone = Size(360, 740);

void main() {
  FakeServer online() => FakeServer()
    ..answers['ownerAuth/me'] = ((_) => owner)
    ..answers['dashboard/summary'] = ((_) => summary)
    ..answers['building/get'] = ((_) => venue(venueA));

  testWidgets('a venue that fails to load says so and can be retried', (
    tester,
  ) async {
    final server = online()..answers['building/get'] = ((_) => serverError());
    final app = TestApp(tester, server);
    await app.open(session: owner);
    await app.go('/b/$venueA/dashboard');
    const notice =
        'Venue details did not load. Currency and venue settings may be '
        'missing.';
    expect(find.text(notice), findsOneWidget);
    expect(find.text('41'), findsOneWidget, reason: 'the page stays usable');

    server.answers['building/get'] = (_) => venue(venueA);
    await app.tap(find.text('Retry'));
    expect(find.text(notice), findsNothing);
    expect(app.container.read(buildingSelectionProvider)?.name, 'Cafe A');
    await app.close();
  });

  testWidgets('a venue the owner cannot open leads back to the list', (
    tester,
  ) async {
    final app = TestApp(
      tester,
      online()
        ..answers['building/get'] = ((_) => throw BuildingException(
          message: '',
          code: BuildingErrorCode.notFound,
        )),
    );
    await app.open(session: owner);
    await app.go('/b/$venueA/orders');
    await app.tap(
      find.descendant(
        of: find.byType(AppEmptyView),
        matching: find.text('Buildings'),
      ),
    );
    expect(app.location, '/buildings');
    await app.close();
  });

  testWidgets('opening another venue raises no error', (tester) async {
    final server = online()
      ..answers['building/get'] = (args) {
        final id = args['id'] ?? args['buildingId'];
        return venue(id as String, name: id == venueA ? 'Cafe A' : 'Cafe B');
      };
    final app = TestApp(tester, server);
    await app.open(session: owner);
    await app.go('/b/$venueA/dashboard');
    await app.go('/b/$venueB/dashboard');
    expect(tester.takeException(), isNull);
    expect(app.container.read(buildingSelectionProvider)?.name, 'Cafe B');
    await app.close();
  });

  testWidgets('the drawer closes on the page that was picked', (tester) async {
    final app = TestApp(tester, online());
    await app.open(size: _phone, session: owner);
    await app.go('/b/$venueA/dashboard');
    await tester.tap(find.byTooltip('Open navigation menu'));
    await app.settle();
    await app.tap(find.text('Configuration'));
    expect(app.location, '/b/$venueA/configuration');
    expect(find.byType(OpsSideBar), findsNothing);
    await app.close();
  });

  testWidgets('system back climbs to the list instead of closing the app', (
    tester,
  ) async {
    final app = TestApp(tester, online());
    await app.open(size: _phone, session: owner);
    await app.go('/b/$venueA/employees/new');
    final seen = <String>[];
    for (var i = 0; i < 3; i++) {
      await tester.binding.handlePopRoute();
      await app.settle();
      seen.add(app.location);
    }
    expect(seen, [
      '/b/$venueA/employees',
      '/b/$venueA/dashboard',
      '/buildings',
    ]);
    await app.close();
  });

  testWidgets('staff get no shortcut to pages that refuse them', (
    tester,
  ) async {
    final app = TestApp(
      tester,
      online()
        ..answers['employeeAuth/me'] = ((_) => employee(consultAll: true)),
    );
    await app.open(session: employee(consultAll: true));
    await app.go('/b/$venueA/dashboard');
    expect(find.text('Orders'), findsWidgets);
    expect(find.text('Employees'), findsNothing);
    expect(find.text('Reservations'), findsNothing);
    await app.close();
  });

  testWidgets('new order and the plan stay off pages they would crowd', (
    tester,
  ) async {
    final app = TestApp(tester, online());
    await app.open(size: _phone, session: owner);
    for (final (page, newOrder, plan) in [
      ('dashboard', true, true),
      ('tables', true, false),
      ('orders', true, false),
      ('configuration', false, false),
      ('employees', false, false),
    ]) {
      await app.go('/b/$venueA/$page');
      expect(
        find.byType(FloatingActionButton),
        newOrder ? findsOneWidget : findsNothing,
        reason: page,
      );
      expect(
        find.byType(PackBanner),
        plan ? findsOneWidget : findsNothing,
        reason: page,
      );
    }
    await app.close();
  });

  testWidgets('the phone app bar names the venue', (tester) async {
    final app = TestApp(tester, online());
    await app.open(size: _phone, session: owner);
    await app.go('/b/$venueA/configuration');
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Cafe A')),
      findsOneWidget,
    );
    await app.close();
  });

  for (final language in ['en', 'fr', 'ar']) {
    testWidgets('setup pages fit a phone in $language', (tester) async {
      final app = TestApp(
        tester,
        online()
          ..answers['building/listEmployees'] = ((_) => EmployeePage(
            items: [staff()..isEnabled = false],
            total: 50,
            limit: 20,
            offset: 0,
          ))
          ..answers['employeeAccess/list'] = ((_) => EmployeeAccessPage(
            items: [access()],
            total: 1,
            limit: 100,
            offset: 0,
          )),
      );
      await app.open(size: _phone, session: owner, locale: Locale(language));
      for (final page in [
        'employees',
        'employees/new',
        'access',
        'configuration',
        'profile',
      ]) {
        await app.go('/b/$venueA/$page');
        expect(tester.takeException(), isNull, reason: page);
      }
      await app.close();
    });
  }
}
