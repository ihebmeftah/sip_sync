// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The one session store for this run. It is loaded before the first frame and
/// passed in by [loadAppOverrides], and it never changes, so the router and
/// the client can hold on to it.
///
/// Widgets that must rebuild on sign-in or sign-out watch
/// [appSessionStoreProvider] instead.

@ProviderFor(sessionStore)
final sessionStoreProvider = SessionStoreProvider._();

/// The one session store for this run. It is loaded before the first frame and
/// passed in by [loadAppOverrides], and it never changes, so the router and
/// the client can hold on to it.
///
/// Widgets that must rebuild on sign-in or sign-out watch
/// [appSessionStoreProvider] instead.

final class SessionStoreProvider
    extends
        $FunctionalProvider<AppSessionStore, AppSessionStore, AppSessionStore>
    with $Provider<AppSessionStore> {
  /// The one session store for this run. It is loaded before the first frame and
  /// passed in by [loadAppOverrides], and it never changes, so the router and
  /// the client can hold on to it.
  ///
  /// Widgets that must rebuild on sign-in or sign-out watch
  /// [appSessionStoreProvider] instead.
  SessionStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionStoreHash();

  @$internal
  @override
  $ProviderElement<AppSessionStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppSessionStore create(Ref ref) {
    return sessionStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppSessionStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppSessionStore>(value),
    );
  }
}

String _$sessionStoreHash() => r'fa31b6bb4ab0dd54216b49f1e334558830e96514';

/// Serverpod client for this run, created in [loadAppOverrides].

@ProviderFor(client)
final clientProvider = ClientProvider._();

/// Serverpod client for this run, created in [loadAppOverrides].

final class ClientProvider extends $FunctionalProvider<Client, Client, Client>
    with $Provider<Client> {
  /// Serverpod client for this run, created in [loadAppOverrides].
  ClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientHash();

  @$internal
  @override
  $ProviderElement<Client> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Client create(Ref ref) {
    return client(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Client value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Client>(value),
    );
  }
}

String _$clientHash() => r'57c4e6d7c1e53f3aa40b0ed3ced9aa34c867cc72';

@ProviderFor(superAdminAuthRepository)
final superAdminAuthRepositoryProvider = SuperAdminAuthRepositoryProvider._();

final class SuperAdminAuthRepositoryProvider
    extends
        $FunctionalProvider<
          SuperAdminAuthRepository,
          SuperAdminAuthRepository,
          SuperAdminAuthRepository
        >
    with $Provider<SuperAdminAuthRepository> {
  SuperAdminAuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'superAdminAuthRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$superAdminAuthRepositoryHash();

  @$internal
  @override
  $ProviderElement<SuperAdminAuthRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SuperAdminAuthRepository create(Ref ref) {
    return superAdminAuthRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SuperAdminAuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SuperAdminAuthRepository>(value),
    );
  }
}

String _$superAdminAuthRepositoryHash() =>
    r'b8b3ec3ad0bdab06e83fe600f890b44bdecec327';

@ProviderFor(adminBuildingRepository)
final adminBuildingRepositoryProvider = AdminBuildingRepositoryProvider._();

final class AdminBuildingRepositoryProvider
    extends
        $FunctionalProvider<
          AdminBuildingRepository,
          AdminBuildingRepository,
          AdminBuildingRepository
        >
    with $Provider<AdminBuildingRepository> {
  AdminBuildingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminBuildingRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminBuildingRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminBuildingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminBuildingRepository create(Ref ref) {
    return adminBuildingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminBuildingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminBuildingRepository>(value),
    );
  }
}

String _$adminBuildingRepositoryHash() =>
    r'945dd138dfd7eacdb0029221a791c34259efa41d';

@ProviderFor(platformDirectoryRepository)
final platformDirectoryRepositoryProvider =
    PlatformDirectoryRepositoryProvider._();

final class PlatformDirectoryRepositoryProvider
    extends
        $FunctionalProvider<
          PlatformDirectoryRepository,
          PlatformDirectoryRepository,
          PlatformDirectoryRepository
        >
    with $Provider<PlatformDirectoryRepository> {
  PlatformDirectoryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'platformDirectoryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$platformDirectoryRepositoryHash();

  @$internal
  @override
  $ProviderElement<PlatformDirectoryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PlatformDirectoryRepository create(Ref ref) {
    return platformDirectoryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlatformDirectoryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlatformDirectoryRepository>(value),
    );
  }
}

String _$platformDirectoryRepositoryHash() =>
    r'7af7d511237eecbd76ffc08c2baff3a787c97c3a';

@ProviderFor(packRepository)
final packRepositoryProvider = PackRepositoryProvider._();

final class PackRepositoryProvider
    extends $FunctionalProvider<PackRepository, PackRepository, PackRepository>
    with $Provider<PackRepository> {
  PackRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'packRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$packRepositoryHash();

  @$internal
  @override
  $ProviderElement<PackRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PackRepository create(Ref ref) {
    return packRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PackRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PackRepository>(value),
    );
  }
}

String _$packRepositoryHash() => r'd9280be19c0c132a76dd89125e0dec3b92efec07';

@ProviderFor(platformStatsRepository)
final platformStatsRepositoryProvider = PlatformStatsRepositoryProvider._();

final class PlatformStatsRepositoryProvider
    extends
        $FunctionalProvider<
          PlatformStatsRepository,
          PlatformStatsRepository,
          PlatformStatsRepository
        >
    with $Provider<PlatformStatsRepository> {
  PlatformStatsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'platformStatsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$platformStatsRepositoryHash();

  @$internal
  @override
  $ProviderElement<PlatformStatsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PlatformStatsRepository create(Ref ref) {
    return platformStatsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlatformStatsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlatformStatsRepository>(value),
    );
  }
}

String _$platformStatsRepositoryHash() =>
    r'b025ea5def1eee804a8842eda7ed4c8f31333961';

/// The session store, announced again each time the session changes.

@ProviderFor(appSessionStore)
final appSessionStoreProvider = AppSessionStoreProvider._();

/// The session store, announced again each time the session changes.

final class AppSessionStoreProvider
    extends
        $FunctionalProvider<AppSessionStore, AppSessionStore, AppSessionStore>
    with $Provider<AppSessionStore> {
  /// The session store, announced again each time the session changes.
  AppSessionStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appSessionStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appSessionStoreHash();

  @$internal
  @override
  $ProviderElement<AppSessionStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppSessionStore create(Ref ref) {
    return appSessionStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppSessionStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppSessionStore>(value),
    );
  }
}

String _$appSessionStoreHash() => r'd595e9fd1b9682c777c230e082be18229d058bb5';
