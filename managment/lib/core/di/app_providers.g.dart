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

/// The venue the owner or employee is working in. Widgets watch
/// [buildingSelectionProvider]; this is for changing the selection.

@ProviderFor(buildingSession)
final buildingSessionProvider = BuildingSessionProvider._();

/// The venue the owner or employee is working in. Widgets watch
/// [buildingSelectionProvider]; this is for changing the selection.

final class BuildingSessionProvider
    extends
        $FunctionalProvider<BuildingSession, BuildingSession, BuildingSession>
    with $Provider<BuildingSession> {
  /// The venue the owner or employee is working in. Widgets watch
  /// [buildingSelectionProvider]; this is for changing the selection.
  BuildingSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buildingSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buildingSessionHash();

  @$internal
  @override
  $ProviderElement<BuildingSession> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BuildingSession create(Ref ref) {
    return buildingSession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuildingSession value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuildingSession>(value),
    );
  }
}

String _$buildingSessionHash() => r'e5d3bc8029759a70737830531f868d754a35692f';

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

@ProviderFor(ownerAuthRepository)
final ownerAuthRepositoryProvider = OwnerAuthRepositoryProvider._();

final class OwnerAuthRepositoryProvider
    extends
        $FunctionalProvider<
          OwnerAuthRepository,
          OwnerAuthRepository,
          OwnerAuthRepository
        >
    with $Provider<OwnerAuthRepository> {
  OwnerAuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownerAuthRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownerAuthRepositoryHash();

  @$internal
  @override
  $ProviderElement<OwnerAuthRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OwnerAuthRepository create(Ref ref) {
    return ownerAuthRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnerAuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnerAuthRepository>(value),
    );
  }
}

String _$ownerAuthRepositoryHash() =>
    r'fb28df66fe8f20097b44982f4478dee742ba16b6';

@ProviderFor(buildingRepository)
final buildingRepositoryProvider = BuildingRepositoryProvider._();

final class BuildingRepositoryProvider
    extends
        $FunctionalProvider<
          BuildingRepository,
          BuildingRepository,
          BuildingRepository
        >
    with $Provider<BuildingRepository> {
  BuildingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buildingRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buildingRepositoryHash();

  @$internal
  @override
  $ProviderElement<BuildingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BuildingRepository create(Ref ref) {
    return buildingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuildingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuildingRepository>(value),
    );
  }
}

String _$buildingRepositoryHash() =>
    r'847431671559f96583e1ad812a095ef461bb89f6';

@ProviderFor(dashboardRepository)
final dashboardRepositoryProvider = DashboardRepositoryProvider._();

final class DashboardRepositoryProvider
    extends
        $FunctionalProvider<
          DashboardRepository,
          DashboardRepository,
          DashboardRepository
        >
    with $Provider<DashboardRepository> {
  DashboardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardRepositoryHash();

  @$internal
  @override
  $ProviderElement<DashboardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DashboardRepository create(Ref ref) {
    return dashboardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DashboardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DashboardRepository>(value),
    );
  }
}

String _$dashboardRepositoryHash() =>
    r'f1170088dd520c6948b7ddb916534b5c3c3386e7';

@ProviderFor(cashRegisterRepository)
final cashRegisterRepositoryProvider = CashRegisterRepositoryProvider._();

final class CashRegisterRepositoryProvider
    extends
        $FunctionalProvider<
          CashRegisterRepository,
          CashRegisterRepository,
          CashRegisterRepository
        >
    with $Provider<CashRegisterRepository> {
  CashRegisterRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cashRegisterRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cashRegisterRepositoryHash();

  @$internal
  @override
  $ProviderElement<CashRegisterRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CashRegisterRepository create(Ref ref) {
    return cashRegisterRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CashRegisterRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CashRegisterRepository>(value),
    );
  }
}

String _$cashRegisterRepositoryHash() =>
    r'10bb8a28d0447629ff5ce58eb1ac39833bb3aa34';

@ProviderFor(employeeRepository)
final employeeRepositoryProvider = EmployeeRepositoryProvider._();

