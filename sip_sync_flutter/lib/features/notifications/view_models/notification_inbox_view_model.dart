import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/paging/list_paging.dart';
import '../../../data/repositories/live_feed.dart';
import '../../auth/view_models/auth_view_model.dart';
import 'notification_toasts.dart';

part 'notification_inbox_view_model.g.dart';

/// Alerts loaded so far, plus the unread count behind the bell.
///
/// [unread] counts every venue. The list can be one venue, this month, or
/// unread rows. [appliedBuildingId] is the venue the screen opened on.
class NotificationInboxState {
  const NotificationInboxState({
    required this.items,
    required this.total,
    required this.unread,
    this.loadingMore = false,
    this.markingAll = false,
    this.thisBuilding = false,
    this.currentMonth = false,
    this.unreadOnly = false,
    this.appliedBuildingId,
    this.filtering = false,
    this.moreErrorKey,
  });

  final List<AppNotificationView> items;
  final int total;
  final int unread;
  final bool loadingMore;
  final bool markingAll;
  final bool thisBuilding;
  final bool currentMonth;
  final bool unreadOnly;

  /// Venue the screen last focused. Null until that screen opens.
  final String? appliedBuildingId;

  /// A filter was just changed and [items] still belong to the previous one.
  final bool filtering;

  /// Why the next page did not load.
  final String? moreErrorKey;

  bool get hasMore => items.length < total;

  NotificationInboxState copyWith({
    List<AppNotificationView>? items,
    int? total,
    int? unread,
    bool? loadingMore,
    bool? markingAll,
    bool? thisBuilding,
    bool? currentMonth,
    bool? unreadOnly,
    String? appliedBuildingId,
    bool? filtering,
    String? moreErrorKey,
    bool clearMoreError = false,
  }) {
    return NotificationInboxState(
      items: items ?? this.items,
      total: total ?? this.total,
      unread: unread ?? this.unread,
      loadingMore: loadingMore ?? this.loadingMore,
      markingAll: markingAll ?? this.markingAll,
      thisBuilding: thisBuilding ?? this.thisBuilding,
      currentMonth: currentMonth ?? this.currentMonth,
      unreadOnly: unreadOnly ?? this.unreadOnly,
      appliedBuildingId: appliedBuildingId ?? this.appliedBuildingId,
      filtering: filtering ?? this.filtering,
      moreErrorKey: clearMoreError ? null : (moreErrorKey ?? this.moreErrorKey),
    );
  }
}

/// The signed-in customer's alerts. A live stream inserts new rows and
/// raises [NotificationInboxState.unread] for the badge.
@Riverpod(keepAlive: true)
class NotificationInbox extends _$NotificationInbox {
  UuidValue? _customerId;
  UuidValue? _buildingId;
  var _thisBuilding = false;
  var _currentMonth = false;
  var _unreadOnly = false;
  var _focused = false;

  /// Counts list loads, so a slow answer for an old filter is dropped.
  var _load = 0;

  @override
  Future<NotificationInboxState> build() async {
    final customerId = ref.watch(signedInCustomerIdProvider);
    if (customerId != _customerId) {
      // Kept on a retry: the notices screen asks for its venue only once.
      _customerId = customerId;
      _buildingId = null;
      _thisBuilding = false;
      _currentMonth = false;
      _unreadOnly = false;
      _focused = false;
    }
    if (customerId == null) {
      return const NotificationInboxState(items: [], total: 0, unread: 0);
    }
    final live = LiveFeed<AppNotificationView>(
      open: ref.read(notificationRepositoryProvider).watch,
      onEvent: _onLive,
      resync: _catchUp,
    );
    ref.onDispose(live.close);
    live.start();
    final unread = await ref.read(notificationRepositoryProvider).unreadCount();
    if (_focused && _buildingId != null) {
      final page = await _page(offset: 0);
      final freshUnread = await ref
          .read(notificationRepositoryProvider)
          .unreadCount();
      return _stamp(
        NotificationInboxState(
          items: page.items,
          total: page.total,
          unread: freshUnread,
        ),
      );
    }
    return NotificationInboxState(items: [], total: 0, unread: unread);
  }

  /// Opens the list on [id]: this venue, every month, read and unread.
  ///
  /// If the inbox is still loading the badge, that load applies this focus
  /// when it finishes so the two requests do not overwrite each other.
  Future<void> focusBuilding(UuidValue id) async {
    _buildingId = id;
    _thisBuilding = true;
    _currentMonth = false;
    _unreadOnly = false;
    _focused = true;
    if (state.isLoading) {
      return;
    }
    await refresh();
  }

  /// [value] keeps the focused venue. False shows every venue.
  Future<void> setThisBuilding(bool value) => _filter(thisBuilding: value);

  /// [value] limits the list to the current calendar month.
  Future<void> setCurrentMonth(bool value) => _filter(currentMonth: value);

  /// [value] hides alerts that were already opened.
  Future<void> setUnreadOnly(bool value) => _filter(unreadOnly: value);

