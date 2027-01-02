import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:managment/app.dart';
import 'package:managment/core/di/app_providers.dart';
import 'package:managment/core/di/app_session_store.dart';
import 'package:managment/core/errors/retry_policy.dart';
import 'package:managment/core/routing/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

const _building = '01990000-0000-7000-8000-000000000001';
const _other = '01990000-0000-7000-8000-000000000002';

/// The server refuses these pages to staff, so a link must not open them.
void main() {
  testWidgets('an employee who opens an owner page lands on the tables', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final store = AppSessionStore();
    await store.applyAuth(
      AuthTokenResult(
        token: 'token',
        expiresAt: DateTime.now().add(const Duration(days: 1)),
        actorType: ActorType.employee,
        employee: EmployeeSessionView(
          id: UuidValue.fromString(_other),
          buildingId: UuidValue.fromString(_building),
          ownerId: UuidValue.fromString(_other),
          username: 'amira',
          phoneNumber: '+21620123456',
          firstName: 'Amira',
          lastName: 'B',
          isEnabled: true,
        ),
      ),
    );
    final container = ProviderContainer(
      retry: appRetry,
      overrides: [
        sessionStoreProvider.overrideWithValue(store),
        clientProvider.overrideWithValue(
          Client(
            'http://localhost:8080/',
            httpClientOverride: MockClient(
              (_) async => throw http.ClientException('offline'),
            ),
          )..authKeyProvider = store,
        ),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const SipSyncApp(),
      ),
    );
    final router = container.read(appRouterProvider);
    for (final page in ['employees', 'access', 'configuration']) {
      router.go('/b/$_building/$page');
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(
        router.routerDelegate.currentConfiguration.uri.path,
        '/b/$_building/tables',
      );
    }
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump(const Duration(minutes: 2));
  });
}
