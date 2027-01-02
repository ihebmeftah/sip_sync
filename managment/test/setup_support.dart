import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:managment/app.dart';
import 'package:managment/core/di/app_providers.dart';
import 'package:managment/core/di/app_session_store.dart';
import 'package:managment/core/di/locale_controller.dart';
import 'package:managment/core/errors/error_mapper.dart';
import 'package:managment/core/errors/retry_policy.dart';
import 'package:managment/core/routing/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

const venueA = '00000000-0000-7000-8000-00000000000a';
const venueB = '00000000-0000-7000-8000-00000000000b';
const ownerId = '00000000-0000-7000-8000-000000000001';
const staffId = '00000000-0000-7000-8000-000000000002';
const accessId = '00000000-0000-7000-8000-000000000003';

/// Answers calls by `endpoint/method`. A missing entry is a dropped connection.
class FakeServer {
  final answers = <String, Object? Function(Map<String, dynamic> args)>{};
  final calls = <String>[];

  int count(String call) => calls.where((c) => c == call).length;

  Future<http.Response> handle(http.Request request) async {
    final call = request.url.path.substring(1);
    calls.add(call);
    final answer = answers[call];
    if (answer == null) {
      throw http.ClientException('offline');
    }
    final body = request.body.isEmpty ? '{}' : request.body;
    final value = answer(jsonDecode(body) as Map<String, dynamic>);
    if (value is http.Response) {
      return value;
    }
    return http.Response(
      jsonEncode(value is SerializableModel ? value.toJson() : value),
      200,
      headers: const {'content-type': 'application/json; charset=utf-8'},
    );
  }
}

/// The running app with a saved session and [server] behind it.
class TestApp {
  TestApp(this.tester, this.server);

  final WidgetTester tester;
  final FakeServer server;
  late final AppSessionStore store;
  late final ProviderContainer container;

  Future<void> open({
    Size size = const Size(1400, 1000),
    Object? session,
    Locale locale = const Locale('en'),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      if (session != null) 'sip_mgmt_token': 'token',
      if (session is OwnerSessionView) ...{
        'sip_mgmt_actor': 'owner',
        'sip_mgmt_session': jsonEncode(session.toJson()),
      },
      if (session is EmployeeSessionView) ...{
        'sip_mgmt_actor': 'employee',
        'sip_mgmt_session': jsonEncode(session.toJson()),
      },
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
    container.read(localeControllerProvider.notifier).setLocale(locale);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const SipSyncApp(),
      ),
    );
    await settle();
  }

  String get location => container.read(appRouterProvider).state.uri.toString();

  Future<void> go(String location) async {
    container.read(appRouterProvider).go(location);
    await settle();
  }

  /// Spinners never settle, so step a fixed time instead.
  Future<void> settle() async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  Future<void> tap(Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pump();
    await tester.tap(finder);
    await settle();
  }

  /// Unmounts and lets pending timers finish.
  Future<void> close() async {
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump(const Duration(minutes: 2));
  }
}

UuidValue uuid(String value) => UuidValue.fromString(value);

final owner = OwnerSessionView(
  id: uuid(ownerId),
  email: 'owner@example.com',
  phoneNumber: '+21620000000',
  firstName: 'Ola',
  lastName: 'Owner',
);

EmployeeSessionView employee({bool consultAll = false}) => EmployeeSessionView(
  id: uuid(staffId),
  buildingId: uuid(venueA),
  ownerId: uuid(ownerId),
  accessId: uuid(accessId),
  access: access(consultAll: consultAll),
  username: 'sam.staff1000',
  phoneNumber: '+21620000001',
  firstName: 'Sam',
  lastName: 'Staff',
  isEnabled: true,
);

EmployeeAccessView access({bool consultAll = false, String name = 'Waiter'}) =>
    EmployeeAccessView(
      id: uuid(accessId),
      buildingId: uuid(venueA),
      name: name,
      orderCreation: true,
      orderPayment: false,
      cancelOrder: false,
      preparation: false,
      serving: false,
      consultAllOrders: consultAll,
      reservations: false,
      cashRegister: false,
      createdAt: DateTime.utc(2026),
    );

EmployeeView staff() => EmployeeView(
  id: uuid(staffId),
  buildingId: uuid(venueA),
  ownerId: uuid(ownerId),
  accessId: uuid(accessId),
  accessName: 'Waiter',
  username: 'sam.staff1000',
  phoneNumber: '+21620000001',
  firstName: 'Sam',
  lastName: 'Staff',
  isEnabled: true,
);

BuildingView venue(String id, {String name = 'Cafe A'}) => BuildingView(
  id: uuid(id),
  ownerId: uuid(ownerId),
  name: name,
  type: 'cafe',
  address: '1 Main Street',
  latitude: 36.8,
  longitude: 10.1,
  openingMinutes: 480,
  closingMinutes: 1380,
  currencyCode: 'TND',
  phoneNumber: '+21620000002',
  countryCode: 'TN',
  countryName: 'Tunisia',
  otherLinks: const [],
  tableMultiOrder: false,
  allowAppendingItemsToOrder: true,
  strictMode: false,
  strictModeSteps: const [],
  reservationFee: 0,
  customerOrderingEnabled: true,
  reservationsEnabled: true,
  allowOutOfStockOrders: false,
  cashRegisterEnabled: false,
  employeeIds: const [],
  pack: BuildingPackView(
    code: 'pro',
    name: 'Pro',
    monthlyMillimes: 0,
    customerOrderFeeBps: 0,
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
);

final summary = DashboardSummary(
  orderTotal: 41,
  ordersProgress: 0,
  ordersPayed: 0,
  ordersCancelled: 0,
  customerOrders: 0,
  itemsProgress: 0,
  itemsPicked: 0,
  itemsReady: 0,
  itemsServed: 0,
  itemsPayed: 0,
  itemsCancelled: 0,
  pendingReservations: 0,
  reservationsToday: 0,
  ingredientsToRestock: 0,
);

/// A server error the client maps to `errorServer`.
http.Response serverError() => http.Response('boom', 500);
