import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/error_mapper.dart';
import '../../../core/errors/form_server_error.dart';
import '../../../core/errors/form_validators.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_phone_field.dart';
import '../../../core/widgets/auth_shell.dart';
import '../../../core/widgets/back_fallback.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/auth_view_model.dart';

class RegisterView extends ConsumerStatefulWidget {
  const RegisterView({super.key});

  @override
  ConsumerState<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends ConsumerState<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _emailKey = GlobalKey();
  final _phoneKey = GlobalKey();
  final _passwordKey = GlobalKey();
  final _bannerKey = GlobalKey();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _first = TextEditingController();
  final _last = TextEditingController();
  var _phone = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // A failed sign-in says nothing about this form.
      if (mounted) {
        ref.read(authViewModelProvider.notifier).clearError();
      }
    });
  }

  void _openSignIn() {
    if (ref.read(authViewModelProvider).isLoading) {
      return;
    }
    ref.read(authViewModelProvider.notifier).clearError();
    const SignInRoute().go(context);
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _first.dispose();
    _last.dispose();
    super.dispose();
  }

  void _clearServerError() {
    final errorKey = ref.read(authViewModelProvider).errorKey;
    if (errorKey == null) {
      return;
    }
    ref.read(authViewModelProvider.notifier).clearError();
    if (!FormServerError.isFieldScoped(errorKey)) {
      // Only a message on a field needs a new check. Checking anyway would
      // mark fields the customer has not reached yet.
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _formKey.currentState?.validate();
      }
    });
  }

  void _reveal(String? errorKey) {
    _formKey.currentState?.validate();
    final target = FormServerError.email.contains(errorKey)
        ? _emailKey
        : FormServerError.phone.contains(errorKey)
        ? _phoneKey
        : FormServerError.password.contains(errorKey)
        ? _passwordKey
        : _bannerKey;
    final context = target.currentContext;
    if (context == null) {
      return;
    }
    Scrollable.ensureVisible(
      context,
      alignment: 0.2,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _register() async {
    if (ref.read(authViewModelProvider).isLoading) {
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final ok = await ref
        .read(authViewModelProvider.notifier)
        .register(
          email: _email.text.trim(),
          password: _password.text,
          phoneNumber: _phone,
          firstName: _first.text.trim(),
          lastName: _last.text.trim(),
        );
    if (!mounted || ok) {
      return;
    }
    final failure = ref.read(authViewModelProvider).errorKey;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _reveal(failure);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final auth = ref.watch(authViewModelProvider);
    final text = Theme.of(context).textTheme;
    final errorKey = auth.errorKey;
    final banner = errorKey != null && !FormServerError.isFieldScoped(errorKey)
        ? lookupError(l10n, errorKey)
        : null;
    return BackFallback(
      onBack: _openSignIn,
      child: AuthShell(
        form: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.registerLead, style: text.headlineMedium),
              const SizedBox(height: AppSpacing.sm),
              Text(l10n.tagline, style: text.bodyLarge),
              const SizedBox(height: AppSpacing.xl),
              AppTextField(
                controller: _first,
                label: l10n.firstName,
                prefixIcon: AppIcons.person,
                textInputAction: TextInputAction.next,
                onChanged: (_) => _clearServerError(),
                validator: (value) => FormValidators.requiredName(l10n, value),
              ),
              AppTextField(
                controller: _last,
                label: l10n.lastName,
                prefixIcon: AppIcons.badge,
                textInputAction: TextInputAction.next,
                onChanged: (_) => _clearServerError(),
                validator: (value) => FormValidators.requiredName(l10n, value),
              ),
              AppTextField(
                key: _emailKey,
                controller: _email,
                label: l10n.email,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: AppIcons.mail,
                textInputAction: TextInputAction.next,
                onChanged: (_) => _clearServerError(),
                validator: (value) {
                  final local = FormValidators.email(l10n, value);
                  if (local != null) {
                    return local;
                  }
                  return FormServerError.message(
                    l10n,
                    ref.read(authViewModelProvider).errorKey,
                    FormServerError.email,
                  );
                },
              ),
              AppPhoneField(
                key: _phoneKey,
                label: l10n.phone,
                value: _phone,
                serverError: FormServerError.message(
                  l10n,
                  errorKey,
                  FormServerError.phone,
                ),
                onChanged: (value) {
                  setState(() => _phone = value);
                  _clearServerError();
                },
              ),
              AppTextField(
                key: _passwordKey,
                controller: _password,
                label: l10n.password,
                obscure: true,
                prefixIcon: AppIcons.lock,
                textInputAction: TextInputAction.done,
                onSubmitted: _register,
                onChanged: (_) => _clearServerError(),
                validator: (value) {
                  final local = FormValidators.password(l10n, value);
                  if (local != null) {
                    return local;
                  }
                  return FormServerError.message(
                    l10n,
                    ref.read(authViewModelProvider).errorKey,
                    FormServerError.password,
                  );
                },
              ),
              KeyedSubtree(
                key: _bannerKey,
                child: AppFormMessage(
                  message: banner,
                  onDismiss: () =>
                      ref.read(authViewModelProvider.notifier).clearError(),
                ),
              ),
              AppFilledButton(
                label: l10n.register,
                busy: auth.isLoading,
                onPressed: _register,
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: auth.isLoading ? null : _openSignIn,
                child: Text(l10n.hasAccount),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
