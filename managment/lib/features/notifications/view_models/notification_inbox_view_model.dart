import 'dart:async';
import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/paging/list_paging.dart';
import '../../auth/view_models/auth_view_model.dart';
import 'notification_toasts.dart';

part 'notification_inbox_view_model.g.dart';

/// Alerts loaded for the signed-in owner or employee.
///
/// [unread] is the open venue only: the owner's current building, or the
/// building the employee works in. [appliedBuildingId] is that venue.
class NotificationInboxState {
  const NotificationInboxState({
    required this.items,
    required this.total,
    required this.unread,
    this.loadingMore = false,
    this.markingAll = false,
    this.currentMonth = false,
    this.unreadOnly = false,
    this.appliedBuildingId,
    this.moreFailed = false,
  });

  final List<AppNotificationView> items;
  final int total;
  final int unread;
  final bool loadingMore;
  final bool markingAll;
  final bool currentMonth;
  final bool unreadOnly;

  /// Venue the shell last focused. Null until a building is open.
  final String? appliedBuildingId;

  /// The next page did not load. The list offers it again instead of asking on
  /// every scroll.
  final bool moreFailed;

  bool get hasMore => items.length < total;

  NotificationInboxState copyWith({
    List<AppNotificationView>? items,
    int? total,
    int? unread,
    bool? loadingMore,
    bool? markingAll,
    bool? currentMonth,
    bool? unreadOnly,
    String? appliedBuildingId,
    bool? moreFailed,
  }) {
    return NotificationInboxState(
      items: items ?? this.items,
      total: total ?? this.total,
      unread: unread ?? this.unread,
      loadingMore: loadingMore ?? this.loadingMore,
      markingAll: markingAll ?? this.markingAll,
      currentMonth: currentMonth ?? this.currentMonth,
      unreadOnly: unreadOnly ?? this.unreadOnly,
      appliedBuildingId: appliedBuildingId ?? this.appliedBuildingId,
      moreFailed: moreFailed ?? this.moreFailed,
    );
  }
}

/// Badge count plus the list. A live stream inserts new rows.
@Riverpod(keepAlive: true)
class NotificationInbox extends _$NotificationInbox {
  StreamSubscription<AppNotificationView>? _live;
  UuidValue? _buildingId;
  var _currentMonth = false;
  var _unreadOnly = false;
  UuidValue? _actorId;

  /// Counts list loads, so a slow answer for the previous venue or filter does
  /// not replace the current one.
  var _run = 0;

  Timer? _reconnect;
  var _reconnects = 0;

  @override
  Future<NotificationInboxState> build() async {
    final actorId = ref.watch(signedInActorIdProvider);
    if (_actorId != null && _actorId != actorId) {
      _buildingId = null;
      _currentMonth = false;
      _unreadOnly = false;
    }
    _actorId = actorId;
    _run++;
    _reconnects = 0;
    ref.onDispose(_stopListening);
    if (!ref.read(sessionStoreProvider).isSignedIn) {
      return const NotificationInboxState(items: [], total: 0, unread: 0);
    }
    _listen();
    // The shell may move to another venue while this loads.
    while (_buildingId != null) {
      final id = _buildingId;
      final loaded = await _load();
      if (id == _buildingId) {
        return loaded;
      }
    }
    return const NotificationInboxState(items: [], total: 0, unread: 0);
  }

  /// Keeps the bell and the list on [id].
  ///
  /// Owners pass the venue they have open. Employees pass the building they
  /// work in. A load that is already running is awaited, so the two requests
  /// do not overwrite each other.
  Future<void> focusBuilding(UuidValue id) async {
    _buildingId = id;
    if (state.isLoading) {
      // That load may have started before this venue was known.
      try {
        await future;
      } catch (_) {
        // The check below tries once more and reports it.
      }
      if (!ref.mounted || _buildingId != id) {
        return;
      }
    }
    final applied = state.asData?.value.appliedBuildingId;
    if (!state.hasError && applied == id.uuid) {
      return;
    }
    await refresh();
  }

  /// [value] limits the list to the current calendar month.
  Future<void> setCurrentMonth(bool value) async {
    if (_currentMonth == value) {
      return;
    }
    _currentMonth = value;
    try {
      await refresh();
    } catch (_) {
      // The chip still shows the old value, so the next tap must work again.
      _currentMonth = !value;
      rethrow;
    }
  }

  /// [value] hides alerts that were already opened.
  Future<void> setUnreadOnly(bool value) async {
    if (_unreadOnly == value) {
      return;
    }
    _unreadOnly = value;
    try {
      await refresh();
    } catch (_) {
      _unreadOnly = !value;
      rethrow;
    }
  }

  /// Reloads the first page. A failure keeps the list on screen and is thrown.
  Future<void> refresh() async {
    if (!ref.read(sessionStoreProvider).isSignedIn) {
      return;
    }
    final run = ++_run;
    final NotificationInboxState loaded;
    try {
      loaded = await _load();
    } catch (_) {
      if (!ref.mounted || run != _run) {
        return;
      }
      rethrow;
    }
    if (ref.mounted && run == _run) {
      state = AsyncData(loaded);
    }
  }

  Future<NotificationInboxState> _load() async {
    final id = _buildingId;
    final currentMonth = _currentMonth;
    final unreadOnly = _unreadOnly;
    final page = await _page(offset: 0);
    // The badge counts every unread row of the venue, whatever the chips say.
    final unread = id == null
        ? 0
        : await ref
              .read(notificationRepositoryProvider)
              .unreadCount(buildingId: id);
    return NotificationInboxState(
      items: page.items,
      total: page.total,
      unread: unread,
      currentMonth: currentMonth,
      unreadOnly: unreadOnly,
      appliedBuildingId: id?.uuid,
    );
  }