final class EmployeeRepositoryProvider
    extends
        $FunctionalProvider<
          EmployeeRepository,
          EmployeeRepository,
          EmployeeRepository
        >
    with $Provider<EmployeeRepository> {
  EmployeeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'employeeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$employeeRepositoryHash();

  @$internal
  @override
  $ProviderElement<EmployeeRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EmployeeRepository create(Ref ref) {
    return employeeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EmployeeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EmployeeRepository>(value),
    );
  }
}

String _$employeeRepositoryHash() =>
    r'4f2f65b6bf07682f1f8bc0e86ce29a5af1727553';

@ProviderFor(employeeAccessRepository)
final employeeAccessRepositoryProvider = EmployeeAccessRepositoryProvider._();

final class EmployeeAccessRepositoryProvider
    extends
        $FunctionalProvider<
          EmployeeAccessRepository,
          EmployeeAccessRepository,
          EmployeeAccessRepository
        >
    with $Provider<EmployeeAccessRepository> {
  EmployeeAccessRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'employeeAccessRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$employeeAccessRepositoryHash();

  @$internal
  @override
  $ProviderElement<EmployeeAccessRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EmployeeAccessRepository create(Ref ref) {
    return employeeAccessRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EmployeeAccessRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EmployeeAccessRepository>(value),
    );
  }
}

String _$employeeAccessRepositoryHash() =>
    r'31b00a4b2c9eaddf8283eba3a71f24c3babb97d7';

@ProviderFor(venueTableRepository)
final venueTableRepositoryProvider = VenueTableRepositoryProvider._();

final class VenueTableRepositoryProvider
    extends
        $FunctionalProvider<
          VenueTableRepository,
          VenueTableRepository,
          VenueTableRepository
        >
    with $Provider<VenueTableRepository> {
  VenueTableRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'venueTableRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$venueTableRepositoryHash();

  @$internal
  @override
  $ProviderElement<VenueTableRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VenueTableRepository create(Ref ref) {
    return venueTableRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VenueTableRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VenueTableRepository>(value),
    );
  }
}

String _$venueTableRepositoryHash() =>
    r'507042233ffcfc78889fdd02b1569309f8f87155';

@ProviderFor(menuCategoryRepository)
final menuCategoryRepositoryProvider = MenuCategoryRepositoryProvider._();

final class MenuCategoryRepositoryProvider
    extends
        $FunctionalProvider<
          MenuCategoryRepository,
          MenuCategoryRepository,
          MenuCategoryRepository
        >
    with $Provider<MenuCategoryRepository> {
  MenuCategoryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'menuCategoryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$menuCategoryRepositoryHash();

  @$internal
  @override
  $ProviderElement<MenuCategoryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MenuCategoryRepository create(Ref ref) {
    return menuCategoryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MenuCategoryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MenuCategoryRepository>(value),
    );
  }
}

String _$menuCategoryRepositoryHash() =>
    r'95d6e70a4b8cd8523a2507ac894f82a3fad7a3ad';

@ProviderFor(menuArticleRepository)
final menuArticleRepositoryProvider = MenuArticleRepositoryProvider._();

final class MenuArticleRepositoryProvider
    extends
        $FunctionalProvider<
          MenuArticleRepository,
          MenuArticleRepository,
          MenuArticleRepository
        >
    with $Provider<MenuArticleRepository> {
  MenuArticleRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'menuArticleRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$menuArticleRepositoryHash();

  @$internal
  @override
  $ProviderElement<MenuArticleRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MenuArticleRepository create(Ref ref) {
    return menuArticleRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MenuArticleRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MenuArticleRepository>(value),
    );
  }
}

String _$menuArticleRepositoryHash() =>
    r'4bad42bcac5e1e28d08188322a7f3ce32b606b39';

@ProviderFor(ingredientRepository)
final ingredientRepositoryProvider = IngredientRepositoryProvider._();

