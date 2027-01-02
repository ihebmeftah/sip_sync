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

/// Whether the customer finished onboarding. Loaded before the first frame.

@ProviderFor(onboardingStore)
final onboardingStoreProvider = OnboardingStoreProvider._();

/// Whether the customer finished onboarding. Loaded before the first frame.

final class OnboardingStoreProvider
    extends
        $FunctionalProvider<OnboardingStore, OnboardingStore, OnboardingStore>
    with $Provider<OnboardingStore> {
  /// Whether the customer finished onboarding. Loaded before the first frame.
  OnboardingStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onboardingStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onboardingStoreHash();

  @$internal
  @override
  $ProviderElement<OnboardingStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OnboardingStore create(Ref ref) {
    return onboardingStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OnboardingStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OnboardingStore>(value),
    );
  }
}

String _$onboardingStoreHash() => r'7a374c12fad695046f7395435ec301d0ef572017';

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

@ProviderFor(customerAuthRepository)
final customerAuthRepositoryProvider = CustomerAuthRepositoryProvider._();

final class CustomerAuthRepositoryProvider
    extends
        $FunctionalProvider<
          CustomerAuthRepository,
          CustomerAuthRepository,
          CustomerAuthRepository
        >
    with $Provider<CustomerAuthRepository> {
  CustomerAuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerAuthRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerAuthRepositoryHash();

  @$internal
  @override
  $ProviderElement<CustomerAuthRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CustomerAuthRepository create(Ref ref) {
    return customerAuthRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomerAuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomerAuthRepository>(value),
    );
  }
}

String _$customerAuthRepositoryHash() =>
    r'800083715b5ae32b3dea88a6dd87ba69101dbc9c';

@ProviderFor(customerDiscoveryRepository)
final customerDiscoveryRepositoryProvider =
    CustomerDiscoveryRepositoryProvider._();

final class CustomerDiscoveryRepositoryProvider
    extends
        $FunctionalProvider<
          CustomerDiscoveryRepository,
          CustomerDiscoveryRepository,
          CustomerDiscoveryRepository
        >
    with $Provider<CustomerDiscoveryRepository> {
  CustomerDiscoveryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerDiscoveryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerDiscoveryRepositoryHash();

  @$internal
  @override
  $ProviderElement<CustomerDiscoveryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CustomerDiscoveryRepository create(Ref ref) {
    return customerDiscoveryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomerDiscoveryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomerDiscoveryRepository>(value),
    );
  }
}

String _$customerDiscoveryRepositoryHash() =>
    r'ed1e0535721b6653616357ae4fd956cd75d93b80';

@ProviderFor(customerOrderRepository)
final customerOrderRepositoryProvider = CustomerOrderRepositoryProvider._();

final class CustomerOrderRepositoryProvider
    extends
        $FunctionalProvider<
          CustomerOrderRepository,
          CustomerOrderRepository,
          CustomerOrderRepository
        >
    with $Provider<CustomerOrderRepository> {
  CustomerOrderRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerOrderRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerOrderRepositoryHash();

  @$internal
  @override
  $ProviderElement<CustomerOrderRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CustomerOrderRepository create(Ref ref) {
    return customerOrderRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomerOrderRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomerOrderRepository>(value),
    );
  }
}

String _$customerOrderRepositoryHash() =>
    r'03d5f9ed6180e9cd2f6c49938487fa33fbc1db97';

@ProviderFor(customerReservationRepository)
final customerReservationRepositoryProvider =
    CustomerReservationRepositoryProvider._();

final class CustomerReservationRepositoryProvider
    extends
        $FunctionalProvider<
          CustomerReservationRepository,
          CustomerReservationRepository,
          CustomerReservationRepository
        >
    with $Provider<CustomerReservationRepository> {
  CustomerReservationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerReservationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerReservationRepositoryHash();

  @$internal
  @override
  $ProviderElement<CustomerReservationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CustomerReservationRepository create(Ref ref) {
    return customerReservationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomerReservationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomerReservationRepository>(
        value,
      ),
    );
  }
}

String _$customerReservationRepositoryHash() =>
    r'c0114662f2384ec79ebb49b7f8d2d8c6511e3293';

@ProviderFor(notificationRepository)
final notificationRepositoryProvider = NotificationRepositoryProvider._();

final class NotificationRepositoryProvider
    extends
        $FunctionalProvider<
          NotificationRepository,
          NotificationRepository,
          NotificationRepository
        >
    with $Provider<NotificationRepository> {
  NotificationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationRepositoryHash();

  @$internal
  @override
  $ProviderElement<NotificationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationRepository create(Ref ref) {
    return notificationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationRepository>(value),
    );
  }
}

String _$notificationRepositoryHash() =>
    r'35892f3e3d8d5ddb3891b1cd795bc4078b1daffe';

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
