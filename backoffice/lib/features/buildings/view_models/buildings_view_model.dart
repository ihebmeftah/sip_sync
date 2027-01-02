import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/paging/list_paging.dart';

part 'buildings_view_model.g.dart';

/// Platform building list for the backoffice console.
@Riverpod(keepAlive: true)
class BuildingsViewModel extends _$BuildingsViewModel {
  var _offset = 0;
  var _request = 0;
  String? _query;
  UuidValue? _packId;

  /// Active search text, or null when the field was left blank.
  String? get query => _query;

  /// Pack the list is limited to, or null for every pack.
  UuidValue? get packId => _packId;

  /// True after a search or a pack has been applied.
  bool get hasFilter => _query != null || _packId != null;

  @override
  Future<AdminBuildingPage> build() => _load();

  /// Loads the current page again with the same search and pack.
  Future<void> refresh() => _replace();

  /// Replaces the search and pack, then loads the first page.
  Future<void> search({required String query, UuidValue? packId}) {
    final trimmed = query.trim();
    _query = trimmed.isEmpty ? null : trimmed;
    _packId = packId;
    _offset = 0;
    return _replace();
  }

  Future<String?> previousPage() => _show(_offset - listPageSize);

  /// Returns an l10n error key when the page could not be loaded. The rows
  /// already on screen stay in that case.
  Future<String?> nextPage() => _show(_offset + listPageSize);

  Future<String?> _show(int offset) async {
    final request = ++_request;
    final previous = state.value;
    final previousOffset = _offset;
    _offset = offset < 0 ? 0 : offset;
    state = const AsyncLoading();
    try {
      final page = await _load();
      if (_isCurrent(request)) {
        state = AsyncData(page);
      }
      return null;
    } catch (error, stackTrace) {
      if (!_isCurrent(request)) {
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

  /// Loads rows for the current filters. A failure shows as an error, because
  /// the old rows would not match the new search.
  Future<void> _replace() async {
    final request = ++_request;
    state = const AsyncLoading();
    final next = await AsyncValue.guard(_load);
    if (_isCurrent(request)) {
      state = next;
    }
  }

  /// False once a newer search or page was asked for, so a slow old answer
  /// cannot replace it.
  bool _isCurrent(int request) => ref.mounted && request == _request;

  Future<AdminBuildingPage> _load() async {
    final page = await ref
        .read(adminBuildingRepositoryProvider)
        .listAll(
          limit: listPageSize,
          offset: _offset,
          query: _query,
          packId: _packId,
        );
    if (page.items.isEmpty && page.offset > 0 && page.total > 0) {
      _offset = ((page.total - 1) ~/ listPageSize) * listPageSize;
      return _load();
    }
    return page;
  }
}
