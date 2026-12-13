import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../../notifications/presentation/bloc/notifications/notifications_cubit.dart';
import '../../../thanks/presentation/widgets/thanks_home_card.dart';
import '../../domain/entities/charity_case.dart';
import '../../domain/entities/impact_summary.dart';
import '../bloc/cases/cases_cubit.dart';
import '../bloc/home/home_cubit.dart';
import '../case_labels.dart';
import '../skeleton_data.dart';
import '../widgets/case_card.dart';
import '../widgets/case_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final fullName = context.select<AuthSessionCubit, String>(
      (cubit) => cubit.state.user?.fullName ?? '',
    );
    final isGuest = context.select<AuthSessionCubit, bool>(
      (cubit) => !cubit.isSignedIn,
    );
    final firstName = fullName.trim().split(' ').first;

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            switch (state.status) {
              case HomeStatus.loading:
                return Skeletonizer(
                  child: IgnorePointer(
                    child: _HomeBody(
                      firstName: firstName,
                      isGuest: isGuest,
                      summary: skeletonImpact,
                      cases: skeletonCases.take(2).toList(),
                    ),
                  ),
                );
              case HomeStatus.failure:
                return ErrorView(
                  failure: state.failure,
                  message: failureMessage(l10n, state.failure!),
                  onRetry: () => unawaited(context.read<HomeCubit>().load()),
                );
              case HomeStatus.loaded:
                return RefreshIndicator(
                  onRefresh: context.read<HomeCubit>().load,
                  child: _HomeBody(
                    firstName: firstName,
                    isGuest: isGuest,
                    summary: state.summary!,
                    cases: state.urgentCases,
                  ),
                );
            }
          },
        ),
      ),
    );
  }
}

/// The home content. The loading skeleton draws this same widget with
/// made-up data, so the two always match.
class _HomeBody extends StatelessWidget {
  const _HomeBody({
    required this.firstName,
    required this.isGuest,
    required this.summary,
    required this.cases,
  });

  final String firstName;
  final bool isGuest;
  final ImpactSummary summary;
  final List<CharityCase> cases;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.l,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                isGuest ? l10n.homeGreetingGuest : l10n.homeGreeting(firstName),
                style: theme.textTheme.headlineSmall,
              ),
            ),
            // Notifications belong to an account, so guests have no bell.
            if (!isGuest)
              BlocBuilder<NotificationsCubit, NotificationsState>(
                builder: (context, notifications) => IconButton(
                  tooltip: l10n.notificationsTitle,
                  onPressed: () =>
                      unawaited(context.push(AppRoutes.notifications)),
                  icon: Badge(
                    isLabelVisible: notifications.unreadCount > 0,
                    label: Text('${notifications.unreadCount}'),
                    child: const Icon(Icons.notifications_none, size: 26),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.l),
        if (isGuest)
          const _GuestCard()
        else
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(AppRadius.xl),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeImpactTitle,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.onBrandMuted,
                  ),
                ),
                const SizedBox(height: AppSpacing.s),
                Text(
                  formatEgp(context, summary.totalDonated),
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: scheme.onPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.s),
                Text(
                  l10n.homeImpactDetail(
                    summary.casesCount,
                    summary.volunteerHours,
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.onBrandMuted,
                  ),
                ),
              ],
            ),
          ),
        // The newest unread thank-you from someone the donor helped.
        if (!isGuest) const ThanksHomeCard(),
        const SizedBox(height: AppSpacing.l),
        _AssistantPrompt(
          label: l10n.homeAssistantPrompt,
          onTap: () => context.go(AppRoutes.assistant),
        ),
        const SizedBox(height: AppSpacing.l),
        // One horizontal row, like the cases screen, instead of a Wrap that
        // spills onto a second line.
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: CaseCategory.values.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s),
            itemBuilder: (context, index) {
              final category = CaseCategory.values[index];
              return CategoryChip(
                label: categoryLabel(l10n, category),
                onTap: () {
                  unawaited(
                    context.read<CasesCubit>().setCategory(category),
                  );
                  context.go(AppRoutes.cases);
                },
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        Text(l10n.homeUrgentTitle, style: theme.textTheme.titleLarge),
        const SizedBox(height: AppSpacing.l),
        for (final item in cases) ...[
          CaseCard(
            item: item,
            onTap: () => unawaited(
              context.push(AppRoutes.caseDetailPath(item.id)),
            ),
          ),
          const SizedBox(height: AppSpacing.l),
        ],
      ],
    );
  }
}

/// "Be part of the story": replaces the impact card for guests.
class _GuestCard extends StatelessWidget {
  const _GuestCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.m),
    );

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.m,
        children: [
          Text(
            l10n.guestCardTitle,
            style: theme.textTheme.titleLarge?.copyWith(
              color: scheme.onPrimary,
            ),
          ),
          Text(
            l10n.guestCardMessage,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.onBrandMuted,
            ),
          ),
          Row(
            spacing: AppSpacing.m,
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: () => unawaited(context.push(AppRoutes.login)),
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.onPrimary,
                    foregroundColor: scheme.primary,
                    minimumSize: const Size.fromHeight(48),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.m,
                    ),
                    shape: shape,
                    textStyle: theme.textTheme.labelLarge,
                  ),
                  // Shrinks a long label to fit on one line.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: ButtonLabel(l10n.loginButton),
                  ),
                ),
              ),
              Expanded(
                child: OutlinedButton(
                  onPressed: () =>
                      unawaited(context.push(AppRoutes.register)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.onPrimary,
                    side: BorderSide(color: scheme.onPrimary),
                    minimumSize: const Size.fromHeight(48),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.m,
                    ),
                    shape: shape,
                    textStyle: theme.textTheme.labelLarge,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: ButtonLabel(l10n.guestSignUp),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// "Ask the assistant" quick prompt. Figma "Quick assistant prompt": sparkles
/// at the start, bold label, chevron at the end, 12 padding, 12 radius,
/// 48 minimum height.
class _AssistantPrompt extends StatelessWidget {
  const _AssistantPrompt({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final radius = BorderRadius.circular(AppRadius.m);

    return Material(
      color: scheme.primaryContainer,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.m),
            child: Row(
              children: [
                Icon(LucideIcons.sparkles, size: 22, color: scheme.primary),
                const SizedBox(width: AppSpacing.s),
                Expanded(
                  child: Text(label, style: theme.textTheme.labelMedium),
                ),
                const SizedBox(width: AppSpacing.s),
                Icon(
                  isRtl ? LucideIcons.chevronLeft : LucideIcons.chevronRight,
                  size: 18,
                  color: scheme.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}