import 'package:flutter_riverpod/misc.dart';

import '../../data/services/api_client.dart';
import 'app_providers.dart';
import 'app_session_store.dart';
import 'saved_preferences.dart';
import 'onboarding_store.dart';

/// Loads what must exist before the first frame and hands it to Riverpod.
///
/// The saved session is read here, so a signed-in user never sees the sign-in
/// screen on launch.
Future<List<Override>> loadAppOverrides() async {
  final store = AppSessionStore();
  await store.load();
  final onboarding = OnboardingStore();
  await onboarding.load();
  final client = await createSipSyncClient(store);
  final preferences = await SavedPreferences.load();
  return [
    savedPreferencesProvider.overrideWithValue(preferences),
    sessionStoreProvider.overrideWithValue(store),
    onboardingStoreProvider.overrideWithValue(onboarding),
    clientProvider.overrideWithValue(client),
  ];
}
