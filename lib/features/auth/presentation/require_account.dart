import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/primary_button.dart';
import 'bloc/auth_session/auth_session_cubit.dart';

enum _GateChoice { login, register }

/// Call this before anything that needs an account (like donating).
/// Returns true if the person is signed in. If not, it shows a "Sign in to
/// continue" sheet and returns false. After they sign in or sign up, they
/// come back to [returnTo].
Future<bool> requireAccount(
  BuildContext context, {
  required String returnTo,
}) async {
  final session = context.read<AuthSessionCubit>();
  if (session.isSignedIn) return true;

  final router = GoRouter.of(context);
  final choice = await showModalBottomSheet<_GateChoice>(
    context: context,
    builder: (sheetContext) {
      final l10n = AppLocalizations.of(sheetContext);
      final theme = Theme.of(sheetContext);
      final scheme = theme.colorScheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.m,
            children: [
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                  ),
                  child: Icon(
                    Icons.favorite_border,
                    size: 36,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
              Text(
                l10n.guestGateTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              Text(
                l10n.guestGateMessage,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.s),
              PrimaryButton(
                label: l10n.loginButton,
                onPressed: () =>
                    Navigator.of(sheetContext).pop(_GateChoice.login),
              ),
              SecondaryButton(
                label: l10n.registerButton,
                onPressed: () =>
                    Navigator.of(sheetContext).pop(_GateChoice.register),
              ),
              GhostButton(
                label: l10n.guestNotNow,
                onPressed: () => Navigator.of(sheetContext).pop(),
              ),
            ],
          ),
        ),
      );
    },
  );

  if (choice == null) return false;
  session.setReturnTo(returnTo);
  unawaited(
    router.push<void>(
      choice == _GateChoice.login ? AppRoutes.login : AppRoutes.register,
    ),
  );
  return false;
}

/// After a successful sign-in or sign-up: open the home screen, and on top
/// of it the screen the person came from (for example the case they wanted
/// to donate to).
void finishSignIn(BuildContext context) {
  final session = context.read<AuthSessionCubit>();
  final target = session.takeReturnTo();
  final router = GoRouter.of(context);
  router.go(AppRoutes.home);
  if (target != null && target != AppRoutes.home) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(router.push<void>(target)),
    );
  }
}