  /// Moves the chips at once, then loads. A failure puts the old filter back,
  /// so the chips always match the list and can be tapped again.
  Future<void> _filter({
    bool? thisBuilding,
    bool? currentMonth,
    bool? unreadOnly,
  }) async {
    final before = (_thisBuilding, _currentMonth, _unreadOnly);
    final after = (
      thisBuilding ?? _thisBuilding,
      currentMonth ?? _currentMonth,
      unreadOnly ?? _unreadOnly,
    );
    if (before == after) {
      return;
    }
    void apply((bool, bool, bool) filter, {required bool filtering}) {
      _thisBuilding = filter.$1;
      _currentMonth = filter.$2;
      _unreadOnly = filter.$3;
      final current = state.asData?.value;
      if (current != null) {
        state = AsyncData(_stamp(current.copyWith(filtering: filtering)));
      }
    }

    apply(after, filtering: true);
    final load = _load + 1;
    try {
      await refresh();
    } catch (_) {
      if (load == _load) {
        apply(before, filtering: false);
      }
      rethrow;
    }
  }

  /// Reloads the first page and the badge. Keeps the live stream.
  Future<void> refresh() async {
    if (_customerId == null) {
      return;
    }
    final scope = ref;
    final load = ++_load;
    final page = await _page(offset: 0);
    final unread = await scope
        .read(notificationRepositoryProvider)
        .unreadCount();
    if (!scope.mounted || load != _load) {
      return;
    }
    state = AsyncData(
      _stamp(
        NotificationInboxState(
          items: page.items,
          total: page.total,
          unread: unread,
        ),
      ),
    );
  }

  /// Loads what arrived while the stream was down.
  Future<void> _catchUp() async {
    if (_focused) {
      await refresh();
      return;
    }
    final scope = ref;
    final unread = await ref.read(notificationRepositoryProvider).unreadCount();
    if (!scope.mounted || state.isLoading) {
      return;
    }
    final current =
        state.asData?.value ??
        const NotificationInboxState(items: [], total: 0, unread: 0);
    state = AsyncData(current.copyWith(unread: unread));
  }

  /// Appends the next page.
  Future<void> loadMore() async {
    final before = state.asData?.value;
    if (before == null ||
        before.loadingMore ||
        before.filtering ||
        !before.hasMore) {
      return;
    }
    final scope = ref;
    final load = _load;
    state = AsyncData(before.copyWith(loadingMore: true, clearMoreError: true));
    try {
      final page = await _page(offset: before.items.length);
      // Read again: a live alert may have arrived during the request.
      final current = scope.mounted ? state.asData?.value : null;
      if (current == null || load != _load) {
        return;
      }
      final seen = {for (final row in current.items) row.id};
      final added = [
        for (final row in page.items)
          if (!seen.contains(row.id)) row,
      ];
      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...added],
          // A page with nothing new is the end, whatever the count says.
          total: added.isEmpty ? current.items.length : page.total,
          loadingMore: false,
        ),
      );
    } catch (error) {
      final current = scope.mounted ? state.asData?.value : null;
      if (current == null || load != _load) {
        return;
      }
      state = AsyncData(
        current.copyWith(
          loadingMore: false,
          moreErrorKey: mapError(error).l10nKey,
        ),
      );
    }
  }

  /// Marks [id] read when it is still unread, then returns the row for navigation.
  Future<AppNotificationView?> markRead(UuidValue id) async {
    final scope = ref;
    final saved = await ref.read(notificationRepositoryProvider).markRead(id);
    final current = scope.mounted ? state.asData?.value : null;
    if (current == null) {
      return saved;
    }
    final listed = current.items.any((row) => row.id == id);
    // A toast can be for a row the list does not hold.
    final wasUnread =
        !listed || current.items.any((row) => row.id == id && !row.read);
    final hide = _unreadOnly && listed && wasUnread;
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
    return saved;
  }

  /// Marks unread rows in the current venue and month scope.
  Future<void> markAllRead() async {
    final current = state.asData?.value;
    if (current == null || current.markingAll) {
      return;
    }
    final scope = ref;
    state = AsyncData(current.copyWith(markingAll: true));
    try {
      final month = _monthBounds();
      await ref
          .read(notificationRepositoryProvider)
          .markAllRead(
            buildingId: _thisBuilding ? _buildingId : null,
            createdFrom: month?.$1,
            createdTo: month?.$2,
          );
      if (scope.mounted) {
        await refresh();
      }
    } finally {
      final latest = scope.mounted ? state.asData?.value : null;
      if (latest != null && latest.markingAll) {
        state = AsyncData(latest.copyWith(markingAll: false));
      }
    }
  }

  Future<AppNotificationPage> _page({required int offset}) {
    final month = _monthBounds();
    return ref
        .read(notificationRepositoryProvider)
        .list(
          buildingId: _thisBuilding ? _buildingId : null,
          createdFrom: month?.$1,
          createdTo: month?.$2,
          unreadOnly: _unreadOnly,
          limit: listPageSize,
          offset: offset,
        );
  }

  void _onLive(AppNotificationView view) {
    final current = state.asData?.value;
    if (current != null && current.items.any((row) => row.id == view.id)) {
      return;
    }
    ref.read(notificationToastsProvider.notifier).push(view);
    if (current == null) {
      return;
    }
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
    if (_thisBuilding &&
        _buildingId != null &&
        view.buildingId != _buildingId) {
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

  NotificationInboxState _stamp(NotificationInboxState value) {
    return value.copyWith(
      thisBuilding: _thisBuilding,
      currentMonth: _currentMonth,
      unreadOnly: _unreadOnly,
      appliedBuildingId: _buildingId?.uuid,
    );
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
