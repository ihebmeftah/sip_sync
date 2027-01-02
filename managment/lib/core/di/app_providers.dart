import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../data/repositories/article_composition_repository.dart';
import '../../data/repositories/building_repository.dart';
import '../../data/repositories/cash_register_repository.dart';
import '../../data/repositories/dashboard_repository.dart';
import '../../data/repositories/employee_access_repository.dart';
import '../../data/repositories/employee_repository.dart';
import '../../data/repositories/ingredient_repository.dart';
import '../../data/repositories/menu_article_repository.dart';
import '../../data/repositories/menu_category_repository.dart';
import '../../data/repositories/order_repository.dart';
import '../../data/repositories/owner_auth_repository.dart';
import '../../data/repositories/pack_repository.dart';
import '../../data/repositories/notification_repository.dart';
import '../../data/repositories/reservation_repository.dart';
import '../../data/repositories/venue_table_repository.dart';
import 'app_session_store.dart';
import 'building_session.dart';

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

/// The venue the owner or employee is working in. Widgets watch
/// [buildingSelectionProvider]; this is for changing the selection.
@Riverpod(keepAlive: true)
BuildingSession buildingSession(Ref ref) {
  final session = BuildingSession();
  ref.onDispose(session.dispose);
  return session;
}

/// Serverpod client for this run, created in [loadAppOverrides].
@Riverpod(keepAlive: true)
Client client(Ref ref) =>
    throw UnimplementedError('Overridden in loadAppOverrides.');

@Riverpod(keepAlive: true)
OwnerAuthRepository ownerAuthRepository(Ref ref) => OwnerAuthRepository(
  ref.watch(clientProvider),
  ref.watch(sessionStoreProvider),
);

@Riverpod(keepAlive: true)
BuildingRepository buildingRepository(Ref ref) =>
    BuildingRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
DashboardRepository dashboardRepository(Ref ref) =>
    DashboardRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
CashRegisterRepository cashRegisterRepository(Ref ref) =>
    CashRegisterRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
EmployeeRepository employeeRepository(Ref ref) =>
    EmployeeRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
EmployeeAccessRepository employeeAccessRepository(Ref ref) =>
    EmployeeAccessRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
VenueTableRepository venueTableRepository(Ref ref) =>
    VenueTableRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
MenuCategoryRepository menuCategoryRepository(Ref ref) =>
    MenuCategoryRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
MenuArticleRepository menuArticleRepository(Ref ref) =>
    MenuArticleRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
IngredientRepository ingredientRepository(Ref ref) =>
    IngredientRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
ArticleCompositionRepository articleCompositionRepository(Ref ref) =>
    ArticleCompositionRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
OrderRepository orderRepository(Ref ref) =>
    OrderRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
PackRepository packRepository(Ref ref) =>
    PackRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
ReservationRepository reservationRepository(Ref ref) =>
    ReservationRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
NotificationRepository notificationRepository(Ref ref) =>
    NotificationRepository(ref.watch(clientProvider));

/// Enabled public plans. The owner compares them; support still changes the venue.
@riverpod
Future<List<PackPublicView>> publicPacks(Ref ref) {
  return ref.watch(packRepositoryProvider).listPublic();
}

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

@Riverpod(keepAlive: true)
class BuildingSelection extends _$BuildingSelection {
  @override
  BuildingView? build() {
    final session = ref.watch(buildingSessionProvider);
    void onChange() => state = session.selected;
    session.addListener(onChange);
    ref.onDispose(() => session.removeListener(onChange));
    return session.selected;
  }
}
