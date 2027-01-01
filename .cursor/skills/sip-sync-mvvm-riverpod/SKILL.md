---
name: sip-sync-mvvm-riverpod
description: MVVM with Riverpod generator, go_router_builder, build_runner, and Riverpod DI for Sip Sync Flutter apps. Use when creating screens, ViewModels, providers, repositories, navigation, or DI.
---

# MVVM + Riverpod generator + typed go_router

Run codegen in the **app package** after annotation edits:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Commit `*.g.dart`. Never hand-edit generated files.

## ViewModel (`@riverpod`)

```dart
part 'floor_view_model.g.dart';

@Riverpod(keepAlive: true)
class FloorViewModel extends _$FloorViewModel {
  @override
  Future<FloorState> build() async {
    final tables = await ref.read(accountRepositoryProvider).listForBuilding();
    return FloorState(tables: tables);
  }

  Future<void> refresh() async { state = const AsyncLoading(); state = await AsyncValue.guard(() async { ... }); }
}
```

Views: `ConsumerWidget`. Watch **state**, call **notifier**:

```dart
final state = ref.watch(floorViewModelProvider);
ref.read(floorViewModelProvider.notifier).refresh();
```

No `Client` in widgets.

## Dependency injection (Riverpod only)

Repositories are keep-alive providers in `core/di/app_providers.dart`:

```dart
@Riverpod(keepAlive: true)
AccountRepository accountRepository(Ref ref) =>
    AccountRepository(ref.watch(clientProvider));
```

The session store and the Serverpod `Client` must exist before the first frame. `loadAppOverrides` in `core/di/app_bootstrap.dart` creates them and `main` passes them to `ProviderScope`.

- `sessionStoreProvider` never changes. Use it in the router, the client, and repositories.
- `appSessionStoreProvider` announces every session change. Widgets and ViewModels that react to sign-in watch it.
- Do not use `ref` inside `ref.onDispose`, and read what you need before an `await` in an auto-dispose notifier.

## Typed routes (`go_router_builder`)

```dart
part 'app_routes.g.dart';

@TypedGoRoute<HomeRoute>(path: '/', name: 'home')
class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeView();
}
```

```dart
@TypedGoRoute<BuildingRoute>(path: '/buildings/:id', name: 'building')
class BuildingRoute extends GoRouteData with $BuildingRoute {
  const BuildingRoute({required this.id});
  final String id; // UUID string; UuidValue.fromString in the ViewModel
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      BuildingView(buildingId: id);
}
```

Navigate: `BuildingRoute(id: building.id.uuid).go(context)`. Router uses `$appRoutes` plus `refreshListenable` on auth. Route guards are **not** security — mirror checks on the endpoint.
