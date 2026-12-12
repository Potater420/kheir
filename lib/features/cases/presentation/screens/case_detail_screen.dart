import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../auth/presentation/require_account.dart';
import '../../domain/entities/charity_case.dart';
import '../bloc/case_detail/case_detail_cubit.dart';
import '../case_labels.dart';
import '../case_title_style.dart';
import '../skeleton_data.dart';
import '../widgets/case_widgets.dart';

class CaseDetailScreen extends StatelessWidget {
  const CaseDetailScreen({super.key});

  /// Guests are asked to sign in first, and come back to this case after.
  Future<void> _donate(BuildContext context, CharityCase item) async {
    final router = GoRouter.of(context);
    final allowed = await requireAccount(
      context,
      returnTo: AppRoutes.caseDetailPath(item.id),
    );
    if (!allowed) return;
    unawaited(router.push<void>(AppRoutes.donatePath(item.id), extra: item));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return BlocBuilder<CaseDetailCubit, CaseDetailState>(
      builder: (context, state) {
        final item = state.item;
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.caseDetailTitle),
            backgroundColor: theme.scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            scrolledUnderElevation: 0,
          ),
          bottomNavigationBar: item == null
              ? null
              : SafeArea(
                  child: Container(
                    color: scheme.surface,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                      vertical: AppSpacing.m,
                    ),
                    child: item.acceptsDonations
                        ? DonateButton(
                            label: l10n.caseDonateLabel,
                            onPressed: () => unawaited(_donate(context, item)),
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: AppSpacing.m,
                            ),
                            child: Text(
                              item.status == CaseStatus.completed
                                  ? l10n.caseCompletedNote
                                  : l10n.caseClosedNote,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                          ),
                  ),
                ),
          body: switch (state.status) {
            CaseDetailStatus.loading => Skeletonizer(
                child: IgnorePointer(
                  child: _Body(item: skeletonCases.first),
                ),
              ),
            CaseDetailStatus.failure => ErrorView(
                failure: state.failure,
                message: failureMessage(l10n, state.failure!),
                onRetry: () => unawaited(context.read<CaseDetailCubit>().load()),
              ),
            CaseDetailStatus.loaded => _Body(item: item!),
          },
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.item});

  final CharityCase item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final badge = statusLabel(l10n, item.status);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.s,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // There are no case photos in the mock data yet.
          Container(
            height: 190,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.l),
            ),
            child: Center(
              child: Icon(
                categoryIcon(item.category),
                size: 64,
                color: scheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.l,
              vertical: AppSpacing.s,
            ),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.verified_outlined,
                  size: 18,
                  color: scheme.onPrimaryContainer,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  l10n.caseVerifiedBadge,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          Text(
            item.title,
            style: caseTitleStyle(context, theme.textTheme.headlineSmall),
          ),
          const SizedBox(height: AppSpacing.s),
          Row(
            children: [
              if (badge != null) ...[
                StatusBadge(
                  label: badge,
                  color: statusColors(
                    item.status == CaseStatus.urgent,
                    item.status == CaseStatus.completed,
                  ),
                ),
                const SizedBox(width: AppSpacing.m),
              ],
              Expanded(
                child: Text(
                  '${categoryLabel(l10n, item.category)} • ${item.city} '
                  '• #${item.code}',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.l),
          Container(
            padding: const EdgeInsets.all(AppSpacing.l),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(AppRadius.l),
              border: Border.all(color: scheme.outline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FundingProgress(value: item.progress),
                const SizedBox(height: AppSpacing.m),
                Text(
                  l10n.caseRaisedOfTarget(
                    formatEgp(context, item.raisedAmount),
                    formatEgp(context, item.targetAmount),
                  ),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.caseRemainingFunded(
                    formatEgp(context, item.remaining),
                    item.percent,
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          Text(
            item.description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          // The case in the beneficiary's own words.
          if (item.story.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            Text(l10n.caseStoryTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.m),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.l),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(AppRadius.l),
                border: Border.all(color: scheme.outline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.m,
                children: [
                  Icon(Icons.format_quote, size: 28, color: scheme.primary),
                  Text(
                    item.story,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                  ),
                  if (item.storyAuthor.isNotEmpty)
                    Text(
                      '— ${item.storyAuthor}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
          if (item.updates.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            Text(l10n.caseUpdatesTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.m),
            for (final update in item.updates)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.s),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: 18,
                      color: AppColors.success,
                    ),
                    const SizedBox(width: AppSpacing.s),
                    Expanded(
                      child: Text(
                        '${formatDay(context, update.date)} • ${update.text}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}