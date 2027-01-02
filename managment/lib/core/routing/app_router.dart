import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../di/app_session_store.dart';
import '../di/app_providers.dart';
import '../widgets/app_status_views.dart';
import 'app_routes.dart';
import 'route_ids.dart';

part 'app_router.g.dart';

/// Pages the server refuses to an employee.
const _ownerOnly = ['/configuration', '/employees', '/access'];

String? _employeeHome(AppSessionStore store) {
  final id = store.employeeBuildingId;
  if (id == null) {
    return null;
  }
  return TablesRoute(buildingId: id.uuid).location;
}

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
      final location = state.matchedLocation;
      final onAuth =
          location == const SignInRoute().location ||
          location == const RegisterRoute().location ||
          location == const ForgotPasswordRoute().location;
      final onBuildings = location.startsWith('/buildings');
      final onOps = location.startsWith('/b/');
      final employeeHome = _employeeHome(store);

      if (!signedIn && !onAuth) {
        return const SignInRoute().location;
      }
      if (signedIn && !hasValidRouteIds(state.pathParameters)) {
        return employeeHome ?? const BuildingsRoute().location;
      }
      if (signedIn && onAuth) {
        return employeeHome ?? const BuildingsRoute().location;
      }
      if (signedIn && location == '/') {
        return employeeHome ?? const BuildingsRoute().location;
      }
      if (signedIn && onBuildings && employeeHome != null) {
        return employeeHome;
      }
      if (signedIn && onOps) {
        final buildingId = state.pathParameters['buildingId'];
        if (buildingId == null || buildingId.isEmpty) {
          return employeeHome ?? const BuildingsRoute().location;
        }
        final homeId = store.employeeBuildingId;
        if (homeId != null && buildingId != homeId.uuid) {
          return employeeHome;
        }
        if (store.isEmployee && _ownerOnly.any(location.contains)) {
          return employeeHome;
        }
        if (store.isEmployee &&
            location.contains('/cash-register') &&
            store.employee?.access?.cashRegister != true) {
          return employeeHome;
        }
        if (store.isEmployee &&
            location.endsWith('/dashboard') &&
            store.employee?.access?.consultAllOrders != true) {
          return employeeHome;
        }
      }
      if (signedIn && !onAuth && !onBuildings && !onOps) {
        return employeeHome ?? const BuildingsRoute().location;
      }
      return null;
    },
    errorBuilder: (context, state) => AppRouteErrorView(
      onHome: () => context.go(
        store.isSignedIn
            ? _employeeHome(store) ?? const BuildingsRoute().location
            : const SignInRoute().location,
      ),
    ),
    routes: $appRoutes,
  );
}
