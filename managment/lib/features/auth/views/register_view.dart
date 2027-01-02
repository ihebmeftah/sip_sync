import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/error_mapper.dart';
import '../../../core/errors/form_validators.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_phone_field.dart';
import '../../../core/widgets/auth_shell.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/auth_view_model.dart';

class RegisterView extends ConsumerStatefulWidget {
  const RegisterView({super.key});

  @override
  ConsumerState<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends ConsumerState<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _first = TextEditingController();
  final _last = TextEditingController();
  var _phone = '';

  @override
  void initState() {
    super.initState();
    // Not during the build: Riverpod refuses a change while the tree builds.
    final auth = ref.read(authViewModelProvider.notifier);
    Future<void>.microtask(auth.clearError);
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _first.dispose();
    _last.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (ref.read(authViewModelProvider).isLoading ||
        !validateAndReveal(_formKey)) {
      return;
    }
    await ref
        .read(authViewModelProvider.notifier)
        .registerOwner(
          email: _email.text,
          password: _password.text,
          phoneNumber: _phone,
          firstName: _first.text,
          lastName: _last.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final auth = ref.watch(authViewModelProvider);
    final text = Theme.of(context).textTheme;
    return AuthShell(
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
              prefixIcon: Icons.person_outline,
              textInputAction: TextInputAction.next,
              validator: (value) => FormValidators.requiredName(l10n, value),
            ),
            AppTextField(
              controller: _last,
              label: l10n.lastName,
              prefixIcon: Icons.badge_outlined,
              textInputAction: TextInputAction.next,
              validator: (value) => FormValidators.requiredName(l10n, value),
            ),
            AppTextField(
              controller: _email,
              label: l10n.email,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.mail_outline,
              textInputAction: TextInputAction.next,
              validator: (value) => FormValidators.email(l10n, value),
            ),
            AppPhoneField(
              label: l10n.phone,
              value: _phone,
              onChanged: (value) => setState(() => _phone = value),
            ),
            AppTextField(
              controller: _password,
              label: l10n.password,
              obscure: true,
              prefixIcon: Icons.lock_outline,
              textInputAction: TextInputAction.done,
              onSubmitted: _submit,
              validator: (value) => FormValidators.password(l10n, value),
            ),
            if (auth.errorKey != null)
              AppErrorBanner(message: lookupError(l10n, auth.errorKey!)),
            AppFilledButton(
              label: l10n.register,
              busy: auth.isLoading,
              onPressed: _submit,
            ),
            const SizedBox(height: AppSpacing.sm),
            TextButton(
              onPressed: () => const SignInRoute().go(context),
              child: Text(l10n.hasAccount),
            ),
          ],
        ),
      ),
    );
  }
}
