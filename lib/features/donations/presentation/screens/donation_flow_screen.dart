import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/utils/localized_messages.dart';
import '../bloc/donation_flow/donation_flow_cubit.dart';
import 'steps/amount_step.dart';
import 'steps/gateway_step.dart';
import 'steps/method_step.dart';
import 'steps/result_step.dart';
import 'steps/review_step.dart';

class DonationFlowScreen extends StatelessWidget {
  const DonationFlowScreen({super.key});

  String _title(AppLocalizations l10n, DonationStep step) {
    return switch (step) {
      DonationStep.amount => l10n.donationTitleAmount,
      DonationStep.method => l10n.donationTitleMethod,
      DonationStep.review => l10n.donationTitleReview,
      DonationStep.gateway => l10n.donationTitleGateway,
      DonationStep.success => l10n.donationTitleSuccess,
      DonationStep.failed => l10n.donationTitleFailed,
      DonationStep.pending => l10n.donationTitlePending,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cubit = context.read<DonationFlowCubit>();

    return BlocConsumer<DonationFlowCubit, DonationFlowState>(
      listenWhen: (previous, current) =>
          current.failure != null && previous.failure != current.failure,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(failureMessage(l10n, state.failure!))),
          );
      },
      builder: (context, state) {
        // On the first step and on result screens, back leaves the flow.
        // On the others, back goes to the previous step.
        return PopScope(
          canPop: state.step == DonationStep.amount || state.isResult,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) cubit.back();
          },
          child: Scaffold(
            appBar: AppBar(
              title: Text(_title(l10n, state.step)),
              centerTitle: false,
              automaticallyImplyLeading: false,
              leading: state.isResult
                  ? null
                  : BackButton(
                      onPressed: () {
                        if (!cubit.back()) context.pop();
                      },
                    ),
              backgroundColor: theme.scaffoldBackgroundColor,
              surfaceTintColor: Colors.transparent,
              scrolledUnderElevation: 0,
            ),
            body: SafeArea(
              top: false,
              child: switch (state.step) {
                DonationStep.amount => const AmountStep(),
                DonationStep.method => const MethodStep(),
                DonationStep.review => const ReviewStep(),
                DonationStep.gateway => const GatewayStep(),
                DonationStep.success ||
                DonationStep.failed ||
                DonationStep.pending =>
                  const ResultStep(),
              },
            ),
          ),
        );
      },
    );
  }
}