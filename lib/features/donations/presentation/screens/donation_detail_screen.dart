import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/donation.dart';
import '../bloc/donation_detail/donation_detail_cubit.dart';
import '../payment_labels.dart';
import '../skeleton_data.dart';
import '../widgets/donation_widgets.dart';

class DonationDetailScreen extends StatelessWidget {
  const DonationDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return BlocBuilder<DonationDetailCubit, DonationDetailState>(
      builder: (context, state) {
        final donation = state.donation;
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.detailTitle),
            centerTitle: false,
            backgroundColor: theme.scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            scrolledUnderElevation: 0,
          ),
          bottomNavigationBar: donation == null
              ? null
              : SafeArea(
                  child: StickyAction(
                    child: Row(
                      spacing: AppSpacing.m,
                      children: [
                        Expanded(
                          flex: 3,
                          // Receipt files arrive with the real backend.
                          child: PrimaryButton(
                            label: l10n.detailDownload,
                            onPressed: () {},
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: SecondaryButton(
                            label: l10n.detailShare,
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          body: SafeArea(
            child: switch (state.status) {
              DonationDetailStatus.loading => Skeletonizer(
                  child: IgnorePointer(
                    child: _Body(donation: skeletonDonations.first),
                  ),
                ),
              DonationDetailStatus.failure => ErrorView(
                  failure: state.failure,
                  message: failureMessage(l10n, state.failure!),
                  onRetry: () =>
                      unawaited(context.read<DonationDetailCubit>().load()),
                ),
              DonationDetailStatus.loaded => _Body(donation: donation!),
            },
          ),
        );
      },
    );
  }
}

typedef _TimelineStep = ({
  String title,
  String detail,
  IconData icon,
  Color background,
  Color color,
});

class _Body extends StatelessWidget {
  const _Body({required this.donation});

  final Donation donation;

  List<_TimelineStep> _steps(BuildContext context, AppLocalizations l10n) {
    final scheme = Theme.of(context).colorScheme;
    String when(Duration after) =>
        formatDateTime(context, donation.createdAt.add(after));

    _TimelineStep done(String title, Duration after) => (
          title: title,
          detail: when(after),
          icon: Icons.check,
          background: scheme.primaryContainer,
          color: scheme.primary,
        );
    _TimelineStep waiting(String title, String detail) => (
          title: title,
          detail: detail,
          icon: Icons.schedule,
          background: AppColors.donateSubtle,
          color: AppColors.donate,
        );

    final created = done(l10n.timelineCreated, Duration.zero);
    final paid = done(l10n.timelineDone, const Duration(minutes: 1));

    return switch (donation.status) {
      DonationStatus.confirmed => [
          created,
          paid,
          done(l10n.timelineReceived, const Duration(minutes: 30)),
          waiting(l10n.timelineDelivered, l10n.timelineDeliveredNext),
        ],
      DonationStatus.pending => [
          created,
          waiting(l10n.timelineAwaiting, l10n.timelineAwaitingHint),
        ],
      DonationStatus.failed => [
          created,
          (
            title: l10n.timelineFailed,
            detail: when(const Duration(minutes: 1)),
            icon: Icons.close,
            background: AppColors.dangerSubtle,
            color: AppColors.danger,
          ),
        ],
      DonationStatus.refunded => [
          created,
          paid,
          done(l10n.timelineRefunded, const Duration(days: 3)),
        ],
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = donationStatusColors(donation.status);
    final steps = _steps(context, l10n);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.m,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.l,
        children: [
          SurfaceCard(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DonationStatusPill(
                    label: donationStatusLabel(l10n, donation.status),
                    background: colors.background,
                    foreground: colors.text,
                  ),
                  Text('#${donation.id}', style: theme.textTheme.bodySmall),
                ],
              ),
              Text(
                formatEgp(context, donation.amount),
                style: theme.textTheme.displaySmall,
              ),
              Text(donation.caseTitle, style: theme.textTheme.titleMedium),
              Text(
                l10n.detailCharityLine(donation.caseCode),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          Text(l10n.detailJourney, style: theme.textTheme.titleLarge),
          SurfaceCard(
            children: [
              for (final step in steps)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.m,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: step.background,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(step.icon, size: 18, color: step.color),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            step.title,
                            style: theme.textTheme.titleMedium,
                          ),
                          Text(step.detail, style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
          Text(
            l10n.detailPaidLine(
              methodTitle(l10n, donation.method),
              formatFullDate(context, donation.createdAt),
            ),
            style: theme.textTheme.bodySmall,
          ),
          // Support requests arrive with the help and contact screens.
          SecondaryButton(label: l10n.detailQuestion, onPressed: () {}),
        ],
      ),
    );
  }
}