import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/guest_card.dart';
import '../../../../core/widgets/inline_notice.dart';
import '../../../../core/widgets/menu_card.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../../thanks/presentation/bloc/thanks/thanks_cubit.dart';
import '../bloc/profile/profile_cubit.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final user = context.select<AuthSessionCubit, AppUser?>(
      (session) => session.state.user,
    );
    final isGuest = context.select<AuthSessionCubit, bool>(
      (session) => !session.isSignedIn,
    );

    // Guests see an invitation and the settings, nothing personal.
    if (isGuest) {
      return Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.l,
              AppSpacing.xl,
              AppSpacing.xxl,
            ),
            children: [
              Text(l10n.guestProfileTitle, style: theme.textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.xl),
              Center(
                child: CircleAvatar(
                  radius: 48,
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(
                    Icons.favorite_border,
                    size: 44,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const GuestSignInCard(),
              const SizedBox(height: AppSpacing.l),
              MenuCard(
                children: [
                  MenuRow(
                    icon: Icons.settings_outlined,
                    title: l10n.profileMenuSettings,
                    subtitle: l10n.profileMenuSettingsHint,
                    onTap: () => unawaited(context.push(AppRoutes.settings)),
                  ),
                  MenuRow(
                    icon: Icons.help_outline,
                    title: l10n.settingsHelp,
                    onTap: () => unawaited(context.push(AppRoutes.help)),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    final role = switch (user?.type) {
      'donor' => l10n.profileRoleDonor,
      'volunteer' => l10n.profileRoleVolunteer,
      _ => '',
    };

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.l,
            AppSpacing.xl,
            AppSpacing.xxl,
          ),
          children: [
            Text(l10n.profileTitle, style: theme.textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.xl),
            Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: scheme.primaryContainer,
                child: Icon(
                  Icons.person,
                  size: 48,
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            Center(
              child: Text(
                user?.fullName ?? '',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
            ),
            if (role.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.s),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.l,
                    vertical: AppSpacing.s,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    role,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.l),
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                // The tiles are always there, so nothing jumps when the
                // numbers arrive. A dash shows until they do.
                final summary = state.summary;
                return Row(
                  spacing: AppSpacing.m,
                  children: [
                    Expanded(
                      child: _StatTile(
                        value: summary == null
                            ? '—'
                            : formatNumber(summary.totalDonated),
                        caption: l10n.profileStatDonated,
                      ),
                    ),
                    Expanded(
                      child: _StatTile(
                        value: summary == null ? '—' : '${summary.casesCount}',
                        caption: l10n.profileStatCases,
                      ),
                    ),
                    Expanded(
                      child: _StatTile(
                        value:
                            summary == null ? '—' : '${summary.volunteerHours}',
                        caption: l10n.profileStatHours,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.l),
            MenuCard(
              children: [
                MenuRow(
                  icon: Icons.favorite_border,
                  title: l10n.profileMyDonations,
                  subtitle: l10n.profileMenuDonationsHint,
                  onTap: () => unawaited(context.push(AppRoutes.donations)),
                ),
                BlocBuilder<ThanksCubit, ThanksState>(
                  builder: (context, thanks) => MenuRow(
                    icon: Icons.mail_outline,
                    title: l10n.thanksTitle,
                    subtitle: l10n.thanksProfileHint,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppSpacing.s,
                      children: [
                        if (thanks.unreadCount > 0)
                          Badge(label: Text('${thanks.unreadCount}')),
                        Icon(
                          isRtl ? Icons.chevron_left : Icons.chevron_right,
                          size: 20,
                          color: scheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                    onTap: () => unawaited(context.push(AppRoutes.thanks)),
                  ),
                ),
                MenuRow(
                  icon: Icons.person_outline,
                  title: l10n.profileMenuEdit,
                  subtitle: l10n.profileMenuEditHint,
                  onTap: () => unawaited(context.push(AppRoutes.editProfile)),
                ),
                MenuRow(
                  icon: Icons.settings_outlined,
                  title: l10n.profileMenuSettings,
                  subtitle: l10n.profileMenuSettingsHint,
                  onTap: () => unawaited(context.push(AppRoutes.settings)),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            InlineNotice(message: l10n.profileThanks),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.caption});

  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s,
        vertical: AppSpacing.l,
      ),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.l),
      ),
      child: Column(
        spacing: AppSpacing.xs,
        children: [
          Text(value, style: theme.textTheme.titleLarge),
          Text(
            caption,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}