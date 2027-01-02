import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';

part 'profile_view_model.g.dart';

class ProfileUiState {
  const ProfileUiState({
    this.saving = false,
    this.errorKey,
    this.saved = false,
    this.changingPassword = false,
    this.passwordErrorKey,
    this.passwordChanged = false,
    this.currentPasswordWrong = false,
  });

  final bool saving;
  final String? errorKey;
  final bool saved;
  final bool changingPassword;
  final String? passwordErrorKey;
  final bool passwordChanged;

  /// Shown on the field. The sign-in wording ("email or password") misleads here.
  final bool currentPasswordWrong;

  ProfileUiState copyWith({
    bool? saving,
    String? errorKey,
    bool? saved,
    bool? changingPassword,
    String? passwordErrorKey,
    bool? passwordChanged,
    bool? currentPasswordWrong,
    bool clearError = false,
    bool clearPasswordError = false,
  }) {
    return ProfileUiState(
      saving: saving ?? this.saving,
      errorKey: clearError ? null : (errorKey ?? this.errorKey),
      saved: saved ?? this.saved,
      changingPassword: changingPassword ?? this.changingPassword,
      passwordErrorKey: clearPasswordError
          ? null
          : (passwordErrorKey ?? this.passwordErrorKey),
      passwordChanged: passwordChanged ?? this.passwordChanged,
      currentPasswordWrong: currentPasswordWrong ?? this.currentPasswordWrong,
    );
  }
}

/// Kept only while the screen is open. Otherwise an old "saved" or an old error
/// would greet the next visit, even after someone else signed in.
@riverpod
class ProfileViewModel extends _$ProfileViewModel {
  @override
  ProfileUiState build() => const ProfileUiState();

  Future<bool> save({
    required String phoneNumber,
    required String firstName,
    required String lastName,
  }) async {
    state = state.copyWith(saving: true, saved: false, clearError: true);
    try {
      final sessionStore = ref.read(appSessionStoreProvider);
      final auth = ref.read(ownerAuthRepositoryProvider);
      if (sessionStore.isOwner) {
        await auth.updateOwnerProfile(
          phoneNumber: phoneNumber,
          firstName: firstName,
          lastName: lastName,
        );
      } else {
        await auth.updateEmployeeProfile(
          phoneNumber: phoneNumber,
          firstName: firstName,
          lastName: lastName,
        );
      }
      if (ref.mounted) {
        state = state.copyWith(saving: false, saved: true);
      }
      return true;
    } catch (error) {
      if (ref.mounted) {
        state = state.copyWith(
          saving: false,
          errorKey: mapError(error).l10nKey,
        );
      }
      return false;
    }
  }

  /// The user is typing it again.
  void clearCurrentPasswordError() {
    if (state.currentPasswordWrong) {
      state = state.copyWith(currentPasswordWrong: false);
    }
  }

  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    state = state.copyWith(
      changingPassword: true,
      passwordChanged: false,
      currentPasswordWrong: false,
      clearPasswordError: true,
    );
    try {
      await ref
          .read(ownerAuthRepositoryProvider)
          .changePassword(
            currentPassword: currentPassword,
            newPassword: newPassword,
          );
      if (ref.mounted) {
        state = state.copyWith(changingPassword: false, passwordChanged: true);
      }
      return true;
    } catch (error) {
      if (ref.mounted) {
        final wrong =
            error is AccountException &&
            error.code == AccountErrorCode.invalidCredentials;
        state = state.copyWith(
          changingPassword: false,
          currentPasswordWrong: wrong,
          passwordErrorKey: wrong ? null : mapError(error).l10nKey,
        );
      }
      return false;
    }
  }
}
