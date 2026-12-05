import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';

/// Temporary profile tab: who is signed in, and sign out. The full profile
/// and settings are built in Phase 7.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final user = context.select<AuthSessionCubit, dynamic>(
      (cubit) => cubit.state.user,
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.navProfile, style: theme.textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.xxl),
              Center(
                child: CircleAvatar(
                  radius: 44,
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(Icons.person, size: 44, color: scheme.primary),
                ),
              ),
              const SizedBox(height: AppSpacing.l),
              Center(
                child: Text(
                  (user?.fullName as String?) ?? '',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Center(
                child: Text(
                  (user?.email as String?) ?? '',
                  style: theme.textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              SecondaryButton(
                label: l10n.profileMyDonations,
                onPressed: () => unawaited(context.push(AppRoutes.donations)),
              ),
              const Spacer(),
              PrimaryButton(
                label: l10n.logoutButton,
                onPressed: () =>
                    unawaited(context.read<AuthSessionCubit>().signOut()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
