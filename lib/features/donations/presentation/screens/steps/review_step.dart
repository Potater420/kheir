import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/l10n/generated/app_localizations.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/app_buttons.dart';
import '../../../../../core/widgets/inline_notice.dart';
import '../../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../bloc/donation_flow/donation_flow_cubit.dart';
import '../../payment_labels.dart';
import '../../widgets/donation_widgets.dart';

class ReviewStep extends StatelessWidget {
  const ReviewStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final cubit = context.read<DonationFlowCubit>();
    final item = cubit.charityCase;
    final userName = context.select<AuthSessionCubit, String>(
      (session) => session.state.user?.fullName ?? '',
    );

    return BlocBuilder<DonationFlowCubit, DonationFlowState>(
      builder: (context, state) {
        final amount = formatEgp(context, state.amount ?? 0);
        final message = state.message.trim();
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
                    const DonationStepBar(current: 2),
                    Column(
                      spacing: AppSpacing.m,
                      children: [
                        const SizedBox(height: AppSpacing.s),
                        StepMedallion(
                          icon: Icons.favorite_border,
                          background: scheme.primaryContainer,
                          color: scheme.primary,
                        ),
                        Text(
                          l10n.donationReviewHeading,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall,
                        ),
                        Text(
                          l10n.donationReviewSubtitle,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    SurfaceCard(
                      children: [
                        InfoRow(
                          icon: Icons.monitor_heart_outlined,
                          title: l10n.donationRowCase,
                          subtitle: '${item.title} • #${item.code}',
                        ),
                        InfoRow(
                          icon: Icons.payments_outlined,
                          title: l10n.donationRowAmount,
                          subtitle: l10n.donationNoFees(amount),
                        ),
                        InfoRow(
                          icon: Icons.credit_card,
                          title: l10n.donationRowMethod,
                          subtitle: methodTitle(l10n, state.method),
                        ),
                        InfoRow(
                          icon: Icons.person_outline,
                          title: l10n.donationRowDonor,
                          subtitle: state.anonymous
                              ? l10n.donationAnonymousDonor
                              : userName,
                        ),
                      ],
                    ),
                    if (message.isNotEmpty)
                      Text(
                        l10n.donationYourMessage(message),
                        style: theme.textTheme.bodySmall,
                      ),
                    InlineNotice(message: l10n.donationTermsNotice),
                  ],
                ),
              ),
            ),
            StickyAction(
              child: DonateButton(
                label: l10n.donationConfirmPay(amount),
                onPressed: cubit.next,
              ),
            ),
          ],
        );
      },
    );
  }
}