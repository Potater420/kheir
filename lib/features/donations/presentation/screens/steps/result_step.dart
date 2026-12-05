import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/l10n/generated/app_localizations.dart';
import '../../../../../core/router/app_router.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/app_buttons.dart';
import '../../../../../core/widgets/inline_notice.dart';
import '../../../../../core/widgets/primary_button.dart';
import '../../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../bloc/donation_flow/donation_flow_cubit.dart';
import '../../payment_labels.dart';
import '../../widgets/donation_widgets.dart';

/// Success, failed and pending share one layout with different content.
class ResultStep extends StatelessWidget {
  const ResultStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final cubit = context.read<DonationFlowCubit>();
    final state = context.watch<DonationFlowCubit>().state;
    final donation = state.donation!;
    final item = cubit.charityCase;
    final amount = formatEgp(context, donation.amount);
    final userName = context.select<AuthSessionCubit, String>(
      (session) => session.state.user?.fullName ?? '',
    );
    final step = state.step;

    final Color medallionBackground;
    final Color medallionColor;
    final IconData icon;
    final String heading;
    final String message;
    final String pillLabel;
    final Color pillBackground;
    final Color pillForeground;
    switch (step) {
      case DonationStep.success:
        medallionBackground = scheme.primaryContainer;
        medallionColor = scheme.primary;
        icon = Icons.check_circle_outline;
        heading = l10n.donationSuccessHeading(amount);
        message = l10n.donationSuccessMessage;
        pillLabel = l10n.donationStatusConfirmed;
        pillBackground = AppColors.successSubtle;
        pillForeground = AppColors.onSuccessSubtle;
      case DonationStep.failed:
        medallionBackground = AppColors.dangerSubtle;
        medallionColor = AppColors.danger;
        icon = Icons.cancel_outlined;
        heading = l10n.donationFailedHeading;
        message = l10n.donationFailedMessage(amount);
        pillLabel = l10n.donationStatusFailed;
        pillBackground = AppColors.dangerSubtle;
        pillForeground = AppColors.onDangerSubtle;
      case DonationStep.amount ||
          DonationStep.method ||
          DonationStep.review ||
          DonationStep.gateway ||
          DonationStep.pending:
        medallionBackground = AppColors.donateSubtle;
        medallionColor = AppColors.donate;
        icon = Icons.schedule;
        heading = l10n.donationPendingHeading;
        message = l10n.donationPendingMessage(amount);
        pillLabel = l10n.donationStatusPending;
        pillBackground = AppColors.donateSubtle;
        pillForeground = AppColors.onDonateSubtle;
    }

    final pill = DonationStatusPill(
      label: pillLabel,
      background: pillBackground,
      foreground: pillForeground,
    );
    final date = formatFullDate(context, donation.createdAt);

    final List<Widget> card;
    switch (step) {
      case DonationStep.success:
        card = [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              pill,
              Text(
                l10n.donationReceiptNumber(donation.id),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          Center(child: Text(amount, style: theme.textTheme.displaySmall)),
          Center(child: Text(item.title, style: theme.textTheme.titleMedium)),
          Text(
            formatDateTime(context, donation.createdAt),
            style: theme.textTheme.bodySmall,
          ),
          Text(
            l10n.donationPaidVia(methodTitle(l10n, donation.method)),
            style: theme.textTheme.bodySmall,
          ),
          Text(
            donation.anonymous
                ? l10n.donationAnonymousDonor
                : l10n.donationDonatedAs(userName),
            style: theme.textTheme.bodySmall,
          ),
        ];
      case DonationStep.failed:
        card = [
          Text(item.title, style: theme.textTheme.titleMedium),
          Text(
            l10n.donationAttempt(donation.id, date),
            style: theme.textTheme.bodySmall,
          ),
          pill,
        ];
      case DonationStep.amount ||
          DonationStep.method ||
          DonationStep.review ||
          DonationStep.gateway ||
          DonationStep.pending:
        card = [
          Text(item.title, style: theme.textTheme.titleMedium),
          Text(
            l10n.donationOrder(donation.id, date),
            style: theme.textTheme.bodySmall,
          ),
          pill,
        ];
    }

    void goHome() => context.go(AppRoutes.home);

    // Replaces the donation flow with the donation's tracking screen, so
    // going back returns to the case instead of to the finished flow.
        void track() =>
        context.pushReplacement(AppRoutes.donationDetailPath(donation.id));

    final List<Widget> actions;
    final Widget sticky;
    switch (step) {
      case DonationStep.success:
        actions = [
          // Sharing a receipt arrives with the real backend.
          SecondaryButton(label: l10n.donationShareReceipt, onPressed: () {}),
          GhostButton(label: l10n.donationBackHome, onPressed: goHome),
        ];
        sticky = PrimaryButton(label: l10n.donationTrack, onPressed: track);
      case DonationStep.failed:
        actions = [
          SecondaryButton(
            label: l10n.donationChangeMethod,
            onPressed: cubit.changeMethod,
          ),
          GhostButton(label: l10n.donationContactSupport, onPressed: () {}),
        ];
        sticky = DonateButton(
          label: l10n.donationTryAgain,
          onPressed: cubit.tryAgain,
        );
      case DonationStep.amount ||
          DonationStep.method ||
          DonationStep.review ||
          DonationStep.gateway ||
          DonationStep.pending:
        actions = [
          InlineNotice(message: l10n.donationPendingNotice),
          GhostButton(label: l10n.donationBackHome, onPressed: goHome),
        ];
        sticky = PrimaryButton(
          label: l10n.donationFollowStatus,
          onPressed: track,
        );
    }

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.m,
              AppSpacing.xl,
              AppSpacing.l,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.l,
              children: [
                Column(
                  spacing: AppSpacing.m,
                  children: [
                    const SizedBox(height: AppSpacing.m),
                    StepMedallion(
                      icon: icon,
                      background: medallionBackground,
                      color: medallionColor,
                    ),
                    Text(
                      heading,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineSmall,
                    ),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SurfaceCard(children: card),
                ...actions,
              ],
            ),
          ),
        ),
        StickyAction(child: sticky),
      ],
    );
  }
}
