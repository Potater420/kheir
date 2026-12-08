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
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/inline_notice.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/password_reset/request_reset_cubit.dart';
import '../widgets/auth_app_bar.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    unawaited(context.read<RequestResetCubit>().send(_emailController.text));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isSending = context.select<RequestResetCubit, bool>(
      (cubit) => cubit.state.isSending,
    );

    return BlocListener<RequestResetCubit, RequestResetState>(
      listener: (context, state) {
        if (state.status == RequestResetStatus.sent) {
          unawaited(context.push(AppRoutes.resetCode, extra: state.email));
        } else if (state.status == RequestResetStatus.failure) {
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
            label: l10n.forgotSend,
            isLoading: isSending,
            onPressed: _submit,
          ),
        ),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              AuthAppBar(title: l10n.forgotPassword),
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
                              LucideIcons.keyRound,
                              size: 52,
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                        Text(
                          l10n.forgotHeading,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall,
                        ),
                        Text(
                          l10n.forgotSubtitle,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s),
                        AppTextField(
                          label: l10n.emailLabel,
                          controller: _emailController,
                          icon: LucideIcons.mail,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.email],
                          validator: (value) {
                            final error = Validators.email(value);
                            return error == null
                                ? null
                                : validationMessage(l10n, error);
                          },
                          onSubmitted: (_) => _submit(),
                        ),
                        InlineNotice(message: l10n.forgotNotice),
                        SecondaryButton(
                          label: l10n.forgotBackToLogin,
                          onPressed: context.pop,
                        ),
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