import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/errors/app_notice.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/errors/form_validators.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../view_models/users_view_model.dart';

/// Create or update a backoffice user. Enable/disable is part of update.
class UserFormDialog extends ConsumerStatefulWidget {
  const UserFormDialog({super.key, this.user});

  final SuperAdminView? user;

  @override
  ConsumerState<UserFormDialog> createState() => _UserFormDialogState();
}

class _UserFormDialogState extends ConsumerState<UserFormDialog> {
  late final TextEditingController _first;
  late final TextEditingController _last;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _password;
  late bool _enabled;
  String? _errorKey;
  String? _firstError;
  String? _lastError;
  String? _emailError;
  String? _phoneError;
  String? _passwordError;
  bool _saving = false;
  final _topKey = GlobalKey();
  final _firstKey = GlobalKey();
  final _lastKey = GlobalKey();
  final _emailKey = GlobalKey();
  final _phoneKey = GlobalKey();
  final _passwordKey = GlobalKey();

  bool get _editing => widget.user != null;

  @override
  void initState() {
    super.initState();
    final user = widget.user;
    _first = TextEditingController(text: user?.firstName ?? '');
    _last = TextEditingController(text: user?.lastName ?? '');
    _email = TextEditingController(text: user?.email ?? '');
    _phone = TextEditingController(text: user?.phoneNumber ?? '');
    _password = TextEditingController();
    _enabled = user?.isEnabled ?? true;
  }

  @override
  void dispose() {
    _first.dispose();
    _last.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selfId = ref.watch(authViewModelProvider).session?.id;
    final user = widget.user;
    final lockDefault = user?.isSystemDefault ?? false;
    final lockSelf = user != null && user.id == selfId;
    final lockEnabled = lockDefault || lockSelf;

    final theme = ShadTheme.of(context);
    return PopScope(
      canPop: !_saving,
      child: ShadDialog(
        // The close icon pops at once, and leaving mid-save hides the result.
        closeIcon: _saving ? const SizedBox.shrink() : null,
        title: Text(_editing ? l10n.editUser : l10n.createUser),
        constraints: const BoxConstraints(maxWidth: AppBreakpoints.formMax),
        scrollable: true,
        actions: [
          ShadButton.outline(
            onPressed: _saving ? null : () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          ShadButton(
            onPressed: _saving ? null : _submit,
            child: AppBusyLabel(label: l10n.save, busy: _saving),
          ),
        ],
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_errorKey != null)
              AppErrorBanner(
                key: _topKey,
                message: lookupError(l10n, _errorKey!),
              ),
            AppTextField(
              key: _firstKey,
              controller: _first,
              label: l10n.firstName,
              prefixIcon: LucideIcons.user,
              textInputAction: TextInputAction.next,
              error: _firstError,
              onChanged: (_) => _clearField(() => _firstError = null),
            ),
            AppTextField(
              key: _lastKey,
              controller: _last,
              label: l10n.lastName,
              prefixIcon: LucideIcons.userRound,
              textInputAction: TextInputAction.next,
              error: _lastError,
              onChanged: (_) => _clearField(() => _lastError = null),
            ),
            AppTextField(
              key: _emailKey,
              controller: _email,
              label: l10n.email,
              prefixIcon: LucideIcons.mail,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              error: _emailError,
              onChanged: (_) => _clearField(() => _emailError = null),
            ),
            AppTextField(
              key: _phoneKey,
              controller: _phone,
              label: l10n.phone,
              prefixIcon: LucideIcons.phone,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              error: _phoneError,
              onChanged: (_) => _clearField(() => _phoneError = null),
            ),
            AppTextField(
              key: _passwordKey,
              controller: _password,
              label: _editing ? l10n.passwordOptional : l10n.password,
              obscure: true,
              prefixIcon: LucideIcons.lock,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              error: _passwordError,
              onChanged: (_) => _clearField(() => _passwordError = null),
            ),
            if (_editing) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _enabled ? l10n.enabled : l10n.disabled,
                      style: theme.textTheme.small,
                    ),
                  ),
                  ShadSwitch(
                    value: _enabled,
                    enabled: !lockEnabled,
                    onChanged: lockEnabled
                        ? null
                        : (value) => setState(() => _enabled = value),
                  ),
                ],
              ),
              if (lockDefault)
                Text(l10n.enabledLockedDefault, style: theme.textTheme.muted),
              if (lockSelf && !lockDefault)
                Text(l10n.enabledLockedSelf, style: theme.textTheme.muted),
            ],
          ],
        ),
      ),
    );
  }

  void _clearField(VoidCallback clear) {
    setState(clear);
  }

  /// Brings the first rejected field on screen.
  void _revealError() {
    final key = _firstError != null
        ? _firstKey
        : _lastError != null
        ? _lastKey
        : _emailError != null
        ? _emailKey
        : _phoneError != null
        ? _phoneKey
        : _passwordError != null
        ? _passwordKey
        : _topKey;
    revealFormField(key);
  }

  /// Puts a server rejection on the field it is about, or in the banner.
  void _showServerError(AppLocalizations l10n, String key) {
    setState(() {
      _saving = false;
      switch (key) {
        case 'errorEmailTaken':
          _emailError = l10n.validationEmailTaken;
        case 'errorPhoneTaken':
          _phoneError = l10n.errorPhoneTaken;
        case 'errorInvalidInput':
          // The one server rule not checked here is the phone's country code.
          _phoneError = l10n.validationPhone;
        case 'errorPasswordTooWeak':
          _passwordError = l10n.errorPasswordTooWeak;
        default:
          _errorKey = key;
      }
    });
    _revealError();
  }

  Future<void> _submit() async {
    if (_saving) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final first = _first.text.trim();
    final last = _last.text.trim();
    final email = _email.text.trim();
    final phone = _phone.text.trim();
    final password = _password.text;
    final firstError = FormValidators.requiredText(l10n, first);
    final lastError = FormValidators.requiredText(l10n, last);
    final emailError = FormValidators.email(l10n, email);
    final phoneError = FormValidators.phone(l10n, phone);
    final passwordError = _editing
        ? FormValidators.optionalPassword(l10n, password)
        : FormValidators.password(l10n, password);
    setState(() {
      _firstError = firstError;
      _lastError = lastError;
      _emailError = emailError;
      _phoneError = phoneError;
      _passwordError = passwordError;
    });
    if (firstError != null ||
        lastError != null ||
        emailError != null ||
        phoneError != null ||
        passwordError != null) {
      _revealError();
      return;
    }

    setState(() {
      _saving = true;
      _errorKey = null;
    });
    final notifier = ref.read(usersViewModelProvider.notifier);
    final errorKey = _editing
        ? await notifier.save(
            id: widget.user!.id,
            email: email,
            phoneNumber: phone,
            firstName: first,
            lastName: last,
            isEnabled: _enabled,
            password: password.trim().isEmpty ? null : password,
          )
        : await notifier.create(
            email: email,
            password: password,
            phoneNumber: phone,
            firstName: first,
            lastName: last,
          );
    if (!mounted) {
      return;
    }
    final texts = AppLocalizations.of(context)!;
    if (errorKey == null) {
      if (widget.user?.id == ref.read(authViewModelProvider).session?.id) {
        // The sidebar shows this name and email.
        unawaited(ref.read(authViewModelProvider.notifier).restore());
      }
      popWithSnackBar(context, texts.noticeSaved);
      return;
    }
    _showServerError(texts, errorKey);
  }
}
