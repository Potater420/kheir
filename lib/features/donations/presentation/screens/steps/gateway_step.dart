import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/l10n/generated/app_localizations.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/app_buttons.dart';
import '../../../../../core/widgets/inline_notice.dart';
import '../../../domain/entities/donation.dart';
import '../../bloc/donation_flow/donation_flow_cubit.dart';
import '../../widgets/donation_widgets.dart';

/// Stands in for the payment provider's own page. A real gateway replaces
/// the button's action later (a browser page that returns to the app).
class GatewayStep extends StatefulWidget {
  const GatewayStep({super.key});

  @override
  State<GatewayStep> createState() => _GatewayStepState();
}

class _GatewayStepState extends State<GatewayStep> {
  DonationStatus _outcome = DonationStatus.confirmed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final cubit = context.read<DonationFlowCubit>();

    return BlocBuilder<DonationFlowCubit, DonationFlowState>(
      builder: (context, state) {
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
                    InlineNotice(message: l10n.gatewayExternalNotice),
                    SurfaceCard(
                      children: [
                        Row(
                          spacing: AppSpacing.s,
                          children: [
                            Icon(
                              Icons.lock_outline,
                              size: 24,
                              color: scheme.primary,
                            ),
                            Text(
                              l10n.gatewaySecurePayment,
                              style: theme.textTheme.titleMedium,
                            ),
                          ],
                        ),
                        Text(
                          l10n.gatewayBeneficiary,
                          style: theme.textTheme.bodySmall,
                        ),
                        Text(
                          formatEgp(context, state.amount ?? 0),
                          style: theme.textTheme.displaySmall,
                        ),
                        Center(
                          child: Column(
                            spacing: AppSpacing.m,
                            children: [
                              StepMedallion(
                                icon: Icons.open_in_new,
                                background: scheme.primaryContainer,
                                color: scheme.primary,
                              ),
                              Text(
                                l10n.gatewayAreaTitle,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineSmall,
                              ),
                              Text(
                                l10n.gatewayAreaMessage,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        DonateButton(
                          label: l10n.gatewayContinue,
                          isLoading: state.isProcessing,
                          onPressed: () => cubit.pay(mockOutcome: _outcome),
                        ),
                      ],
                    ),
                    // Debug builds only: choose how the fake payment ends.
                    if (kDebugMode)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: AppSpacing.s,
                        children: [
                          Text(
                            'Test outcome (debug builds only)',
                            style: theme.textTheme.labelSmall,
                          ),
                          SegmentedButton<DonationStatus>(
                            segments: const [
                              ButtonSegment(
                                value: DonationStatus.confirmed,
                                label: Text('Success'),
                              ),
                              ButtonSegment(
                                value: DonationStatus.failed,
                                label: Text('Failed'),
                              ),
                              ButtonSegment(
                                value: DonationStatus.pending,
                                label: Text('Pending'),
                              ),
                            ],
                            selected: {_outcome},
                            onSelectionChanged: (selection) =>
                                setState(() => _outcome = selection.first),
                          ),
                        ],
                      ),
                    Text(
                      l10n.gatewayReturnNote,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            StickyAction(
              child: GhostButton(
                label: l10n.gatewayBackWithoutPaying,
                onPressed: state.isProcessing ? null : cubit.back,
              ),
            ),
          ],
        );
      },
    );
  }
}