import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/paging/list_paging.dart';
import '../../dashboard/view_models/dashboard_view_model.dart';
import '../../orders/view_models/order_kitchen_board_view_model.dart';
import '../../orders/view_models/orders_view_model.dart';

part 'cash_register_view_model.g.dart';

/// The open shift, when the venue requires one.
///
/// Null when the switch is off or the drawer is shut. Orders and the
/// dashboard watch this so a pull, or an open on this device, retargets them.
@riverpod
Future<CashRegisterSessionView?> openCashRegister(
  Ref ref,
  String buildingId,
) async {
  if (buildingId.isEmpty) {
    return null;
  }
  final building = ref.watch(buildingSelectionProvider);
  if (building == null ||
      building.id.uuid != buildingId ||
      !building.cashRegisterEnabled) {
    return null;
  }
  return ref.watch(cashRegisterRepositoryProvider).current(building.id);
}

/// One page of shifts plus the one that is in progress.
class CashRegisterScreenState {
  const CashRegisterScreenState({
    required this.current,
    required this.history,
    required this.total,
    this.historyDay,
    this.loadingMore = false,
    this.moreErrorKey,
  });

  final CashRegisterSessionView? current;
  final List<CashRegisterSessionView> history;
  final int total;

  /// Local calendar day the history list is limited to. Null lists every shift.
  final DateTime? historyDay;
  final bool loadingMore;

  /// Why the next page is missing. The shifts already loaded stay.
  final String? moreErrorKey;

  bool get hasMore => history.length < total;

  CashRegisterScreenState copyWith({
    CashRegisterSessionView? current,
    List<CashRegisterSessionView>? history,
    int? total,
    bool? loadingMore,
    String? moreErrorKey,
    bool clearCurrent = false,
  }) {
    return CashRegisterScreenState(
      current: clearCurrent ? null : (current ?? this.current),
      history: history ?? this.history,
      total: total ?? this.total,
      historyDay: historyDay,
      loadingMore: loadingMore ?? this.loadingMore,
      moreErrorKey: moreErrorKey,
    );
  }
}

/// Open, close, and history for the venue register.
@riverpod
class CashRegisterViewModel extends _$CashRegisterViewModel {
  /// Grows with each load, so a slow answer for another day is dropped.
  var _request = 0;

  @override
  Future<CashRegisterScreenState> build(String buildingId) {
    _request++;
    return _load(buildingId);
  }

  Future<void> refresh() => _reload(state.value?.historyDay);

  /// Limits history to shifts that started on [day]. Null lists every shift.
  Future<void> setHistoryDay(DateTime? day) {
    state = const AsyncLoading();
    return _reload(day == null ? null : DateTime(day.year, day.month, day.day));
  }

  /// A failure keeps the page on screen, with the day it belongs to.
  Future<void> _reload(DateTime? day) async {
    final request = ++_request;
    if (!state.hasValue) {
      state = const AsyncLoading();
    }
    final next = await AsyncValue.guard(
      () => _load(buildingId, historyDay: day),
    );
    if (request == _request && ref.mounted) {
      state = next;
    }
  }

  Future<void> open({double? startCash}) => _change(
    () => ref
        .read(cashRegisterRepositoryProvider)
        .open(UuidValue.fromString(buildingId), startCash: startCash),
  );

  Future<void> close(UuidValue id, {double? endCash}) => _change(
    () => ref.read(cashRegisterRepositoryProvider).close(id, endCash: endCash),
  );

  /// Owner-only correction of the counted drawer.
  Future<void> correct(UuidValue id, {double? startCash, double? endCash}) =>
      _change(
        () => ref
            .read(cashRegisterRepositoryProvider)
            .correct(id, startCash: startCash, endCash: endCash),
      );

  Future<void> _change(Future<CashRegisterSessionView> Function() send) async {
    // Held until done. Leaving the screen mid-request would otherwise skip the
    // steps below, and orders would go on as if the register had not changed.
    final link = ref.keepAlive();
    try {
      final CashRegisterSessionView saved;
      try {
        saved = await send();
      } on CashRegisterException {
        // Opened or closed on another device: show what is true now.
        unawaited(refresh());
        rethrow;
      }
      _apply(saved);
      _retarget();
      // Saved already, so a failed reload must not read as a failed save.
      await refresh();
    } finally {
      link.close();
    }
  }

  /// Puts the answer on screen at once, even when the reload then fails.
  void _apply(CashRegisterSessionView saved) {
    final page = state.value;
    if (page == null) {
      return;
    }
    final isOpen = saved.status != CashRegisterStatus.closed;
    final known = page.history.any((row) => row.id == saved.id);
    state = AsyncData(
      page.copyWith(
        current: isOpen ? saved : null,
        clearCurrent: !isOpen && page.current?.id == saved.id,
        history: [
          if (!known && page.historyDay == null) saved,
          for (final row in page.history) row.id == saved.id ? saved : row,
        ],
      ),
    );
  }

  /// Orders, the board and the dashboard all follow the open shift.
  void _retarget() {
    ref.invalidate(openCashRegisterProvider(buildingId));
    ref.invalidate(orderKitchenBoardProvider(buildingId));
    ref.invalidate(ordersViewModelProvider(buildingId));
    ref.invalidate(dashboardViewModelProvider(buildingId));
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (state.isLoading ||
        current == null ||
        current.loadingMore ||
        !current.hasMore) {
      return;
    }
    final request = _request;
    state = AsyncData(current.copyWith(loadingMore: true));
    final bounds = _dayBounds(current.historyDay);
    final next = await AsyncValue.guard(
      () => ref
          .read(cashRegisterRepositoryProvider)
          .list(
            UuidValue.fromString(buildingId),
            openedFrom: bounds?.from,
            openedTo: bounds?.to,
            limit: listPageSize,
            offset: current.history.length,
          ),
    );
    if (request != _request || !ref.mounted) {
      return;
    }
    final page = next.value;
    if (page == null) {
      state = AsyncData(
        current.copyWith(
          loadingMore: false,
          moreErrorKey: mapError(next.error!).l10nKey,
        ),
      );
      return;
    }
    final seen = {for (final row in current.history) row.id};
    state = AsyncData(
      current.copyWith(
        history: [
          ...current.history,
          for (final row in page.items)
            if (!seen.contains(row.id)) row,
        ],
        total: page.total,
        loadingMore: false,
      ),
    );
  }

  Future<CashRegisterScreenState> _load(
    String buildingId, {
    DateTime? historyDay,
  }) async {
    if (buildingId.isEmpty) {
      return CashRegisterScreenState(
        current: null,
        history: const [],
        total: 0,
        historyDay: historyDay,
      );
    }
    final id = UuidValue.fromString(buildingId);
    final repo = ref.read(cashRegisterRepositoryProvider);
    final bounds = _dayBounds(historyDay);
    final current = await repo.current(id);
    final page = await repo.list(
      id,
      openedFrom: bounds?.from,
      openedTo: bounds?.to,
      limit: listPageSize,
      offset: 0,
    );
    return CashRegisterScreenState(
      current: current,
      history: page.items,
      total: page.total,
      historyDay: historyDay,
    );
  }
}

({DateTime from, DateTime to})? _dayBounds(DateTime? day) {
  if (day == null) {
    return null;
  }
  final from = DateTime(day.year, day.month, day.day);
  return (from: from, to: DateTime(from.year, from.month, from.day + 1));
}
