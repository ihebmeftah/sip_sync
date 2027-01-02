// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Kept only while the screen is open. Otherwise an old "saved" or an old error
/// would greet the next visit, even after someone else signed in.

@ProviderFor(ProfileViewModel)
final profileViewModelProvider = ProfileViewModelProvider._();

/// Kept only while the screen is open. Otherwise an old "saved" or an old error
/// would greet the next visit, even after someone else signed in.
final class ProfileViewModelProvider
    extends $NotifierProvider<ProfileViewModel, ProfileUiState> {
  /// Kept only while the screen is open. Otherwise an old "saved" or an old error
  /// would greet the next visit, even after someone else signed in.
  ProfileViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileViewModelHash();

  @$internal
  @override
  ProfileViewModel create() => ProfileViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileUiState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileUiState>(value),
    );
  }
}

String _$profileViewModelHash() => r'5939d6faa5e6058a2abe473fefdf74420e66e69d';

/// Kept only while the screen is open. Otherwise an old "saved" or an old error
/// would greet the next visit, even after someone else signed in.

abstract class _$ProfileViewModel extends $Notifier<ProfileUiState> {
  ProfileUiState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProfileUiState, ProfileUiState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProfileUiState, ProfileUiState>,
              ProfileUiState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
