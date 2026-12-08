import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/inline_notice.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/password_reset/password_reset_draft.dart';
import '../bloc/password_reset/reset_password_cubit.dart';
import '../widgets/auth_app_bar.dart';

/// Step 3 of recovering a password: choose the new one.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({required this.draft, super.key});

  final PasswordResetDraft draft;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    unawaited(
      context.read<ResetPasswordCubit>().submit(
            email: widget.draft.email,
            code: widget.draft.code,
            password: _passwordController.text,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isSubmitting = context.select<ResetPasswordCubit, bool>(
      (cubit) => cubit.state.isSubmitting,
    );

    String? Function(String?) validatorFor(
      ValidationError? Function(String?) rule,
    ) {
      return (value) {
        final error = rule(value);
        return error == null ? null : validationMessage(l10n, error);
      };
    }

    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        if (state.status == ResetPasswordStatus.success) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(l10n.resetSuccess)));
          // Clears the whole recovery flow and returns to the login screen.
          context.go(AppRoutes.login);
        } else if (state.status == ResetPasswordStatus.failure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(failureMessage(l10n, state.failure!))),
            );
        }
      },
      child: Scaffold(
        bottomNavigationBar: BottomActionBar(
          child: PrimaryButton(
            label: l10n.resetSave,
            isLoading: isSubmitting,
            onPressed: _submit,
          ),
        ),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              AuthAppBar(title: l10n.resetTitle),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.m,
                    AppSpacing.xl,
                    AppSpacing.l,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSpacing.l,
                      children: [
                        const SizedBox(height: AppSpacing.xl),
                        Center(
                          child: Container(
                            width: 104,
                            height: 104,
                            decoration: BoxDecoration(
                              color: scheme.primaryContainer,
                              borderRadius: BorderRadius.circular(
                                AppRadius.medallion,
                              ),
                            ),
                            child: Icon(
                              LucideIcons.lock,
                              size: 52,
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                        Text(
                          l10n.resetHeading,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall,
                        ),
                        Text(
                          l10n.resetSubtitle,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s),
                        AppTextField(
                          label: l10n.resetNewPasswordLabel,
                          controller: _passwordController,
                          icon: LucideIcons.lock,
                          isPassword: true,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.newPassword],
                          validator: validatorFor(Validators.passwordStrong),
                        ),
                        // The hint turns into "Strong ✓" while typing.
                        ValueListenableBuilder<TextEditingValue>(
                          valueListenable: _passwordController,
                          builder: (context, value, _) {
                            final strong =
                                Validators.passwordStrong(value.text) == null;
                            return Text(
                              strong
                                  ? l10n.resetPasswordStrong
                                  : l10n.passwordRequirements,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: strong
                                    ? scheme.primary
                                    : scheme.onSurfaceVariant,
                              ),
                            );
                          },
                        ),
                        AppTextField(
                          label: l10n.resetConfirmLabel,
                          controller: _confirmController,
                          icon: LucideIcons.lock,
                          isPassword: true,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.newPassword],
                          validator: validatorFor(
                            (value) => Validators.confirmPassword(
                              _passwordController.text,
                              value,
                            ),
                          ),
                          onSubmitted: (_) => _submit(),
                        ),
                        InlineNotice(message: l10n.resetNotice),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}