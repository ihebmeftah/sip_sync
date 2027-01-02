import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/di/app_session_store.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../data/repositories/super_admin_auth_repository.dart';
import '../../buildings/view_models/buildings_view_model.dart';
import '../../countries/view_models/country_stats_view_model.dart';
import '../../customers/view_models/customers_view_model.dart';
import '../../packs/view_models/packs_view_model.dart';
import '../../stats/view_models/stats_view_model.dart';
import '../../users/view_models/users_view_model.dart';

part 'auth_view_model.g.dart';

class AuthState {
  const AuthState({this.session, this.isLoading = false, this.errorKey});

  final SuperAdminSessionView? session;
  final bool isLoading;
  final String? errorKey;

  AuthState copyWith({
    SuperAdminSessionView? session,
    bool? isLoading,
    String? errorKey,
    bool clearError = false,
    bool clearSession = false,
  }) {
    return AuthState(
      session: clearSession ? null : (session ?? this.session),
      isLoading: isLoading ?? this.isLoading,
      errorKey: clearError ? null : (errorKey ?? this.errorKey),
    );
  }
}

@Riverpod(keepAlive: true)
class AuthViewModel extends _$AuthViewModel {
  SuperAdminAuthRepository get _repository =>
      ref.read(superAdminAuthRepositoryProvider);
  late AppSessionStore _store;

  @override
  AuthState build() {
    _store = ref.watch(sessionStoreProvider);
    _store.addListener(_onStoreChanged);
    ref.onDispose(() => _store.removeListener(_onStoreChanged));
    Future<void>.microtask(restore);
    return AuthState(session: _store.superAdmin);
  }

  bool get isSignedIn => _store.isSignedIn;

  Future<void> restore() async {
    if (!_store.isSignedIn) {
      return;
    }
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final session = await _repository.me();
      await _store.setSuperAdmin(session);
      state = state.copyWith(session: session, isLoading: false);
    } catch (error) {
      if (!endsSavedSession(error)) {
        // Offline or a server fault: keep the saved session. Each screen shows
        // its own error with a retry.
        state = state.copyWith(isLoading: false);
        return;
      }
      await _store.clear();
      state = state.copyWith(
        isLoading: false,
        clearSession: true,
        errorKey: mapError(error).l10nKey,
      );
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);
    _forgetLoadedData();
    try {
      final result = await _repository.login(email: email, password: password);
      state = state.copyWith(session: result.superAdmin, isLoading: false);
      return true;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorKey: mapError(error).l10nKey,
      );
      return false;
    }
  }

  Future<void> signOut() async {
    await _repository.signOut();
    state = const AuthState();
  }

  /// The console screens stay in memory across a sign-out. Without this the
  /// next sign-in opens on the previous admin's rows, or on "session ended".
  void _forgetLoadedData() {
    ref
      ..invalidate(statsViewModelProvider, asReload: true)
      ..invalidate(usersViewModelProvider, asReload: true)
      ..invalidate(customersViewModelProvider, asReload: true)
      ..invalidate(buildingsViewModelProvider, asReload: true)
      ..invalidate(countryStatsViewModelProvider, asReload: true)
      ..invalidate(packsViewModelProvider, asReload: true);
  }

  void _onStoreChanged() {
    if (!_store.isSignedIn) {
      state = AuthState(
        errorKey: _store.isExpired ? 'errorSessionExpired' : null,
      );
    } else if (_store.superAdmin != null) {
      state = state.copyWith(session: _store.superAdmin);
    }
  }
}
