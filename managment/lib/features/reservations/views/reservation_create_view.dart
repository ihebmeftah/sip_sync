import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/app_notice.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/errors/form_validators.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_phone_field.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../products/widgets/form_support.dart';
import '../view_models/reservations_view_model.dart';
import '../widgets/customer_account_picker.dart';

/// Staff booking. It is confirmed on save and still needs a table.
class ReservationCreateView extends ConsumerStatefulWidget {
  const ReservationCreateView({super.key, required this.buildingId});

  final String buildingId;

  @override
  ConsumerState<ReservationCreateView> createState() =>
      _ReservationCreateViewState();
}

class _ReservationCreateViewState extends ConsumerState<ReservationCreateView> {
  final _formKey = GlobalKey<FormState>();
  final _guestName = TextEditingController();
  final _paid = TextEditingController();
  DateTime _date = DateTime.now();
  TimeOfDay _start = TimeOfDay.now();
  var _guest = true;
  var _phone = '';
  var _saving = false;
  String? _errorKey;
  ReservationCustomerMatch? _customer;
  var _seededFee = false;

  @override
  void initState() {
    super.initState();
    final start = DateTime.now().add(const Duration(hours: 1));
    _date = DateTime(start.year, start.month, start.day);
    _start = TimeOfDay(hour: start.hour, minute: 0);
  }

  @override
  void dispose() {
    _guestName.dispose();
    _paid.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final building = ref.watch(buildingSelectionProvider);
    if (!_seededFee && building != null) {
      _seededFee = true;
      // The venue can arrive late; an amount typed meanwhile stays.
      if (_paid.text.trim().isEmpty) {
        _paid.text = _money(building.reservationFee);
      }
    }
    return PopScope(
      canPop: !_saving,
      // The tiles paint their ripple on this.
      child: Material(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppBreakpoints.formMax),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                children: [
                  Text(
                    l10n.reservationNew,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(l10n.reservationCreateHint),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: _PickerField(
                          icon: Icons.calendar_today_outlined,
                          label: l10n.reservationDate,
                          value: MaterialLocalizations.of(context)
                              .formatMediumDate(_date),
                          onTap: _pickDate,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: _PickerField(
                          icon: Icons.schedule_outlined,
                          label: l10n.reservationStart,
                          value: _start.format(context),
                          onTap: _pickTime,
                        ),
                      ),
                    ],
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.reservationGuestInstead),
                    value: _guest,
                    onChanged: (value) {
                      setState(() {
                        _guest = value;
                        _errorKey = null;
                      });
                    },
                  ),
                  if (_guest) ...[
                    AppTextField(
                      controller: _guestName,
                      label: l10n.reservationGuestName,
                      validator: (value) =>
                          FormValidators.requiredName(l10n, value) ??
                          (value!.trim().length > 80
                              ? l10n.validationIngredientName
                              : null),
                    ),
                    AppPhoneField(
                      value: _phone,
                      label: l10n.reservationGuestPhone,
                      optional: true,
                      onChanged: (value) => setState(() => _phone = value),
                    ),
                  ] else ...[
                    CustomerAccountPicker(
                      buildingId: widget.buildingId,
                      customer: _customer,
                      onChanged: (value) => setState(() {
                        _customer = value;
                        _errorKey = null;
                      }),
                    ),
                  ],
                  AppTextField(
                    controller: _paid,
                    label: l10n.reservationPaidAmount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) => _paidError(l10n, value),
                  ),
                  if (_errorKey != null)
                    AppErrorBanner(message: _message(l10n, _errorKey!)),
                  const SizedBox(height: AppSpacing.md),
                  AppFilledButton(
                    label: l10n.reservationNew,
                    busy: _saving,
                    onPressed: _saving ? null : _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _message(AppLocalizations l10n, String key) => switch (key) {
    'reservationPickCustomer' => l10n.reservationPickCustomer,
    'reservationWindow' => l10n.reservationWindow,
    _ => lookupError(l10n, key),
  };

  String? _paidError(AppLocalizations l10n, String? value) {
    final parsed = parseAmount(value);
    if (parsed == null || parsed < 0 || parsed > 1000000) {
      return l10n.reservationPaidInvalid;
    }
    return null;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() => _date = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _start);
    if (picked == null || !mounted) {
      return;
    }
    setState(() => _start = picked);
  }

  DateTime _combine(TimeOfDay time) {
    return DateTime(_date.year, _date.month, _date.day, time.hour, time.minute);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (_saving || !validateAndReveal(_formKey)) {
      return;
    }
    final start = _combine(_start);
    if (!start.add(const Duration(hours: 2)).isAfter(DateTime.now())) {
      setState(() => _errorKey = 'reservationWindow');
      return;
    }
    if (!_guest && _customer == null) {
      setState(() => _errorKey = 'reservationPickCustomer');
      return;
    }
    if (_guest &&
        _phone.trim().isNotEmpty &&
        FormValidators.optionalPhone(l10n, _phone) != null) {
      setState(() => _errorKey = 'errorInvalidInput');
      return;
    }
    setState(() {
      _saving = true;
      _errorKey = null;
    });
    try {
      await ref
          .read(reservationRepositoryProvider)
          .create(
            ReservationCreate(
              buildingId: UuidValue.fromString(widget.buildingId),
              startsAt: start.toUtc(),
              customerId: _guest ? null : _customer!.id,
              guestName: _guest ? _guestName.text.trim() : null,
              guestPhone: _guest && _phone.trim().isNotEmpty ? _phone : null,
              paidAmount: parseAmount(_paid.text)!,
            ),
          );
      if (!mounted) {
        return;
      }
      // Opens the booked day, so the new row is there to get its table. The
      // list goes by UTC days.
      unawaited(
        ref
            .read(reservationsViewModelProvider(widget.buildingId).notifier)
            .showDay(start.toUtc()),
      );
      closeFormPage(
        context,
        parent: ReservationsRoute(buildingId: widget.buildingId),
      );
    } catch (error) {
      if (mounted) {
        setState(() => _errorKey = captureError(context, error));
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  String _money(double value) {
    if (value == value.roundToDouble()) {
      return value.round().toString();
    }
    return value.toString();
  }
}

/// Looks like the other fields and opens a picker.
class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: InputDecorator(
          decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
          child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}
