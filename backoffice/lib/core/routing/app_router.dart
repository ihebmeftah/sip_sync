import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../di/app_providers.dart';
import 'app_routes.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // Not appSessionStoreProvider: that one is announced on every session change,
  // which would rebuild the router and lose the current page.
  final store = ref.watch(sessionStoreProvider);
  return GoRouter(
    initialLocation: const SignInRoute().location,
    refreshListenable: store,
    redirect: (context, state) {
      final signedIn = store.isSignedIn;
      final onAuth =
          state.matchedLocation == const SignInRoute().location ||
          state.matchedLocation == const RegisterRoute().location;
      if (!signedIn && !onAuth) {
        return const SignInRoute().location;
      }
      if (signedIn && (onAuth || state.matchedLocation == '/')) {
        return const StatsRoute().location;
      }
      return null;
    },
    routes: $appRoutes,
  );
}
