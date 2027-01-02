import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/paging/list_paging.dart';

part 'customers_view_model.g.dart';

/// Owners and customers loaded together for the directory tabs.
class PlatformDirectoryState {
  const PlatformDirectoryState({required this.owners, required this.customers});

  final PlatformPersonPage owners;
  final PlatformPersonPage customers;

  PlatformDirectoryState copyWith({
    PlatformPersonPage? owners,
    PlatformPersonPage? customers,
  }) {
    return PlatformDirectoryState(
      owners: owners ?? this.owners,
      customers: customers ?? this.customers,
    );
  }
}

/// Platform owner and customer lists for the backoffice console.
@Riverpod(keepAlive: true)
class CustomersViewModel extends _$CustomersViewModel {
  var _ownersOffset = 0;
  var _customersOffset = 0;

  @override
  Future<PlatformDirectoryState> build() => _load();

  Future<void> refresh() async {
    state = const AsyncLoading();
    final next = await AsyncValue.guard(_load);
    if (ref.mounted) {
      state = next;
    }
  }

  Future<String?> previousOwners() => _showOwners(_ownersOffset - listPageSize);

  /// Returns an l10n error key when the page could not be loaded. The rows
  /// already on screen stay in that case.
  Future<String?> nextOwners() => _showOwners(_ownersOffset + listPageSize);

  Future<String?> previousCustomers() =>
      _showCustomers(_customersOffset - listPageSize);

  /// Same rule as [nextOwners].
  Future<String?> nextCustomers() =>
      _showCustomers(_customersOffset + listPageSize);

  Future<String?> _showOwners(int offset) => _show((current) async {
    final page = await _owners(offset);
    _ownersOffset = page.offset;
    return current.copyWith(owners: page);
  });

  Future<String?> _showCustomers(int offset) => _show((current) async {
    final page = await _customers(offset);
    _customersOffset = page.offset;
    return current.copyWith(customers: page);
  });

  Future<String?> _show(
    Future<PlatformDirectoryState> Function(PlatformDirectoryState current)
    load,
  ) async {
    final current = state.value;
    if (current == null) {
      await refresh();
      return null;
    }
    state = const AsyncLoading();
    try {
      final next = await load(current);
      if (ref.mounted) {
        state = AsyncData(next);
      }
      return null;
    } catch (error) {
      if (!ref.mounted) {
        return null;
      }
      state = AsyncData(current);
      return mapError(error).l10nKey;
    }
  }

  Future<PlatformDirectoryState> _load() async {
    final results = await Future.wait([
      _owners(_ownersOffset),
      _customers(_customersOffset),
    ]);
    _ownersOffset = results[0].offset;
    _customersOffset = results[1].offset;
    return PlatformDirectoryState(owners: results[0], customers: results[1]);
  }

  Future<PlatformPersonPage> _owners(int offset) =>
      _page(offset, ref.read(platformDirectoryRepositoryProvider).listOwners);

  Future<PlatformPersonPage> _customers(int offset) => _page(
    offset,
    ref.read(platformDirectoryRepositoryProvider).listCustomers,
  );

  /// Falls back to the last page when [offset] is past the end.
  Future<PlatformPersonPage> _page(
    int offset,
    Future<PlatformPersonPage> Function({int? limit, int? offset}) list,
  ) async {
    final page = await list(
      limit: listPageSize,
      offset: offset < 0 ? 0 : offset,
    );
    if (page.items.isEmpty && page.offset > 0 && page.total > 0) {
      return list(
        limit: listPageSize,
        offset: ((page.total - 1) ~/ listPageSize) * listPageSize,
      );
    }
    return page;
  }
}
