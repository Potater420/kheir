import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../bloc/account_actions/account_actions_cubit.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthSessionCubit>().state.user;
    _nameController = TextEditingController(text: user?.fullName ?? '');
    _phoneController = TextEditingController(text: user?.phone ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final user = context.read<AuthSessionCubit>().state.user;
    if (user == null) return;
    unawaited(
      context.read<AccountActionsCubit>().saveProfile(
            current: user,
            fullName: _nameController.text,
            phone: _phoneController.text,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isSaving = context.select<AccountActionsCubit, bool>(
      (cubit) => cubit.state.isSaving,
    );

    String? Function(String?) validatorFor(
      ValidationError? Function(String?) rule,
    ) {
      return (value) {
        final error = rule(value);
        return error == null ? null : validationMessage(l10n, error);
      };
    }

    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.m),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    InputDecoration decoration(IconData icon, {bool enabled = true}) {
      return InputDecoration(
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: enabled
            ? scheme.surface
            : scheme.onSurface.withValues(alpha: 0.05),
        border: border(scheme.outline),
        enabledBorder: border(scheme.outline),
        disabledBorder: border(scheme.outline),
        focusedBorder: border(scheme.primary, 2),
        errorBorder: border(scheme.error),
        focusedErrorBorder: border(scheme.error, 2),
      );
    }

    Widget labeled(String label, Widget field) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s,
        children: [Text(label, style: theme.textTheme.labelMedium), field],
      );
    }

    return BlocListener<AccountActionsCubit, AccountActionsState>(
      listener: (context, state) {
        if (state.status == AccountActionStatus.saved) {
          context.read<AuthSessionCubit>().signedIn(state.user!);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(l10n.editSaved)));
          context.pop();
        } else if (state.status == AccountActionStatus.failure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(failureMessage(l10n, state.failure!))),
            );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.profileMenuEdit),
          centerTitle: false,
          backgroundColor: theme.scaffoldBackgroundColor,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
        ),
        bottomNavigationBar: BottomActionBar(
          child: PrimaryButton(
            label: l10n.editSave,
            isLoading: isSaving,
            onPressed: _save,
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.l,
                children: [
                  // Choosing a photo arrives with the real backend.
                  Column(
                    spacing: AppSpacing.s,
                    children: [
                      Container(
                        width: 104,
                        height: 104,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(
                            AppRadius.medallion,
                          ),
                        ),
                        child: Icon(
                          Icons.photo_camera_outlined,
                          size: 44,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                      Text(
                        l10n.editPhotoTitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge,
                      ),
                      Text(
                        l10n.editPhotoHint,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                  labeled(
                    l10n.fullNameLabel,
                    TextFormField(
                      controller: _nameController,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      validator: validatorFor(Validators.fullName),
                      decoration: decoration(Icons.person_outline),
                    ),
                  ),
                  labeled(
                    l10n.phoneLabel,
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      validator: validatorFor(Validators.phoneRequired),
                      decoration: decoration(Icons.phone_outlined),
                    ),
                  ),
                  labeled(
                    l10n.emailLabel,
                    TextFormField(
                      controller: _emailController,
                      enabled: false,
                      decoration: decoration(
                        Icons.mail_outline,
                        enabled: false,
                      ),
                    ),
                  ),
                  Text(
                    l10n.editEmailLocked,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}