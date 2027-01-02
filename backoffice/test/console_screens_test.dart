import 'dart:convert';

import 'package:backoffice/app.dart';
import 'package:backoffice/core/di/app_providers.dart';
import 'package:backoffice/core/di/app_session_store.dart';
import 'package:backoffice/core/di/locale_controller.dart';
import 'package:backoffice/core/errors/error_mapper.dart';
import 'package:backoffice/core/errors/retry_policy.dart';
import 'package:backoffice/core/routing/app_router.dart';
import 'package:backoffice/core/widgets/app_controls.dart';
import 'package:backoffice/features/packs/pack_money.dart';
import 'package:backoffice/features/packs/views/pack_form_dialog.dart';
import 'package:backoffice/features/stats/views/stats_view.dart';
import 'package:backoffice/features/users/views/user_form_dialog.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

/// A failed request in the console must be explained, be repeatable, and keep
/// what the admin typed or was reading.
void main() {
  late AppSessionStore store;
  late ProviderContainer container;
  late _FakeServer server;

  setUp(() => server = _FakeServer());

  Future<void> open(
    WidgetTester tester,
    String path, {
    Size size = const Size(1400, 1000),
    bool signedIn = true,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      if (signedIn) 'sip_backoffice_token': 'token',
    });
    store = AppSessionStore();
    await store.load();
    final client = Client(
      'http://localhost:8080/',
      httpClientOverride: MockClient(server.handle),
      onFailedCall: (_, error, _) {
        if (isSessionRejected(error)) store.expire();
      },
    )..authKeyProvider = store;
    container = ProviderContainer(
      retry: appRetry,
      overrides: [
        sessionStoreProvider.overrideWithValue(store),
        clientProvider.overrideWithValue(client),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const SipSyncApp(),
      ),
    );
    await _settle(tester);
    if (signedIn) {
      container.read(appRouterProvider).go(path);
      await _settle(tester);
    }
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump(const Duration(minutes: 2));
  }

  Finder field(String label) => find.descendant(
    of: find.byWidgetPredicate((w) => w is AppTextField && w.label == label),
    matching: find.byType(EditableText),
  );

  String? fieldError(WidgetTester tester, String label) => tester
      .widget<AppTextField>(
        find.byWidgetPredicate((w) => w is AppTextField && w.label == label),
      )
      .error;

  Future<void> fillUser(WidgetTester tester) async {
    await tester.tap(find.text('Create user'));
    await _settle(tester);
    await tester.enterText(field('First name'), 'Lina');
    await tester.enterText(field('Last name'), 'Ben Ali');
    await tester.enterText(field('Email'), 'lina@example.com');
    await tester.enterText(field('Phone number'), '+21620000000');
    await tester.enterText(field('Password'), 'long-enough');
  }

  testWidgets('a taken email shows on the field and keeps the form', (
    tester,
  ) async {
    await open(tester, '/users');
    server.fail['superAdminAuth.add'] = AccountException(
      message: '',
      code: AccountErrorCode.emailTaken,
    );
    await fillUser(tester);
    await tester.tap(find.text('Save'));
    await _settle(tester);
    expect(fieldError(tester, 'Email'), isNotNull);
    expect(find.text('lina@example.com'), findsOneWidget);

    server.fail.clear();
    await tester.tap(find.text('Save'));
    await _settle(tester);
    expect(find.byType(UserFormDialog), findsNothing);
    expect(find.text('Saved.'), findsOneWidget);
    await close(tester);
  });

  testWidgets('a saved user is not reported as failed when only the list '
      'reload fails', (tester) async {
    await open(tester, '/users');
    await fillUser(tester);
    server.offline.add('superAdminAuth.list');
    await tester.tap(find.text('Save'));
    await _settle(tester);
    expect(find.byType(UserFormDialog), findsNothing);
    expect(server.calls['superAdminAuth.add'], 1);
    // The rows stay, under a banner with a retry.
    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('User 0 Last'), findsOneWidget);

    server.offline.clear();
    await tester.tap(find.text('Retry'));
    await _settle(tester);
    expect(find.text('Retry'), findsNothing);
    await close(tester);
  });

  testWidgets('a second save while the first runs is ignored', (tester) async {
    await open(tester, '/users');
    await fillUser(tester);
    server.delay = const Duration(seconds: 1);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.tap(find.text('Cancel'), warnIfMissed: false);
    await _settle(tester);
    expect(server.calls['superAdminAuth.add'], 1);
    await close(tester);
  });

  testWidgets('a next page that fails keeps the current rows and page', (
    tester,
  ) async {
    await open(tester, '/customers', size: const Size(1400, 6000));
    expect(find.text('1 / 2'), findsOneWidget);
    server.offline.add('platformDirectory.listOwners');
    await tester.tap(find.text('Next'));
    await _settle(tester);
    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.textContaining("Can't reach the server"), findsOneWidget);

    server.offline.clear();
    await tester.tap(find.text('Next'));
    await _settle(tester);
    expect(find.text('2 / 2'), findsOneWidget);
    await close(tester);
  });

  testWidgets('deleting the last row of a page goes to the page before', (
    tester,
  ) async {
    await open(tester, '/users', size: const Size(1400, 6000));
    server.offline.add('superAdminAuth.list');
    await tester.tap(find.text('Next'));
    await _settle(tester);
    expect(find.text('1 / 2'), findsOneWidget);

    server.offline.clear();
    await tester.tap(find.text('Next'));
    await _settle(tester);
    expect(find.text('User 20 Last'), findsOneWidget);
    server.users = 20;
    await tester.tap(find.byIcon(LucideIcons.trash2));
    await _settle(tester);
    await tester.tap(find.text('Delete user').last);
    await _settle(tester);
    expect(find.text('User 0 Last'), findsOneWidget);
    await close(tester);
  });

  testWidgets('a failed load of users can be retried', (tester) async {
    server.offline.add('superAdminAuth.list');
    await open(tester, '/users');
    server.offline.clear();
    server.delay = const Duration(seconds: 1);
    await tester.tap(find.text('Retry'));
    await tester.pump(const Duration(milliseconds: 100));
    // The old error must not sit there as if nothing happened.
    expect(find.text('Retry'), findsNothing);
    await _settle(tester);
    expect(find.text('User 0 Last'), findsOneWidget);
    await close(tester);
  });

  testWidgets('the pack filter can be loaded again', (tester) async {
    server.offline.add('pack.list');
    await open(tester, '/buildings');
    expect(find.text('Retry'), findsOneWidget);
    server.offline.clear();
    await tester.tap(find.text('Retry'));
    await _settle(tester);
    expect(find.byType(ShadSelect<String>), findsOneWidget);
    await close(tester);
  });

  testWidgets('a failed assignment keeps the dialog and the chosen pack', (
    tester,
  ) async {
    await open(tester, '/buildings/${_id(1).uuid}');
    await tester.tap(find.text('Pack').last);
    await _settle(tester);
    server.offline.add('pack.list');
    await tester.tap(find.text('Assign pack'));
    await _settle(tester);
    server.offline.clear();
    await tester.tap(find.text('Retry'));
    await _settle(tester);
    await tester.tap(find.textContaining('Pack 1'));
    await _settle(tester);

    server.offline.add('building.assignPack');
    await tester.tap(find.text('Assign'));
    await _settle(tester);
    expect(find.text('Change date'), findsOneWidget);
    expect(find.textContaining("Can't reach the server"), findsOneWidget);

    server.offline.clear();
    await tester.tap(find.text('Assign'));
    await _settle(tester);
    expect(find.text('Change date'), findsNothing);
    expect(find.text('Saved.'), findsOneWidget);
    await close(tester);
  });

  testWidgets('a rejected pack brings the wrong field on screen', (
    tester,
  ) async {
    await open(tester, '/packs', size: const Size(1400, 700));
    await tester.tap(find.text('Create pack'));
    await _settle(tester);
    await tester.enterText(field('Code'), 'gold');
    await tester.enterText(field('Name'), 'Gold');
    await tester.enterText(field('Monthly price (TND)'), '12,5');
    await tester.drag(
      find.descendant(
        of: find.byType(PackFormDialog),
        matching: find.text('Limits'),
      ),
      const Offset(0, -2000),
      warnIfMissed: false,
    );
    await tester.ensureVisible(find.text('Cash register'));
    await _settle(tester);
    server.fail['pack.create'] = PackException(
      message: '',
      code: PackErrorCode.codeTaken,
    );
    await tester.tap(find.text('Save'));
    await _settle(tester);
    expect(fieldError(tester, 'Code'), 'That code is already used.');
    expect(find.text('That code is already used.').hitTestable(), findsOne);
    await close(tester);
  });

  testWidgets('signing in again does not show the old "session ended"', (
    tester,
  ) async {
    await open(tester, '/stats');
    server.rejected = true;
    container.read(appRouterProvider).go('/users');
    await _settle(tester);
    expect(store.isSignedIn, isFalse);

    server.rejected = false;
    await tester.enterText(field('Email'), 'admin@example.com');
    await tester.enterText(field('Password'), 'short');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await _settle(tester);
    expect(find.byType(StatsView), findsOneWidget);
    container.read(appRouterProvider).go('/users');
    await _settle(tester);
    expect(find.text('User 0 Last'), findsOneWidget);
    await close(tester);
  });

  for (final locale in ['en', 'fr', 'ar']) {
    testWidgets('every screen fits a phone ($locale)', (tester) async {
      // The test font is twice as wide as the real one.
      await tester.runAsync(() async {
        final font = rootBundle.load(
          'packages/shadcn_ui/fonts/Geist[wght].ttf',
        );
        await (FontLoader('packages/shadcn_ui/Geist')..addFont(font)).load();
      });
      await open(tester, '/stats', size: const Size(360, 640));
      container
          .read(localeControllerProvider.notifier)
          .setLocale(Locale(locale));
      for (final path in [
        '/stats',
        '/users',
        '/customers',
        '/buildings',
        '/buildings/${_id(1).uuid}',
        '/countries',
        '/packs',
      ]) {
        container.read(appRouterProvider).go(path);
        await _settle(tester);
        final error = tester.takeException();
        expect(error, isNull, reason: path);
        // The create form of this screen, when it has one.
        final create = find.byIcon(LucideIcons.plus);
        if (create.evaluate().isNotEmpty) {
          await tester.tap(create);
          await _settle(tester);
          expect(tester.takeException(), isNull, reason: '$path form');
          expect(find.byType(ShadDialog), findsOneWidget);
          await tester.tap(find.byIcon(LucideIcons.x));
          await _settle(tester);
        }
      }
      await close(tester);
    });
  }

  testWidgets('the sidebar scrolls in a short window', (tester) async {
    await open(tester, '/stats', size: const Size(1200, 360));
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text('Sign out'));
    await _settle(tester);
    expect(find.text('Sign out').hitTestable(), findsOneWidget);
    await close(tester);
  });

  test('a price or limit too long for an int is refused, not thrown', () {
    expect(tryParseMillimes('9' * 30), greaterThan(packMoneyMax));
    expect(tryParsePercentToBps('9' * 30), isNull);
    expect(tryParseMillimes('12,5'), 12500);
  });
}

