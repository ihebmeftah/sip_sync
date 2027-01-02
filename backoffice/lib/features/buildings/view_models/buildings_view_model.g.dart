// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'buildings_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Platform building list for the backoffice console.

@ProviderFor(BuildingsViewModel)
final buildingsViewModelProvider = BuildingsViewModelProvider._();

/// Platform building list for the backoffice console.
final class BuildingsViewModelProvider
    extends $AsyncNotifierProvider<BuildingsViewModel, AdminBuildingPage> {
  /// Platform building list for the backoffice console.
  BuildingsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buildingsViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buildingsViewModelHash();

  @$internal
  @override
  BuildingsViewModel create() => BuildingsViewModel();
}

String _$buildingsViewModelHash() =>
    r'0a38ccc9595793f37811e62887a1f3ac5072021e';

/// Platform building list for the backoffice console.

abstract class _$BuildingsViewModel extends $AsyncNotifier<AdminBuildingPage> {
  FutureOr<AdminBuildingPage> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AdminBuildingPage>, AdminBuildingPage>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AdminBuildingPage>, AdminBuildingPage>,
              AsyncValue<AdminBuildingPage>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
