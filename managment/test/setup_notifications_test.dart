import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:managment/core/di/app_providers.dart';
import 'package:managment/core/di/app_session_store.dart';
import 'package:managment/data/repositories/notification_repository.dart';
import 'package:managment/features/auth/view_models/auth_view_model.dart';
import 'package:managment/features/notifications/view_models/notification_inbox_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import 'setup_support.dart';

AppNotificationView _alert(int number) => AppNotificationView(
  id: uuid('00000000-0000-7000-8000-0000000001${10 + number}'),
  buildingId: uuid(venueA),
  venueName: 'Cafe A',
  subjectId: uuid(staffId),
  kind: AppNotificationKind.order,
  read: false,
  createdAt: DateTime.utc(2026),
);

class _FakeNotifications implements NotificationRepository {
  List<AppNotificationView> rows = [_alert(1)];
  var fails = false;
  final streams = <StreamController<AppNotificationView>>[];

  @override
  Future<AppNotificationPage> list({
    UuidValue? buildingId,
    DateTime? createdFrom,
    DateTime? createdTo,
    bool? unreadOnly,
    int? limit,
    int? offset,
  }) async {
    if (fails) throw const ServerpodClientNetworkException('offline');
    return AppNotificationPage(
      items: rows,
      total: rows.length,
      limit: 20,
      offset: 0,
    );
  }

  @override
  Future<int> unreadCount({UuidValue? buildingId}) async => rows.length;

  @override
  Stream<AppNotificationView> watch() {
    final stream = StreamController<AppNotificationView>();
    streams.add(stream);
    return stream.stream;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _FakeNotifications repository;
  late AppSessionStore store;
  late ProviderContainer container;

  Future<void> open(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({'sip_mgmt_token': 'token'});
    repository = _FakeNotifications();
    store = AppSessionStore();
    await store.load();
    store.owner = owner;
    container = ProviderContainer(
      overrides: [
        sessionStoreProvider.overrideWithValue(store),
        notificationRepositoryProvider.overrideWithValue(repository),
      ],
    );
    container.listen(notificationInboxProvider, (_, _) {});
    await container
        .read(notificationInboxProvider.notifier)
        .focusBuilding(uuid(venueA));
    await tester.pump(const Duration(seconds: 1));
  }

  NotificationInboxState inbox() =>
      container.read(notificationInboxProvider).requireValue;

  testWidgets('a dropped live connection is opened again and misses nothing', (
    tester,
  ) async {
    await open(tester);
    expect(inbox().unread, 1);
    repository.rows = [_alert(2), _alert(1)];
    repository.streams.single.addError(
      const ServerpodClientNetworkException('dropped'),
    );
    unawaited(repository.streams.single.close());
    await tester.pump(const Duration(seconds: 5));
    expect(repository.streams, hasLength(2));
    expect(inbox().unread, 2);

    repository.streams.last.add(_alert(3));
    await tester.pump();
    expect(inbox().items, hasLength(3));
    container.dispose();
  });

  testWidgets('a filter that failed can be tapped again', (tester) async {
    await open(tester);
    final notifier = container.read(notificationInboxProvider.notifier);
    repository.fails = true;
    await expectLater(notifier.setUnreadOnly(true), throwsA(anything));
    await tester.pump();
    expect(inbox().items, hasLength(1), reason: 'the list stays');

    repository.fails = false;
    unawaited(notifier.setUnreadOnly(true));
    await tester.pump();
    expect(inbox().unreadOnly, isTrue);
    container.dispose();
  });

  testWidgets('the next account does not see the previous one\'s alerts', (
    tester,
  ) async {
    await open(tester);
    expect(inbox().items, isNotEmpty);
    store.owner = null;
    container.invalidate(signedInActorIdProvider);
    await tester.pump(const Duration(seconds: 1));
    expect(inbox().items, isEmpty);
    expect(inbox().unread, 0);
    container.dispose();
  });
}
