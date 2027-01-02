import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';
import 'package:sip_sync_flutter/app.dart';
import 'package:sip_sync_flutter/core/di/app_providers.dart';
import 'package:sip_sync_flutter/core/di/app_session_store.dart';
import 'package:sip_sync_flutter/core/di/locale_controller.dart';
import 'package:sip_sync_flutter/core/di/onboarding_store.dart';
import 'package:sip_sync_flutter/core/errors/retry_policy.dart';
import 'package:sip_sync_flutter/core/routing/app_router.dart';
import 'package:sip_sync_flutter/data/repositories/customer_order_repository.dart';
import 'package:sip_sync_flutter/data/repositories/live_feed.dart';
import 'package:sip_sync_flutter/data/repositories/notification_repository.dart';
import 'package:sip_sync_flutter/features/auth/views/register_view.dart';
import 'package:sip_sync_flutter/features/discover/view_models/discover_view_model.dart';
import 'package:sip_sync_flutter/features/home/views/home_view.dart';
import 'package:sip_sync_flutter/features/notifications/view_models/notification_inbox_view_model.dart';
import 'package:sip_sync_flutter/features/venue/view_models/customer_order_view_model.dart';
import 'package:sip_sync_flutter/features/venue/view_models/order_cart_view_model.dart';
import 'package:sip_sync_flutter/features/venue/view_models/seated_table_view_model.dart';
import 'package:sip_sync_flutter/features/venue/views/order_review_view.dart';
import 'package:sip_sync_flutter/features/venue/views/venue_detail_view.dart';
import 'package:sip_sync_flutter/features/venue/views/venue_menu_view.dart';
import 'package:sip_sync_flutter/l10n/generated/app_localizations.dart';

import 'recovery_test.dart' show close, settle;

const _venue = '01990000-0000-7000-8000-000000000099';
const _dish = '01990000-0000-7000-8000-000000000021';
const _table = '01990000-0000-7000-8000-000000000022';
const _offline = ServerpodClientNetworkException('offline');

