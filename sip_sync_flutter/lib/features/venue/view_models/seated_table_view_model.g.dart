// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seated_table_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Session seat. Cleared when the app process restarts.

@ProviderFor(SeatedTable)
final seatedTableProvider = SeatedTableProvider._();

/// Session seat. Cleared when the app process restarts.
final class SeatedTableProvider
    extends $NotifierProvider<SeatedTable, SeatedTableNotice?> {
  /// Session seat. Cleared when the app process restarts.
  SeatedTableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'seatedTableProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$seatedTableHash();

  @$internal
  @override
  SeatedTable create() => SeatedTable();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SeatedTableNotice? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SeatedTableNotice?>(value),
    );
  }
}

String _$seatedTableHash() => r'6d51e3f8d5bd88644973ed53dd2c0741c4fc0c55';

/// Session seat. Cleared when the app process restarts.

abstract class _$SeatedTable extends $Notifier<SeatedTableNotice?> {
  SeatedTableNotice? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SeatedTableNotice?, SeatedTableNotice?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SeatedTableNotice?, SeatedTableNotice?>,
              SeatedTableNotice?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