final class IngredientRepositoryProvider
    extends
        $FunctionalProvider<
          IngredientRepository,
          IngredientRepository,
          IngredientRepository
        >
    with $Provider<IngredientRepository> {
  IngredientRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ingredientRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ingredientRepositoryHash();

  @$internal
  @override
  $ProviderElement<IngredientRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IngredientRepository create(Ref ref) {
    return ingredientRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IngredientRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IngredientRepository>(value),
    );
  }
}

String _$ingredientRepositoryHash() =>
    r'74007ecb40e894738a35f83bef7f65f550e72276';

@ProviderFor(articleCompositionRepository)
final articleCompositionRepositoryProvider =
    ArticleCompositionRepositoryProvider._();

final class ArticleCompositionRepositoryProvider
    extends
        $FunctionalProvider<
          ArticleCompositionRepository,
          ArticleCompositionRepository,
          ArticleCompositionRepository
        >
    with $Provider<ArticleCompositionRepository> {
  ArticleCompositionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'articleCompositionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$articleCompositionRepositoryHash();

  @$internal
  @override
  $ProviderElement<ArticleCompositionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ArticleCompositionRepository create(Ref ref) {
    return articleCompositionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ArticleCompositionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ArticleCompositionRepository>(value),
    );
  }
}

String _$articleCompositionRepositoryHash() =>
    r'7a2dbdef0c3dc97dfbabfe8c5f8ce8e328faa704';

@ProviderFor(orderRepository)
final orderRepositoryProvider = OrderRepositoryProvider._();

final class OrderRepositoryProvider
    extends
        $FunctionalProvider<OrderRepository, OrderRepository, OrderRepository>
    with $Provider<OrderRepository> {
  OrderRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'orderRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orderRepositoryHash();

  @$internal
  @override
  $ProviderElement<OrderRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OrderRepository create(Ref ref) {
    return orderRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrderRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrderRepository>(value),
    );
  }
}

String _$orderRepositoryHash() => r'014a7307c5fe5e05e461ae050a5cbdc391017702';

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

@ProviderFor(reservationRepository)
final reservationRepositoryProvider = ReservationRepositoryProvider._();

final class ReservationRepositoryProvider
    extends
        $FunctionalProvider<
          ReservationRepository,
          ReservationRepository,
          ReservationRepository
        >
    with $Provider<ReservationRepository> {
  ReservationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reservationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reservationRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReservationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReservationRepository create(Ref ref) {
    return reservationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReservationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReservationRepository>(value),
    );
  }
}

String _$reservationRepositoryHash() =>
    r'57535911d7f552776af18bff320b173f7caef15d';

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

/// Enabled public plans. The owner compares them; support still changes the venue.

@ProviderFor(publicPacks)
final publicPacksProvider = PublicPacksProvider._();

/// Enabled public plans. The owner compares them; support still changes the venue.

final class PublicPacksProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PackPublicView>>,
          List<PackPublicView>,
          FutureOr<List<PackPublicView>>
        >
    with
        $FutureModifier<List<PackPublicView>>,
        $FutureProvider<List<PackPublicView>> {
  /// Enabled public plans. The owner compares them; support still changes the venue.
  PublicPacksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'publicPacksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$publicPacksHash();

  @$internal
  @override
  $FutureProviderElement<List<PackPublicView>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PackPublicView>> create(Ref ref) {
    return publicPacks(ref);
  }
}

String _$publicPacksHash() => r'd45cabd355a19fee5aa456bd7d7fa5d853bd7b57';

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

@ProviderFor(BuildingSelection)
final buildingSelectionProvider = BuildingSelectionProvider._();

final class BuildingSelectionProvider
    extends $NotifierProvider<BuildingSelection, BuildingView?> {
  BuildingSelectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buildingSelectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buildingSelectionHash();

  @$internal
  @override
  BuildingSelection create() => BuildingSelection();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuildingView? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuildingView?>(value),
    );
  }
}

String _$buildingSelectionHash() => r'a4d3925e68f35c93f8ae404b8d2bfc6c8fc35e77';

abstract class _$BuildingSelection extends $Notifier<BuildingView?> {
  BuildingView? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BuildingView?, BuildingView?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BuildingView?, BuildingView?>,
              BuildingView?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
