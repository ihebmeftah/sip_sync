import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';
import 'package:sip_sync_flutter/core/di/app_providers.dart';
import 'package:sip_sync_flutter/core/di/app_session_store.dart';
import 'package:sip_sync_flutter/core/di/locale_controller.dart';
import 'package:sip_sync_flutter/core/di/saved_preferences.dart';
import 'package:sip_sync_flutter/core/di/onboarding_store.dart';
import 'package:sip_sync_flutter/core/routing/app_router.dart';
import 'package:sip_sync_flutter/features/onboarding/views/onboarding_view.dart';
import 'package:sip_sync_flutter/l10n/generated/app_localizations.dart';

/// The session store, the client, and the router must survive a session change.
/// If one of them were rebuilt, the user would be signed out, lose live
/// updates, or be sent back to the first page.
void main() {
  testWidgets('a saved session is there on launch and nothing is rebuilt when '
      'it changes', (tester) async {
    SharedPreferences.setMockInitialValues({'sip_customer_token': 'token'});
    final store = AppSessionStore();
    await store.load();
    final onboarding = OnboardingStore();
    await onboarding.load();
    final container = ProviderContainer(
      overrides: [
        sessionStoreProvider.overrideWithValue(store),
        clientProvider.overrideWithValue(Client('http://localhost:8080/')),
        onboardingStoreProvider.overrideWithValue(onboarding),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(appSessionStoreProvider).isSignedIn, isTrue);
    final client = container.read(clientProvider);
    final router = container.read(appRouterProvider);
    final repository = container.read(customerOrderRepositoryProvider);

    await store.clear();
    await tester.pump();

    final after = container.read(appSessionStoreProvider);
    expect(after, same(store));
    expect(after.isSignedIn, isFalse);
    expect(container.read(clientProvider), same(client));
    expect(container.read(appRouterProvider), same(router));
    expect(container.read(customerOrderRepositoryProvider), same(repository));
  });

  test('widgets that watch the session are told when it ends', () async {
    SharedPreferences.setMockInitialValues({'sip_customer_token': 'token'});
    final store = AppSessionStore();
    await store.load();
    final container = ProviderContainer(
      overrides: [sessionStoreProvider.overrideWithValue(store)],
    );
    addTearDown(container.dispose);
    var told = 0;
    container.listen(appSessionStoreProvider, (_, _) => told++);

    await store.clear();
    await container.pump();

    expect(told, greaterThan(0));
  });

  test('the chosen language is there on the next launch', () async {
    SharedPreferences.setMockInitialValues({});
    for (final expected in ['en', 'ar']) {
      final saved = await SavedPreferences.load();
      final container = ProviderContainer(
        overrides: [savedPreferencesProvider.overrideWithValue(saved)],
      );
      expect(container.read(localeControllerProvider).languageCode, expected);
      container
          .read(localeControllerProvider.notifier)
          .setLocale(const Locale('ar'));
      container.dispose();
    }
  });

  testWidgets('signed out, the router opens onboarding', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = AppSessionStore();
    await store.load();
    final onboarding = OnboardingStore();
    await onboarding.load();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionStoreProvider.overrideWithValue(store),
          clientProvider.overrideWithValue(Client('http://localhost:8080/')),
          onboardingStoreProvider.overrideWithValue(onboarding),
        ],
        child: Consumer(
          builder: (context, ref, _) => MaterialApp.router(
            routerConfig: ref.watch(appRouterProvider),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
