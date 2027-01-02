import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/di/app_session_store.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../data/repositories/customer_auth_repository.dart';

part 'auth_view_model.g.dart';

class AuthState {
  const AuthState({
    this.session,
    this.isLoading = false,
    this.signingOut = false,
    this.errorKey,
  });

  final CustomerSessionView? session;
  final bool isLoading;

  /// Sign-out gives the server a few seconds, so its button shows progress.
  final bool signingOut;
  final String? errorKey;

  AuthState copyWith({
    CustomerSessionView? session,
    bool? isLoading,
    bool? signingOut,
    String? errorKey,
    bool clearError = false,
    bool clearSession = false,
  }) {
    return AuthState(
      session: clearSession ? null : (session ?? this.session),
      isLoading: isLoading ?? this.isLoading,
      signingOut: signingOut ?? this.signingOut,
      errorKey: clearError ? null : (errorKey ?? this.errorKey),
    );
  }
}

/// Who is signed in, or null. Changes only when the customer does, so live
/// streams are not reopened each time the session is saved.
@Riverpod(keepAlive: true)
UuidValue? signedInCustomerId(Ref ref) =>
    ref.watch(authViewModelProvider).session?.id;

@Riverpod(keepAlive: true)
class AuthViewModel extends _$AuthViewModel {
  CustomerAuthRepository get _repository =>
      ref.read(customerAuthRepositoryProvider);
  late AppSessionStore _store;

  @override
  AuthState build() {
    _store = ref.watch(sessionStoreProvider);
    _store.addListener(_onStoreChanged);
    ref.onDispose(() => _store.removeListener(_onStoreChanged));
    Future<void>.microtask(restore);
    return AuthState(session: _store.customer);
  }

  bool get isSignedIn => _store.isSignedIn;

  Future<void> restore() async {
    if (!_store.isSignedIn) {
      return;
    }
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final session = await _repository.me();
      if (!ref.mounted || !_store.isSignedIn) {
        // Signed out while this was loading. Do not bring the session back.
        return;
      }
      await _store.setCustomer(session);
      state = state.copyWith(session: session, isLoading: false);
    } catch (error) {
      if (!ref.mounted) {
        return;
      }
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
    try {
      final result = await _repository.login(email: email, password: password);
      state = state.copyWith(
        session: result.customer,
        isLoading: false,
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorKey: mapError(error).l10nKey,
      );
      return false;
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String phoneNumber,
    required String firstName,
    required String lastName,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _repository.register(
        email: email,
        password: password,
        phoneNumber: phoneNumber,
        firstName: firstName,
        lastName: lastName,
      );
      state = state.copyWith(
        session: result.customer,
        isLoading: false,
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorKey: mapError(error).l10nKey,
      );
      return false;
    }
  }

  /// Drops a server message once the customer edits the form.
  void clearError() {
    if (state.errorKey == null) {
      return;
    }
    state = state.copyWith(clearError: true);
  }

  Future<void> signOut() async {
    if (state.signingOut) {
      return;
    }
    state = state.copyWith(signingOut: true);
    try {
      await _repository.signOut();
    } finally {
      state = const AuthState();
    }
  }

  void _onStoreChanged() {
    if (!_store.isSignedIn) {
      state = AuthState(
        errorKey: _store.isExpired ? 'errorSessionExpired' : null,
      );
    } else if (_store.customer != null) {
      state = state.copyWith(session: _store.customer);
    }
  }
}
