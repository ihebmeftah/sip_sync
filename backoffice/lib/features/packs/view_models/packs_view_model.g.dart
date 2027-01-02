// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'packs_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Pack catalog plus create, update, and delete.

@ProviderFor(PacksViewModel)
final packsViewModelProvider = PacksViewModelProvider._();

/// Pack catalog plus create, update, and delete.
final class PacksViewModelProvider
    extends $AsyncNotifierProvider<PacksViewModel, PackPage> {
  /// Pack catalog plus create, update, and delete.
  PacksViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'packsViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$packsViewModelHash();

  @$internal
  @override
  PacksViewModel create() => PacksViewModel();
}

String _$packsViewModelHash() => r'6ab1dfea4ec53d87fece935241b52188a4614f76';

/// Pack catalog plus create, update, and delete.

abstract class _$PacksViewModel extends $AsyncNotifier<PackPage> {
  FutureOr<PackPage> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<PackPage>, PackPage>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PackPage>, PackPage>,
              AsyncValue<PackPage>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
