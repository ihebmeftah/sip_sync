import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/di/app_session_store.dart';
import '../../../core/di/building_session.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../data/repositories/owner_auth_repository.dart';

part 'auth_view_model.g.dart';

class AuthState {
  const AuthState({
    this.isLoading = false,
    this.errorKey,
    this.sessionEnded = false,
  });

  final bool isLoading;
  final String? errorKey;

  /// [errorKey] says why the user was signed out, so sign-in must show it.
  final bool sessionEnded;

  AuthState copyWith({
    bool? isLoading,
    String? errorKey,
    bool? sessionEnded,
    bool clearError = false,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      errorKey: clearError ? null : (errorKey ?? this.errorKey),
      sessionEnded: !clearError && (sessionEnded ?? this.sessionEnded),
    );
  }
}

@Riverpod(keepAlive: true)
UuidValue? signedInActorId(Ref ref) {
  final store = ref.watch(appSessionStoreProvider);
  return store.actorId;
}

@Riverpod(keepAlive: true)
class AuthViewModel extends _$AuthViewModel {
  OwnerAuthRepository get _repo => ref.read(ownerAuthRepositoryProvider);
  late AppSessionStore _store;
  late BuildingSession _buildings;

  @override
  AuthState build() {
    _store = ref.watch(sessionStoreProvider);
    _buildings = ref.watch(buildingSessionProvider);
    _store.addListener(_onStoreChanged);
    ref.onDispose(() => _store.removeListener(_onStoreChanged));
    Future<void>.microtask(restore);
    return const AuthState();
  }

  void _onStoreChanged() {
    // Force dependents that read the store directly to rebuild when needed.
    ref.invalidate(signedInActorIdProvider);
    if (!_store.isSignedIn && _store.isExpired) {
      _buildings.clear();
      state = const AuthState(
        errorKey: 'errorSessionExpired',
        sessionEnded: true,
      );
    }
  }

  /// Drops the last message. The auth pages share this state, so each one calls
  /// it on the way in; otherwise "wrong password" would greet a new sign-up.
  void clearError() {
    if (ref.mounted && state.errorKey != null) {
      state = state.copyWith(clearError: true);
    }
  }

  Future<void> restore() async {
    if (!_store.isSignedIn) {
      return;
    }
    // Prefer persisted actor profile immediately; refresh from server.
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      if (_store.actorType == ActorType.owner || _store.owner != null) {
        final me = await _repo.ownerMe();
        await _store.setOwner(me);
      } else if (_store.actorType == ActorType.employee ||
          _store.employee != null) {
        final me = await _repo.employeeMe();
        await _store.setEmployee(me);
        // Id only — [OpsShell] hydrates full [BuildingView] once.
        _buildings.select(me.buildingId);
      } else {
        // Token without actor metadata — force re-login.
        await _store.clear();
        _buildings.clear();
      }
      state = state.copyWith(isLoading: false);
    } catch (error) {
      if (!endsSavedSession(error)) {
        // Offline or a server fault: keep the saved session. Each screen shows
        // its own error with a retry.
        final employee = _store.employee;
        if (employee != null) {
          _buildings.select(employee.buildingId);
        }
        state = state.copyWith(isLoading: false);
        return;
      }
      await _store.clear();
      _buildings.clear();
      state = state.copyWith(
        isLoading: false,
        sessionEnded: true,
        errorKey: mapError(error).l10nKey,
      );
    }
  }

  Future<bool> loginOwner(String email, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _repo.loginOwner(email: email, password: password);
      state = state.copyWith(isLoading: false);
      return true;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorKey: mapError(error).l10nKey,
      );
      return false;
    }
  }

  Future<bool> loginEmployee(String username, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _repo.loginEmployee(
        username: username,
        password: password,
      );
      final buildingId = result.employee!.buildingId;
      // Id only — [OpsShell] hydrates full [BuildingView] once on entry.
      _buildings.select(buildingId);
      state = state.copyWith(isLoading: false);
      return true;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorKey: mapError(error).l10nKey,
      );
      return false;
    }
  }

  Future<bool> registerOwner({
    required String email,
    required String password,
    required String phoneNumber,
    required String firstName,
    required String lastName,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _repo.registerOwner(
        email: email,
        password: password,
        phoneNumber: phoneNumber,
        firstName: firstName,
        lastName: lastName,
      );
      state = state.copyWith(isLoading: false);
      return true;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorKey: mapError(error).l10nKey,
      );
      return false;
    }
  }

  /// Owner forgot-password step 1. Returns optional debug OTP (dev/test).
  Future<String?> requestPasswordReset(String email) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _repo.requestPasswordReset(email);
      state = state.copyWith(isLoading: false);
      return result.debugCode;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorKey: mapError(error).l10nKey,
      );
      return null;
    }
  }

  Future<bool> confirmPasswordReset({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _repo.confirmPasswordReset(
        email: email,
        code: code,
        newPassword: newPassword,
      );
      state = state.copyWith(isLoading: false);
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
    await _repo.signOut();
    _buildings.clear();
    state = const AuthState();
  }
}
