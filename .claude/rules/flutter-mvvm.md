---
paths:
  - "managment/**/*.dart"
  - "sip_sync_flutter/**/*.dart"
  - "backoffice/**/*.dart"
---

# Flutter MVVM

Views render. ViewModels hold UI state. Repositories own data. Widgets never call Serverpod `Client` directly.

## Layers

- **View** — widgets only (layout, animation, navigation *calls*)
- **ViewModel** — `@riverpod` `Notifier` / `AsyncNotifier` (`riverpod_generator`); expose immutable state + commands
- **Repository** — maps client protocol models → app domain models; caching
- **Use case** — only when logic is reused or too heavy for a ViewModel

**DI:** Riverpod only (`ref.watch` / `ref.read`); do not add GetIt or another locator. Objects that must exist before the first frame (session store, Serverpod `Client`) are created in `core/di/app_bootstrap.dart` and passed to `ProviderScope` as overrides. The router and the client use `sessionStoreProvider`, never `appSessionStoreProvider`, so a session change does not rebuild them.

After annotation changes: `dart run build_runner build --delete-conflicting-outputs` in that app.

## Folder layout (`lib/`)

```
core/di  core/theme  core/l10n  core/routing  core/widgets  core/errors
data/repositories  data/services
domain/models  domain/use_cases
features/<name>/views  features/<name>/view_models  features/<name>/providers
```

Shared widgets live in `core/widgets`, not copied per screen. Feature widgets that are not reused stay in the feature folder.

## Navigation

`MaterialApp.router` + **typed** `go_router` (`go_router_builder`: `@TypedGoRoute` / `GoRouteData`). Navigate with typed routes, not raw path strings. Path params for entities are UUID strings. Auth `redirect` and role guards. No anonymous `Navigator.push` for app flows.

See `.claude/skills/sip-sync-mvvm-riverpod/SKILL.md`.
