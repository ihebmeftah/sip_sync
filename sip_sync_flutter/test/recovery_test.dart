import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sip_sync_flutter/app.dart';
import 'package:sip_sync_flutter/core/di/app_providers.dart';
import 'package:sip_sync_flutter/core/di/app_session_store.dart';
import 'package:sip_sync_flutter/core/di/onboarding_store.dart';
import 'package:sip_sync_flutter/core/errors/error_mapper.dart';
import 'package:sip_sync_flutter/core/errors/retry_policy.dart';
import 'package:sip_sync_flutter/core/routing/app_router.dart';
import 'package:sip_sync_flutter/core/widgets/app_status_views.dart';
import 'package:sip_sync_flutter/features/auth/view_models/auth_view_model.dart';
import 'package:sip_sync_flutter/features/auth/views/sign_in_view.dart';
import 'package:sip_sync_flutter/features/home/views/home_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

/// A failure must leave the user somewhere they can go on from.
void main() {
  late AppSessionStore store;
  late ProviderContainer container;

  Future<void> open(
    WidgetTester tester,
    Future<http.Response> Function(http.Request) server,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'sip_customer_onboarding_done': true,
      'sip_customer_token': 'token',
    });
    store = AppSessionStore();
    await store.load();
    final onboarding = OnboardingStore();
    await onboarding.load();
    final client = Client(
      'http://localhost:8080/',
      httpClientOverride: MockClient(server),
      onFailedCall: (_, error, _) {
        if (isSessionRejected(error)) store.expire();
      },
    )..authKeyProvider = store;
    container = ProviderContainer(
      retry: appRetry,
      overrides: [
        sessionStoreProvider.overrideWithValue(store),
        onboardingStoreProvider.overrideWithValue(onboarding),
        clientProvider.overrideWithValue(client),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const SipSyncApp(),
      ),
    );
    await settle(tester);
  }

  Future<http.Response> offline(http.Request _) async =>
      throw http.ClientException('offline');
  Future<http.Response> rejected(http.Request _) async =>
      http.Response(jsonEncode({}), 401);

  testWidgets('opening the app offline keeps the user signed in', (
    tester,
  ) async {
    await open(tester, offline);
    expect(store.isSignedIn, isTrue);
    expect(find.byType(SignInView), findsNothing);
    expect(container.read(authViewModelProvider).isLoading, isFalse);
    await close(tester, container);
  });

  testWidgets('an ended session opens sign-in and says why', (tester) async {
    await open(tester, rejected);
    expect(store.isSignedIn, isFalse);
    expect(find.byType(SignInView), findsOneWidget);
    expect(find.text('Your session has ended. Sign in again.'), findsWidgets);
    await close(tester, container);
  });

  testWidgets('an unknown address offers a way home', (tester) async {
    await open(tester, offline);
    container.read(appRouterProvider).go('/no/such/page');
    await settle(tester);
    if (find.byType(AppRouteErrorView).evaluate().isNotEmpty) {
      await tester.tap(find.text('Go to home'));
      await settle(tester);
    }
    expect(find.byType(AppRouteErrorView), findsNothing);
    expect(find.byType(SignInView), findsNothing);
    await close(tester, container);
  });

  testWidgets('a broken id in the address goes back to the list', (
    tester,
  ) async {
    await open(tester, offline);
    container.read(appRouterProvider).go('/venues/not-an-id');
    await settle(tester);
    expect(find.byType(HomeView), findsOneWidget);
    await close(tester, container);
  });

  test('only a dropped connection is retried, and only once', () {
    const dropped = ServerpodClientNetworkException('refused');
    expect(appRetry(0, dropped), isNotNull);
    expect(appRetry(1, dropped), isNull);
    expect(
      appRetry(0, const ServerpodClientNetworkException('Request timed out.')),
      isNull,
    );
    expect(
      appRetry(
        0,
        AccountException(message: '', code: AccountErrorCode.notAuthorized),
      ),
      isNull,
    );
  });
}

/// Spinners never settle, so step a fixed time instead.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 150));
  }
}

/// Unmounts and lets pending timers finish.
Future<void> close(WidgetTester tester, ProviderContainer container) async {
  await tester.pumpWidget(const SizedBox.shrink());
  container.dispose();
  await tester.pump(const Duration(minutes: 2));
}
