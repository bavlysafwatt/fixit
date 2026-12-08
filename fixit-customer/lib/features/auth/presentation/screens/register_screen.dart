import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_scaffold.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    if (_formKey.currentState?.validate() != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    context.read<AuthCubit>().register(
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthFormStatus.success) {
          context.go(Routes.home);
          return;
        }

        if (state.status == AuthFormStatus.failure && state.error != null) {
          showErrorToast(
            context,
            localizeError(state.error!, AppLocalizations.of(context)),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state.status == AuthFormStatus.loading;

        return AuthScaffold(
          showBackButton: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthHeader(title: l10n.registerTitle, subtitle: l10n.registerSubtitle),
              verticalSpace(32),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppTextField(
                      controller: _nameController,
                      label: l10n.nameLabel,
                      prefixIcon: const Icon(LucideIcons.userRound),
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      enabled: !isLoading,
                      autofillHints: const [AutofillHints.name],
                      validator: (value) => validateName(value, l10n),
                    ),
                    verticalSpace(16),
                    AppTextField(
                      controller: _phoneController,
                      label: l10n.phoneLabel,
                      hint: l10n.phoneHint,
                      prefixIcon: const Icon(LucideIcons.phone),
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      enabled: !isLoading,
                      autofillHints: const [AutofillHints.telephoneNumber],
                      validator: (value) => validatePhone(value, l10n),
                    ),
                    verticalSpace(16),
                    AppTextField(
                      controller: _passwordController,
                      label: l10n.passwordLabel,
                      prefixIcon: const Icon(LucideIcons.lock),
                      obscureText: true,
                      enabled: !isLoading,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.newPassword],
                      onFieldSubmitted: (_) => _submit(context),
                      validator: (value) => validatePassword(value, l10n),
                    ),
                    verticalSpace(28),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: FilledButton(
                        onPressed: isLoading ? null : () => _submit(context),
                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(strokeWidth: 2.5),
                              )
                            : Text(l10n.registerButton),
                      ),
                    ),
                  ],
                ),
              ),
              verticalSpace(16),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.haveAccount,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    TextButton(
                      onPressed: isLoading ? null : () => context.pop(),
                      child: Text(l10n.signIn),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