UuidValue _id(int n) => UuidValue.fromString(
  '00000000-0000-7000-8000-${n.toString().padLeft(12, '0')}',
);

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 150));
  }
}

/// Answers the console's calls with small fixed data.
class _FakeServer {
  /// `endpoint.method` names that answer with this exception.
  final fail = <String, SerializableException>{};

  /// `endpoint.method` names whose connection drops.
  final offline = <String>{};
  final calls = <String, int>{};
  var rejected = false;
  var users = 21;
  var delay = Duration.zero;

  Future<http.Response> handle(http.Request request) async {
    final args = jsonDecode(request.body) as Map<String, dynamic>;
    final method = args['method'] ?? request.url.pathSegments.last;
    final call = '${request.url.pathSegments.first}.$method';
    calls[call] = (calls[call] ?? 0) + 1;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (rejected) {
      return http.Response('{}', 401);
    }
    if (offline.contains(call)) {
      throw http.ClientException('offline');
    }
    final exception = fail[call];
    if (exception != null) {
      return http.Response(Protocol().encodeWithType(exception), 400);
    }
    final offset = (args['offset'] as int?) ?? 0;
    return http.Response(
      SerializationManager.encode(_answer(call, offset)),
      200,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  }

  Object? _answer(String call, int offset) => switch (call) {
    'superAdminAuth.me' => _session,
    'superAdminAuth.login' => AuthTokenResult(
      token: 'next',
      expiresAt: DateTime.utc(2030),
      actorType: ActorType.superAdmin,
      superAdmin: _session,
    ),
    'superAdminAuth.add' => _user(50),
    'superAdminAuth.list' => SuperAdminPage(
      items: [for (var i = offset; i < users && i < offset + 20; i++) _user(i)],
      total: users,
      limit: 20,
      offset: offset,
    ),
    'platformDirectory.listOwners' ||
    'platformDirectory.listCustomers' => PlatformPersonPage(
      items: [for (var i = offset; i < 21 && i < offset + 20; i++) _person(i)],
      total: 21,
      limit: 20,
      offset: offset,
    ),
    'pack.list' => PackPage(
      items: [_pack(0), _pack(1)],
      total: 2,
      limit: 20,
      offset: 0,
    ),
    'building.listAll' => AdminBuildingPage(
      items: [for (var i = 0; i < 20; i++) _building(i)],
      total: 300,
      limit: 20,
      offset: offset,
    ),
    'building.adminDetail' || 'building.assignPack' => AdminBuildingDetail(
      building: _building(1),
      pack: _pack(0),
      categoryCount: 1,
      articleCount: 1,
      tableCount: 1,
      orderCount: 1,
      customerOrderCount: 1,
      customerSales: 1,
      feeEarned: 1,
      packHistory: [],
    ),
    'building.countryStats' => [
      for (final (i, name) in const [
        'Tunisia',
        'South Georgia and the South Sandwich Islands',
      ].indexed)
        CountryBuildingStat(
          countryCode: 'C$i',
          countryName: name,
          buildingCount: 12,
          latitude: 30.0 + i,
          longitude: 10.0 + i,
        ),
    ],
    'platformStats.summary' => PlatformStats(
      ownerCount: 1,
      customerCount: 1,
      employeeCount: 1,
      venueCount: 1,
      orderCount: 1,
      customerOrderCount: 1,
      subscriptionMillimes: 125000,
      publicPacks: [
        PublicPackUsage(
          id: _id(1),
          code: 'pack1',
          name: _longName,
          monthlyMillimes: 50000,
          customerOrderFeeBps: 150,
          isEnabled: false,
          venueCount: 1,
          ownerCount: 1,
        ),
      ],
    ),
    _ => null,
  };

  static const _longName = 'Pack 1 for large restaurants and seasonal lounges';

  final _session = SuperAdminSessionView(
    id: _id(900),
    email: 'admin@example.com',
    phoneNumber: '+21600000000',
    firstName: 'Sip',
    lastName: 'Admin',
    isSystemDefault: true,
  );

  SuperAdminView _user(int i) => SuperAdminView(
    id: _id(100 + i),
    email: 'user$i@example.com',
    phoneNumber: '+21620000000',
    firstName: 'User $i',
    lastName: 'Last',
    isSystemDefault: false,
    isEnabled: true,
  );

  PlatformPersonView _person(int i) => PlatformPersonView(
    id: _id(200 + i),
    email: 'person$i@example.com',
    phoneNumber: '+21620000000',
    firstName: 'Person $i',
    lastName: 'Last',
    createdAt: DateTime.utc(2026),
  );

  PackView _pack(int i) => PackView(
    id: _id(300 + i),
    code: i == 0 ? 'free' : 'pack$i',
    name: i == 0 ? 'Free' : _longName,
    monthlyMillimes: i * 50000,
    customerOrderFeeBps: 150,
    isPublic: true,
    isEnabled: true,
    isSystem: i == 0,
    sortOrder: i,
    capabilities: PackCapabilities(
      customerDiscovery: true,
      tableQr: true,
      customerOrdering: true,
      inventory: true,
      allowAppendingItems: true,
      tableMultiOrder: true,
      strictMode: true,
      customAccessProfiles: true,
      reservations: true,
      cashRegister: true,
    ),
    createdAt: DateTime.utc(2026),
  );

  AdminBuildingView _building(int i) => AdminBuildingView(
    id: _id(i),
    name: 'Venue $i by the old harbour',
    type: 'restaurant',
    address: 'Avenue Habib Bourguiba, Tunis',
    latitude: 36.8,
    longitude: 10.1,
    currencyCode: 'TND',
    phoneNumber: '+21670000000',
    countryCode: 'TN',
    countryName: 'Tunisia',
    ownerId: _id(1),
    ownerFirstName: 'Lina',
    ownerLastName: 'Ben Ali',
    ownerEmail: 'lina@example.com',
    ownerPhoneNumber: '+21620000000',
    packId: _id(301),
    packName: _longName,
  );
}
