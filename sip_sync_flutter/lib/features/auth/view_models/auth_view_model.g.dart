// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Who is signed in, or null. Changes only when the customer does, so live
/// streams are not reopened each time the session is saved.

@ProviderFor(signedInCustomerId)
final signedInCustomerIdProvider = SignedInCustomerIdProvider._();

/// Who is signed in, or null. Changes only when the customer does, so live
/// streams are not reopened each time the session is saved.

final class SignedInCustomerIdProvider
    extends $FunctionalProvider<UuidValue?, UuidValue?, UuidValue?>
    with $Provider<UuidValue?> {
  /// Who is signed in, or null. Changes only when the customer does, so live
  /// streams are not reopened each time the session is saved.
  SignedInCustomerIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signedInCustomerIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signedInCustomerIdHash();

  @$internal
  @override
  $ProviderElement<UuidValue?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UuidValue? create(Ref ref) {
    return signedInCustomerId(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UuidValue? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UuidValue?>(value),
    );
  }
}

String _$signedInCustomerIdHash() =>
    r'467212bdb8c3d5e4844b63a1482c2ee30942e8a1';

@ProviderFor(AuthViewModel)
final authViewModelProvider = AuthViewModelProvider._();

final class AuthViewModelProvider
    extends $NotifierProvider<AuthViewModel, AuthState> {
  AuthViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authViewModelHash();

  @$internal
  @override
  AuthViewModel create() => AuthViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthState>(value),
    );
  }
}

String _$authViewModelHash() => r'868c697a77dffded3d13db5037f0895b06117039';

abstract class _$AuthViewModel extends $Notifier<AuthState> {
  AuthState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AuthState, AuthState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthState, AuthState>,
              AuthState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
