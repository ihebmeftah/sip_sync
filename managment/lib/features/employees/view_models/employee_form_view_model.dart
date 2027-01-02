import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import 'employees_view_model.dart';

part 'employee_form_view_model.g.dart';

class EmployeeFormState {
  const EmployeeFormState({
    this.existing,
    this.loading = false,
    this.saving = false,
    this.errorKey,
    this.loadError,
  });

  final EmployeeView? existing;
  final bool loading;
  final bool saving;
  final String? errorKey;

  /// Why the employee could not be loaded. The form stays hidden meanwhile:
  /// saving it blank would try to add someone new.
  final Object? loadError;

  EmployeeFormState copyWith({
    EmployeeView? existing,
    bool? loading,
    bool? saving,
    String? errorKey,
    Object? loadError,
    bool clearError = false,
  }) {
    return EmployeeFormState(
      existing: existing ?? this.existing,
      loading: loading ?? this.loading,
      saving: saving ?? this.saving,
      errorKey: clearError ? null : (errorKey ?? this.errorKey),
      loadError: loadError ?? this.loadError,
    );
  }
}

@riverpod
class EmployeeFormViewModel extends _$EmployeeFormViewModel {
  @override
  EmployeeFormState build(String employeeId) {
    if (employeeId.isNotEmpty) {
      Future<void>.microtask(() => load(employeeId));
    }
    return EmployeeFormState(loading: employeeId.isNotEmpty);
  }

  Future<void> load(String employeeId) async {
    if (!ref.mounted) {
      return;
    }
    state = state.copyWith(loading: true);
    try {
      final trimmed = employeeId.trim();
      if (trimmed.isEmpty) {
        throw const FormatException('Missing employee id');
      }
      final existing = await ref
          .read(employeeRepositoryProvider)
          .get(UuidValue.fromString(trimmed));
      if (ref.mounted) {
        state = EmployeeFormState(existing: existing);
      }
    } catch (error) {
      if (ref.mounted) {
        state = state.copyWith(loading: false, loadError: error);
      }
    }
  }

  Future<EmployeeView?> save({
    required String password,
    required String phoneNumber,
    required String firstName,
    required String lastName,
    required UuidValue buildingId,
    required UuidValue accessId,
  }) async {
    state = state.copyWith(saving: true, clearError: true);
    // Read before the save: this screen may be gone when it finishes.
    final repository = ref.read(employeeRepositoryProvider);
    final list = ref.read(employeesViewModelProvider(buildingId.uuid).notifier);
    try {
      final existing = state.existing;
      late final EmployeeView saved;
      if (existing == null) {
        saved = await repository.add(
          password: password,
          phoneNumber: phoneNumber,
          firstName: firstName,
          lastName: lastName,
          buildingId: buildingId,
          accessId: accessId,
        );
      } else {
        saved = await repository.update(
          id: existing.id,
          phoneNumber: phoneNumber,
          firstName: firstName,
          lastName: lastName,
          accessId: accessId,
        );
      }
      unawaited(list.refresh());
      if (ref.mounted) {
        state = state.copyWith(saving: false, existing: saved);
      }
      return saved;
    } catch (error) {
      if (ref.mounted) {
        state = state.copyWith(
          saving: false,
          errorKey: mapError(error).l10nKey,
        );
      }
      return null;
    }
  }
}