  Future<void> loadMore() async {
    final before = state.asData?.value;
    if (before == null || before.loadingMore || !before.hasMore) {
      return;
    }
    final run = _run;
    state = AsyncData(before.copyWith(loadingMore: true, moreFailed: false));
    AppNotificationPage? page;
    try {
      page = await _page(offset: before.items.length);
    } catch (_) {
      // Reported by the row at the end of the list.
    }
    // Live alerts may have arrived meanwhile, so build on what is there now.
    final current = ref.mounted ? state.asData?.value : null;
    if (current == null || run != _run) {
      return;
    }
    if (page == null) {
      state = AsyncData(current.copyWith(loadingMore: false, moreFailed: true));
      return;
    }
    final seen = {for (final row in current.items) row.id};
    state = AsyncData(
      current.copyWith(
        items: [
          ...current.items,
          for (final row in page.items)
            if (!seen.contains(row.id)) row,
        ],
        total: page.total,
        loadingMore: false,
      ),
    );
  }

  Future<void> markRead(UuidValue id) async {
    final saved = await ref.read(notificationRepositoryProvider).markRead(id);
    final current = ref.mounted ? state.asData?.value : null;
    if (current == null) {
      return;
    }
    final wasUnread = current.items.any((row) => row.id == id && !row.read);
    final hide = _unreadOnly && wasUnread;
    state = AsyncData(
      current.copyWith(
        items: [
          for (final row in current.items)
            if (row.id != id) row else if (!hide) saved,
        ],
        total: hide && current.total > 0 ? current.total - 1 : current.total,
        unread: wasUnread && current.unread > 0
            ? current.unread - 1
            : current.unread,
      ),
    );
  }

  /// Marks unread rows in the open venue and the current month scope.
  Future<void> markAllRead() async {
    final current = state.asData?.value;
    final buildingId = _buildingId;
    if (current == null || current.markingAll || buildingId == null) {
      return;
    }
    state = AsyncData(current.copyWith(markingAll: true));
    try {
      final month = _monthBounds();
      await ref
          .read(notificationRepositoryProvider)
          .markAllRead(
            buildingId: buildingId,
            createdFrom: month?.$1,
            createdTo: month?.$2,
          );
      await refresh();
    } catch (_) {
      final now = ref.mounted ? state.asData?.value : null;
      if (now != null) {
        state = AsyncData(now.copyWith(markingAll: false));
      }
      rethrow;
    }
  }

  Future<AppNotificationPage> _page({required int offset}) {
    final month = _monthBounds();
    return ref
        .read(notificationRepositoryProvider)
        .list(
          buildingId: _buildingId,
          createdFrom: month?.$1,
          createdTo: month?.$2,
          unreadOnly: _unreadOnly,
          limit: listPageSize,
          offset: offset,
        );
  }

  void _listen() {
    _stopListening();
    final startedAt = DateTime.now();
    void lost() {
      if (_reconnect != null || !ref.mounted) {
        return;
      }
      if (DateTime.now().difference(startedAt) > const Duration(minutes: 1)) {
        _reconnects = 0;
      }
      final wait = Duration(seconds: min(60, 2 << min(_reconnects, 5)));
      _reconnects++;
      _reconnect = Timer(wait, () {
        _listen();
        unawaited(_catchUp());
      });
    }

    // A dropped connection ends the stream for good. Without a new one the bell
    // and the toasts stay silent until the app restarts.
    _live = ref
        .read(notificationRepositoryProvider)
        .watch()
        .listen(_onLive, onError: (_, _) => lost(), onDone: lost);
  }

  void _stopListening() {
    _reconnect?.cancel();
    _reconnect = null;
    final live = _live;
    _live = null;
    if (live != null) {
      unawaited(live.cancel().catchError((_) {}));
    }
  }

  /// Adds what was missed while the stream was down. Older pages stay.
  Future<void> _catchUp() async {
    final run = _run;
    if (_buildingId == null) {
      return;
    }
    try {
      final latest = await _load();
      final current = ref.mounted ? state.asData?.value : null;
      if (current == null || run != _run) {
        return;
      }
      final fresh = {for (final row in latest.items) row.id};
      state = AsyncData(
        latest.copyWith(
          items: [
            ...latest.items,
            if (current.items.length > listPageSize)
              for (final row in current.items)
                if (!fresh.contains(row.id)) row,
          ],
        ),
      );
    } catch (_) {
      // The next reconnect tries again. The list on screen stays as it is.
    }
  }

  void _onLive(AppNotificationView view) {
    final current = state.asData?.value;
    if (current == null ||
        _buildingId == null ||
        view.buildingId != _buildingId ||
        current.items.any((row) => row.id == view.id)) {
      return;
    }
    ref.read(notificationToastsProvider.notifier).push(view);
    final shown = _matches(view);
    state = AsyncData(
      current.copyWith(
        items: shown ? [view, ...current.items] : current.items,
        total: shown ? current.total + 1 : current.total,
        unread: view.read ? current.unread : current.unread + 1,
      ),
    );
  }

  bool _matches(AppNotificationView view) {
    if (_buildingId == null || view.buildingId != _buildingId) {
      return false;
    }
    if (_unreadOnly && view.read) {
      return false;
    }
    final month = _monthBounds();
    if (month != null) {
      final created = view.createdAt.toUtc();
      if (created.isBefore(month.$1) || !created.isBefore(month.$2)) {
        return false;
      }
    }
    return true;
  }

  (DateTime, DateTime)? _monthBounds() {
    if (!_currentMonth) {
      return null;
    }
    final now = DateTime.now();
    final from = DateTime(now.year, now.month);
    final to = DateTime(now.year, now.month + 1);
    return (from.toUtc(), to.toUtc());
  }
}