/// The customer keeps a way on, and never pays twice, when something fails.
void main() {
  late AppSessionStore store;
  late ProviderContainer container;
  late _Orders orders;
  late _Alerts alerts;

  Future<void> prepare({
    bool signedIn = true,
    Future<http.Response> Function(http.Request)? server,
  }) async {
    SharedPreferences.setMockInitialValues({
      'sip_customer_onboarding_done': true,
      if (signedIn) 'sip_customer_token': 'token',
      if (signedIn) 'sip_customer_session': jsonEncode(_customer().toJson()),
    });
    store = AppSessionStore();
    await store.load();
    final onboarding = OnboardingStore();
    await onboarding.load();
    final client = Client(
      'http://localhost:8080/',
      httpClientOverride: MockClient(
        server ?? (_) async => throw http.ClientException('offline'),
      ),
    )..authKeyProvider = store;
    orders = _Orders(client);
    alerts = _Alerts(client);
    container = ProviderContainer(
      retry: appRetry,
      overrides: [
        sessionStoreProvider.overrideWithValue(store),
        onboardingStoreProvider.overrideWithValue(onboarding),
        clientProvider.overrideWithValue(client),
        customerOrderRepositoryProvider.overrideWithValue(orders),
        notificationRepositoryProvider.overrideWithValue(alerts),
      ],
    );
  }

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const SipSyncApp(),
      ),
    );
    await settle(tester);
  }

  void fillCart() => container
      .read(orderCartProvider(_venue).notifier)
      .add(
        CustomerArticlePreview(
          id: UuidValue.fromString(_dish),
          categoryId: UuidValue.fromString(_dish),
          categoryName: 'Tea',
          name: 'Mint tea',
          price: 5.5,
          ingredientNames: const [],
          outOfStockIngredientNames: const [],
        ),
      );

  Future<CustomerOrderView?> submit() => container
      .read(orderPassProvider(_venue).notifier)
      .submit(UuidValue.fromString(_table));

  group('sending an order', () {
    setUp(() => prepare());
    tearDown(() => container.dispose());

    test('two taps at once send one order', () async {
      fillCart();
      final both = await Future.wait([submit(), submit()]);
      expect(orders.placed, 1);
      expect(both.whereType<CustomerOrderView>(), hasLength(1));
      expect(container.read(orderCartProvider(_venue)), isEmpty);
    });

    test('a refused order keeps the cart', () async {
      fillCart();
      orders.placeError = OrderException(
        message: '',
        code: OrderErrorCode.tableOccupied,
      );
      await expectLater(submit(), throwsA(isA<OrderException>()));
      expect(container.read(orderCartProvider(_venue)), hasLength(1));
    });

    test('an order that arrived without an answer is not sent twice', () async {
      fillCart();
      orders.placeError = _offline;
      await expectLater(submit(), throwsA(isA<OrderUnanswered>()));
      expect(container.read(orderCartProvider(_venue)), hasLength(1));

      orders
        ..placeError = null
        ..openOrder = _order();
      expect((await submit())?.id, _order().id);
      expect(orders.placed, 1);
      expect(container.read(orderCartProvider(_venue)), isEmpty);
    });

    test('an order that never arrived is sent on the next try', () async {
      fillCart();
      orders.placeError = _offline;
      await expectLater(submit(), throwsA(isA<OrderUnanswered>()));
      orders.placeError = null;
      expect(await submit(), isNotNull);
      expect(orders.placed, 2);
    });

    test('a network without sockets still loads the open order', () async {
      orders
        ..openOrder = _order()
        ..live = () => Stream.error(_offline);
      final open = await container.read(openCustomerOrderProvider.future);
      expect(open?.id, _order().id);
    });
  });

  testWidgets('a taken table says what to do and offers another', (
    tester,
  ) async {
    await prepare();
    await open(tester);
    fillCart();
    container
        .read(seatedTableProvider.notifier)
        .sit(
          CustomerSeatedTable(
            buildingId: UuidValue.fromString(_venue),
            tableId: UuidValue.fromString(_table),
            number: 2,
            maxSeats: 4,
            venueName: 'House',
          ),
          announce: false,
        );
    orders.placeError = OrderException(
      message: '',
      code: OrderErrorCode.tableOccupied,
    );
    container.read(appRouterProvider).go('/venues/$_venue/order');
    await settle(tester);
    await tester.tap(find.text('Pass order'));
    await settle(tester);
    expect(find.textContaining('Scan another table'), findsOneWidget);
    expect(find.text('Change table'), findsOneWidget);
    expect(find.text('Mint tea'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await close(tester, container);
  });

  testWidgets('a review opened with no cart leads to the menu', (tester) async {
    await prepare();
    await open(tester);
    container.read(appRouterProvider).go('/venues/$_venue/order');
    await settle(tester);
    expect(find.byType(OrderReviewView), findsOneWidget);
    expect(find.text('Scan table'), findsNothing);
    await tester.tap(find.text('Browse the menu'));
    await settle(tester);
    expect(find.byType(VenueMenuView), findsOneWidget);
    await close(tester, container);
  });

  testWidgets('signing out asks first', (tester) async {
    await prepare();
    await open(tester);
    await tester.tap(find.byTooltip('Sign out'));
    await settle(tester);
    await tester.tap(find.text('Cancel'));
    await settle(tester);
    expect(store.isSignedIn, isTrue);

    await tester.tap(find.byTooltip('Sign out'));
    await settle(tester);
    await tester.tap(find.text('Sign out'));
    await settle(tester);
    expect(store.isSignedIn, isFalse);
    await close(tester, container);
  });

  testWidgets('"Nearby" without a place asks for the location', (tester) async {
    await prepare();
    await open(tester);
    await tester.tap(find.text('Nearby · 15 km'));
    final discover = container.read(discoverViewModelProvider);
    expect(discover.locating || discover.errorKey != null, isTrue);
    await settle(tester);
    await close(tester, container);
  });

  testWidgets('system back from a linked page climbs to home', (tester) async {
    await prepare();
    await open(tester);
    container.read(appRouterProvider).go('/venues/$_venue/menu');
    await settle(tester);
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.byType(VenueDetailView), findsOneWidget);
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.byType(HomeView), findsOneWidget);
    await close(tester, container);
  });

  testWidgets('a failed venue list is not called empty', (tester) async {
    await prepare();
    await open(tester);
    expect(find.text('No venues yet.'), findsNothing);
    expect(find.textContaining("Can't reach the server"), findsWidgets);
    expect(find.text('Retry'), findsOneWidget);
    await close(tester, container);
  });

  testWidgets('a failed sign-in does not follow to the register form', (
    tester,
  ) async {
    await prepare(signedIn: false);
    await open(tester);
    await tester.enterText(find.byType(TextFormField).first, 'a@b.co');
    await tester.enterText(find.byType(TextFormField).last, 'password1');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await settle(tester);
    expect(find.textContaining("Can't reach the server"), findsOneWidget);
    final register = find.text('New here? Register');
    await tester.ensureVisible(register);
    await settle(tester);
    await tester.tap(register);
    await settle(tester);
    expect(find.byType(RegisterView), findsOneWidget);
    expect(find.textContaining("Can't reach the server"), findsNothing);
    await close(tester, container);
  });

  for (final language in ['fr', 'ar']) {
    testWidgets('sign-in fits a small phone in $language', (tester) async {
      await prepare(signedIn: false);
      await open(tester);
      tester.view.physicalSize = const Size(360, 560);
      await tester.tap(find.text(language.toUpperCase()));
      await settle(tester);
      expect(tester.takeException(), isNull);
      // The keyboard is open.
      tester.view.physicalSize = const Size(360, 300);
      await settle(tester);
      expect(tester.takeException(), isNull);
      await close(tester, container);
    });
  }

  for (final language in ['fr', 'ar']) {
    testWidgets('failed pages fit a small phone and offer a retry in '
        '$language', (tester) async {
      await prepare();
      await open(tester);
      tester.view.physicalSize = const Size(360, 640);
      container
          .read(localeControllerProvider.notifier)
          .setLocale(Locale(language));
      final l10n = lookupAppLocalizations(Locale(language));
      for (final page in [
        '/',
        '/orders',
        '/venues/$_venue',
        '/venues/$_venue/menu',
        '/venues/$_venue/reserve',
      ]) {
        container.read(appRouterProvider).go(page);
        await settle(tester);
        expect(find.text(l10n.retry), findsWidgets, reason: page);
        expect(tester.takeException(), isNull, reason: page);
      }
      await close(tester, container);
    });
  }

  group('alerts', () {
    test('start after signing in, without restarting the app', () async {
      await prepare(signedIn: false);
      addTearDown(() => container.dispose());
      container.listen(notificationInboxProvider, (_, _) {});
      await container.read(notificationInboxProvider.future);
      expect(alerts.opened, 0);
      alerts.unread = 3;
      await store.applyAuth(
        AuthTokenResult(
          token: 'token',
          expiresAt: DateTime(2030),
          actorType: ActorType.customer,
          customer: _customer(),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(alerts.opened, 1);
      expect(container.read(notificationInboxProvider).value?.unread, 3);
    });

    test('a filter that fails can be tapped again', () async {
      await prepare();
      addTearDown(() => container.dispose());
      container.listen(notificationInboxProvider, (_, _) {});
      await container.read(notificationInboxProvider.future);
      final inbox = container.read(notificationInboxProvider.notifier);
      await inbox.focusBuilding(UuidValue.fromString(_venue));

      alerts.listError = _offline;
      await expectLater(inbox.setUnreadOnly(true), throwsA(_offline));
      var page = container.read(notificationInboxProvider).requireValue;
      expect(page.unreadOnly, isFalse);
      expect(page.filtering, isFalse);

      alerts.listError = null;
      await inbox.setUnreadOnly(true);
      page = container.read(notificationInboxProvider).requireValue;
      expect(page.unreadOnly, isTrue);
    });

    test('a retry keeps the venue the screen asked for', () async {
      await prepare();
      addTearDown(() => container.dispose());
      container.listen(notificationInboxProvider, (_, _) {});
      await container.read(notificationInboxProvider.future);
      await container
          .read(notificationInboxProvider.notifier)
          .focusBuilding(UuidValue.fromString(_venue));
      container.invalidate(notificationInboxProvider);
      final page = await container.read(notificationInboxProvider.future);
      expect(page.appliedBuildingId, _venue);
    });
  });

  testWidgets('a dropped stream opens again and catches up', (tester) async {
    final streams = <StreamController<int>>[];
    final seen = <int>[];
    var caughtUp = 0;
    final feed = LiveFeed<int>(
      open: () {
        final next = StreamController<int>();
        streams.add(next);
        return next.stream;
      },
      onEvent: seen.add,
      resync: () async => caughtUp++,
    )..start();
    streams.last.addError(_offline);
    await tester.pump(const Duration(seconds: 3));
    expect(streams, hasLength(2));
    expect(caughtUp, 1);
    streams.last.add(7);
    await tester.pump();
    expect(seen, [7]);
    unawaited(streams.last.close());
    await tester.pump(const Duration(seconds: 3));
    expect(streams, hasLength(3));
    feed.close();
    streams.last.addError(_offline);
    await tester.pump(const Duration(minutes: 1));
    expect(streams, hasLength(3));
  });
}

CustomerSessionView _customer() => CustomerSessionView(
  id: UuidValue.fromString('01990000-0000-7000-8000-000000000001'),
  email: 'a@b.co',
  phoneNumber: '+21620000000',
  firstName: 'Ada',
  lastName: 'L',
);

CustomerOrderView _order() => CustomerOrderView(
  id: UuidValue.fromString('01990000-0000-7000-8000-000000000041'),
  buildingId: UuidValue.fromString(_venue),
  ref: 4,
  tableNumber: 2,
  currencyCode: 'TND',
  status: OrderStatus.progress,
  lines: [
    CustomerOrderLine(
      id: UuidValue.fromString('01990000-0000-7000-8000-000000000042'),
      articleId: UuidValue.fromString(_dish),
      name: 'Mint tea',
      unitPrice: 5.5,
      status: OrderItemStatus.progress,
    ),
  ],
  totalAmount: 5.5,
);

class _Orders extends CustomerOrderRepository {
  _Orders(super.client);

  var placed = 0;
  Object? placeError;
  CustomerOrderView? openOrder;
  Stream<CustomerOrderLive> Function() live = () =>
      StreamController<CustomerOrderLive>().stream;

  @override
  Future<CustomerOrderView> place({
    required UuidValue buildingId,
    required UuidValue tableId,
    required List<CustomerOrderItem> items,
  }) async {
    placed++;
    await Future<void>.value();
    final error = placeError;
    if (error != null) {
      throw error;
    }
    return _order();
  }

  @override
  Future<CustomerOrderView?> current() async => openOrder;

  @override
  Stream<CustomerOrderLive> watchCurrent() => live();
}

class _Alerts extends NotificationRepository {
  _Alerts(super.client);

  var opened = 0;
  var unread = 0;
  Object? listError;

  @override
  Future<int> unreadCount() async => unread;

  @override
  Stream<AppNotificationView> watch() {
    opened++;
    return StreamController<AppNotificationView>().stream;
  }

  @override
  Future<AppNotificationPage> list({
    UuidValue? buildingId,
    DateTime? createdFrom,
    DateTime? createdTo,
    bool? unreadOnly,
    int? limit,
    int? offset,
  }) async {
    final error = listError;
    if (error != null) {
      throw error;
    }
    return AppNotificationPage(items: [], total: 0, limit: 20, offset: 0);
  }
}
