import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../di/app_session_store.dart';
import '../di/onboarding_store.dart';
import '../di/app_providers.dart';
import '../widgets/app_status_views.dart';
import 'app_routes.dart';
import 'route_ids.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // Not appSessionStoreProvider: that one is announced on every session change,
  // which would rebuild the router and lose the current page.
  final store = ref.watch(sessionStoreProvider);
  final onboarding = ref.watch(onboardingStoreProvider);
  return GoRouter(
    initialLocation: _initialLocation(store, onboarding),
    refreshListenable: Listenable.merge([store, onboarding]),
    redirect: (context, state) => _redirect(store, onboarding, state),
    errorBuilder: (context, state) => AppRouteErrorView(
      onHome: () => context.go(_initialLocation(store, onboarding)),
    ),
    routes: $appRoutes,
  );
}

String _initialLocation(AppSessionStore store, OnboardingStore onboarding) {
  if (store.isSignedIn) {
    return const HomeRoute().location;
  }
  if (!onboarding.isComplete) {
    return const OnboardingRoute().location;
  }
  return const SignInRoute().location;
}

/// First launch opens onboarding. After that, unsigned users stay on auth.
/// A signed-in customer always lands on home.
String? _redirect(
  AppSessionStore store,
  OnboardingStore onboarding,
  GoRouterState state,
) {
  final signedIn = store.isSignedIn;
  final onboarded = onboarding.isComplete;
  final location = state.matchedLocation;
  final onAuth =
      location == const SignInRoute().location ||
      location == const RegisterRoute().location;
  final onOnboarding = location == const OnboardingRoute().location;

  if (signedIn &&
      (onAuth || onOnboarding || !hasValidRouteIds(state.pathParameters))) {
    return const HomeRoute().location;
  }
  if (!signedIn && !onboarded && !onOnboarding) {
    return const OnboardingRoute().location;
  }
  if (!signedIn && onboarded && !onAuth) {
    return const SignInRoute().location;
  }
  return null;
}
