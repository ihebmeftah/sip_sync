// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_preferences.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Replaced with the loaded values in `loadAppOverrides`.

@ProviderFor(savedPreferences)
final savedPreferencesProvider = SavedPreferencesProvider._();

/// Replaced with the loaded values in `loadAppOverrides`.

final class SavedPreferencesProvider
    extends
        $FunctionalProvider<
          SavedPreferences,
          SavedPreferences,
          SavedPreferences
        >
    with $Provider<SavedPreferences> {
  /// Replaced with the loaded values in `loadAppOverrides`.
  SavedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'savedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$savedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SavedPreferences> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SavedPreferences create(Ref ref) {
    return savedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SavedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SavedPreferences>(value),
    );
  }
}

String _$savedPreferencesHash() => r'89aaf1249634eb2acdc9eada134aedc17dde6f1e';
