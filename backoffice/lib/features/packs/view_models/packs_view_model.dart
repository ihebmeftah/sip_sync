import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/paging/list_paging.dart';
import '../../buildings/view_models/buildings_view_model.dart';
import '../../stats/view_models/stats_view_model.dart';

part 'packs_view_model.g.dart';

/// Pack catalog plus create, update, and delete.
@Riverpod(keepAlive: true)
class PacksViewModel extends _$PacksViewModel {
  var _offset = 0;

  @override
  Future<PackPage> build() => _load();

  Future<String?> previousPage() => _show(_offset - listPageSize);

  /// Returns an l10n error key when the page could not be loaded. The rows
  /// already on screen stay in that case.
  Future<String?> nextPage() => _show(_offset + listPageSize);

  /// Loads the current page again.
  Future<void> refresh() async {
    state = const AsyncLoading();
    await _reloadRows();
  }

  Future<String?> _show(int offset) async {
    final previous = state.value;
    final previousOffset = _offset;
    _offset = offset < 0 ? 0 : offset;
    state = const AsyncLoading();
    try {
      final page = await _load();
      if (ref.mounted) {
        state = AsyncData(page);
      }
      return null;
    } catch (error, stackTrace) {
      if (!ref.mounted) {
        return null;
      }
      if (previous == null) {
        state = AsyncError(error, stackTrace);
        return null;
      }
      _offset = previousOffset;
      state = AsyncData(previous);
      return mapError(error).l10nKey;
    }
  }

  Future<void> _reloadRows() async {
    final next = await AsyncValue.guard(_load);
    if (ref.mounted) {
      state = next;
    }
  }

  Future<PackPage> _load() async {
    final page = await ref
        .read(packRepositoryProvider)
        .list(limit: listPageSize, offset: _offset);
    if (page.items.isEmpty && page.offset > 0 && page.total > 0) {
      _offset = ((page.total - 1) ~/ listPageSize) * listPageSize;
      return _load();
    }
    return page;
  }

  /// Returns the created pack, or an l10n error key when the write failed.
  Future<({String? errorKey, PackView? pack})> create(
    PackCreate request,
  ) async {
    final PackView pack;
    try {
      pack = await ref.read(packRepositoryProvider).create(request);
    } catch (error) {
      return (errorKey: mapError(error).l10nKey, pack: null);
    }
    ref.invalidate(statsViewModelProvider, asReload: true);
    await _reloadRows();
    return (errorKey: null, pack: pack);
  }

  /// Returns an l10n error key, or null when the write succeeded.
  Future<String?> save(PackUpdate request) {
    return _reload(() => ref.read(packRepositoryProvider).update(request));
  }

  /// Returns an l10n error key, or null when the write succeeded.
  Future<String?> delete(UuidValue id) {
    return _reload(() => ref.read(packRepositoryProvider).delete(id));
  }

  Future<String?> _reload(Future<void> Function() action) async {
    try {
      await action();
    } catch (error) {
      return mapError(error).l10nKey;
    }
    // The write is done. A failed reload belongs to the list, not to the form:
    // reporting it there would make the admin send the same write again.
    ref
      ..invalidate(statsViewModelProvider, asReload: true)
      ..invalidate(buildingsViewModelProvider, asReload: true);
    await _reloadRows();
    return null;
  }
}
