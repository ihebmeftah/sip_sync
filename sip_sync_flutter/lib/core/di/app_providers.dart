import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../data/repositories/customer_auth_repository.dart';
import '../../data/repositories/customer_discovery_repository.dart';
import '../../data/repositories/customer_order_repository.dart';
import '../../data/repositories/customer_reservation_repository.dart';
import '../../data/repositories/notification_repository.dart';
import 'app_session_store.dart';
import 'onboarding_store.dart';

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

/// Whether the customer finished onboarding. Loaded before the first frame.
@Riverpod(keepAlive: true)
OnboardingStore onboardingStore(Ref ref) =>
    throw UnimplementedError('Overridden in loadAppOverrides.');

/// Serverpod client for this run, created in [loadAppOverrides].
@Riverpod(keepAlive: true)
Client client(Ref ref) =>
    throw UnimplementedError('Overridden in loadAppOverrides.');

@Riverpod(keepAlive: true)
CustomerAuthRepository customerAuthRepository(Ref ref) =>
    CustomerAuthRepository(
      ref.watch(clientProvider),
      ref.watch(sessionStoreProvider),
    );

@Riverpod(keepAlive: true)
CustomerDiscoveryRepository customerDiscoveryRepository(Ref ref) =>
    CustomerDiscoveryRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
CustomerOrderRepository customerOrderRepository(Ref ref) =>
    CustomerOrderRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
CustomerReservationRepository customerReservationRepository(Ref ref) =>
    CustomerReservationRepository(ref.watch(clientProvider));

@Riverpod(keepAlive: true)
NotificationRepository notificationRepository(Ref ref) =>
    NotificationRepository(ref.watch(clientProvider));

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
