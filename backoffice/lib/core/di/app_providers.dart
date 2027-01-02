import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../data/repositories/admin_building_repository.dart';
import '../../data/repositories/pack_repository.dart';
import '../../data/repositories/platform_stats_repository.dart';
import '../../data/repositories/platform_directory_repository.dart';
import '../../data/repositories/super_admin_auth_repository.dart';
import 'app_session_store.dart';

part 'app_providers.g.dart';

/// The one session store for this run. It is loaded before the first frame and
/// passed in by [loadAppOverrides], and it never changes, so the router and
/// the client can hold on to it.
///
/// Widgets that must rebuild on sign-in or sign-out watch
/// [appSessionStoreProvider] instead.
@Riverpod(keepAlive: true)
AppSessionStore sessionStore(Ref ref) =>
    throw UnimplementedError('Overridden in loadAppOverrides.');

/// Serverpod client for this run, created in [loadAppOverrides].
@Riverpod(keepAlive: true)
Client client(Ref ref) =>
    throw UnimplementedError('Overridden in loadAppOverrides.');

@Riverpod(keepAlive: true)
SuperAdminAuthRepository superAdminAuthRepository(Ref ref) =>
    SuperAdminAuthRepository(
      ref.watch(clientProvider),
      ref.watch(sessionStoreProvider),
    );

@Riverpod(keepAlive: true)
AdminBuildingRepository adminBuildingRepository(Ref ref) =>
    AdminBuildingRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
PlatformDirectoryRepository platformDirectoryRepository(Ref ref) =>
    PlatformDirectoryRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
PackRepository packRepository(Ref ref) =>
    PackRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
PlatformStatsRepository platformStatsRepository(Ref ref) =>
    PlatformStatsRepository(ref.watch(clientProvider));

/// The session store, announced again each time the session changes.
@Riverpod(keepAlive: true)
AppSessionStore appSessionStore(Ref ref) {
  final store = ref.watch(sessionStoreProvider);
  // The store is always the same object, so rebuilding would compare equal and
  // tell nobody.
  void listener() => ref.notifyListeners();
  store.addListener(listener);
  ref.onDispose(() => store.removeListener(listener));
  return store;
}
