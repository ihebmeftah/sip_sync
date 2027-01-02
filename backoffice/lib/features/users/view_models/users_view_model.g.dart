// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Backoffice user list plus create, update, enable, and delete.

@ProviderFor(UsersViewModel)
final usersViewModelProvider = UsersViewModelProvider._();

/// Backoffice user list plus create, update, enable, and delete.
final class UsersViewModelProvider
    extends $AsyncNotifierProvider<UsersViewModel, SuperAdminPage> {
  /// Backoffice user list plus create, update, enable, and delete.
  UsersViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersViewModelHash();

  @$internal
  @override
  UsersViewModel create() => UsersViewModel();
}

String _$usersViewModelHash() => r'4471668a1fa390c296d6026bca36796841b683a5';

/// Backoffice user list plus create, update, enable, and delete.

abstract class _$UsersViewModel extends $AsyncNotifier<SuperAdminPage> {
  FutureOr<SuperAdminPage> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SuperAdminPage>, SuperAdminPage>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SuperAdminPage>, SuperAdminPage>,
              AsyncValue<SuperAdminPage>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
