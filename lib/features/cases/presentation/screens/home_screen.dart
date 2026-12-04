import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../domain/entities/charity_case.dart';
import '../bloc/cases/cases_cubit.dart';
import '../bloc/home/home_cubit.dart';
import '../case_labels.dart';
import '../widgets/case_card.dart';
import '../widgets/case_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final fullName = context.select<AuthSessionCubit, String>(
      (cubit) => cubit.state.user?.fullName ?? '',
    );
    final firstName = fullName.trim().split(' ').first;

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            switch (state.status) {
              case HomeStatus.loading:
                return const Center(child: CircularProgressIndicator());
              case HomeStatus.failure:
                return ErrorView(
                  message: failureMessage(l10n, state.failure!),
                  onRetry: () => unawaited(context.read<HomeCubit>().load()),
                );
              case HomeStatus.loaded:
                final summary = state.summary!;
                return RefreshIndicator(
                  onRefresh: context.read<HomeCubit>().load,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.xl,
                      AppSpacing.l,
                      AppSpacing.xl,
                      AppSpacing.xxl,
                    ),
                    children: [
                      Text(
                        l10n.homeGreeting(firstName),
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: AppSpacing.l),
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
                      const SizedBox(height: AppSpacing.l),
                      Material(
                        color: scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(AppRadius.l),
                        child: InkWell(
                          onTap: () => context.go(AppRoutes.assistant),
                          borderRadius: BorderRadius.circular(AppRadius.l),
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.l),
                            child: Center(
                              child: Text(
                                l10n.homeAssistantPrompt,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: scheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.l),
                      Wrap(
                        spacing: AppSpacing.s,
                        runSpacing: AppSpacing.s,
                        children: [
                          for (final category in CaseCategory.values)
                            CategoryChip(
                              label: categoryLabel(l10n, category),
                              onTap: () {
                                unawaited(
                                  context
                                      .read<CasesCubit>()
                                      .setCategory(category),
                                );
                                context.go(AppRoutes.cases);
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      Text(
                        l10n.homeUrgentTitle,
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.l),
                      for (final item in state.urgentCases) ...[
                        CaseCard(
                          item: item,
                          onTap: () => unawaited(
                            context.push(AppRoutes.caseDetailPath(item.id)),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.l),
                      ],
                    ],
                  ),
                );
            }
          },
        ),
      ),
    );
  }
}