import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:sealed_countries/sealed_countries.dart';

import '../../l10n/generated/app_localizations.dart';
import '../errors/form_validators.dart';
import '../phone/phone_numbers.dart';
import '../theme/app_tokens.dart';
import 'app_controls.dart';

/// Country dial code + national number field; emits E.164 via [onChanged].
class AppPhoneField extends StatefulWidget {
  const AppPhoneField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.optional = false,
    this.helperText,
    this.prefixIcon = Icons.phone_outlined,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool optional;
  final String? helperText;
  final IconData prefixIcon;

  @override
  State<AppPhoneField> createState() => _AppPhoneFieldState();
}

class _AppPhoneFieldState extends State<AppPhoneField> {
  late final TextEditingController _national;
  late WorldCountry _country;

  /// Last value this field reported. The parent hands it straight back.
  String? _emitted;

  @override
  void initState() {
    super.initState();
    _national = TextEditingController();
    _country = WorldCountry.fromCodeShort('TN');
    _applyIncoming(widget.value);
  }

  @override
  void didUpdateWidget(covariant AppPhoneField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Countries share dial codes (+1, +7, +44). Splitting our own value again
    // would switch the chosen country while the user types.
    if (oldWidget.value != widget.value && widget.value != _emitted) {
      _applyIncoming(widget.value);
    }
  }

  void _applyIncoming(String raw) {
    final split = PhoneNumbers.split(raw);
    if (split != null) {
      _country = split.$1;
      if (_national.text != split.$2) {
        _national.text = split.$2;
      }
    } else if (raw.isEmpty && _national.text.isNotEmpty) {
      _national.clear();
    }
  }

  void _emit() {
    final national = _national.text.trim();
    final value = national.isEmpty
        ? ''
        : PhoneNumbers.compose(_country, national);
    _emitted = value;
    widget.onChanged(value);
  }

  @override
  void dispose() {
    _national.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dial = PhoneNumbers.dialDigits(_country);
    final code = AppDropdownField<String>(
      label: l10n.phoneCountryCode,
      value: _country.codeShort,
      compact: true,
      items: [
        for (final country in PhoneNumbers.dialCountries)
          DropdownMenuItem(
            value: country.codeShort,
            child: Text(
              '${country.emoji} +${PhoneNumbers.dialDigits(country)}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: (code) {
        if (code == null) return;
        setState(() {
          _country = WorldCountry.fromCodeShort(code);
        });
        _emit();
      },
    );
    final number = AppTextField(
      controller: _national,
      label: widget.label,
      helperText:
          widget.helperText ??
          l10n.phoneCountryHint(
            '${_country.emoji} ${_country.name.common} (+$dial)',
          ),
      prefixIcon: widget.prefixIcon,
      compact: true,
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (_) => _emit(),
      validator: (value) {
        final full = PhoneNumbers.compose(_country, value ?? '');
        if (widget.optional && (value == null || value.isEmpty)) {
          return null;
        }
        return FormValidators.phone(l10n, full);
      },
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Measured here, not on the screen: a narrow card on a desktop leaves
          // as little room for the digits as a phone does.
          if (constraints.maxWidth < 420) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                code,
                const SizedBox(height: AppSpacing.md),
                number,
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 152, child: code),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: number),
            ],
          );
        },
      ),
    );
  }
}
