import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/l10n/generated/app_localizations.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/app_buttons.dart';
import '../../../../../core/widgets/inline_notice.dart';
import '../../../domain/entities/donation.dart';
import '../../bloc/donation_flow/donation_flow_cubit.dart';
import '../../payment_labels.dart';
import '../../widgets/donation_widgets.dart';

class MethodStep extends StatelessWidget {
  const MethodStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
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
                  spacing: AppSpacing.m,
                  children: [
                    const DonationStepBar(current: 1),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      formatEgp(context, state.amount ?? 0),
                      style: theme.textTheme.headlineSmall,
                    ),
                    for (final method in PaymentMethod.values)
                      _MethodOption(
                        method: method,
                        selected: state.method == method,
                        onTap: () => cubit.selectMethod(method),
                      ),
                    InlineNotice(message: l10n.donationSecureNotice),
                  ],
                ),
              ),
            ),
            StickyAction(
              child: DonateButton(
                label: l10n.donationReviewButton,
                onPressed: cubit.next,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MethodOption extends StatelessWidget {
  const _MethodOption({
    required this.method,
    required this.selected,
    required this.onTap,
  });

  final PaymentMethod method;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Material(
      color: selected ? scheme.primaryContainer : scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.l),
        side: BorderSide(
          color: selected ? scheme.primary : scheme.outline,
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.l),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 76),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: Row(
              spacing: AppSpacing.m,
              children: [
                Icon(
                  selected ? Icons.check_circle : Icons.circle_outlined,
                  size: 20,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        methodTitle(l10n, method),
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        methodSubtitle(l10n, method),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Icon(methodIcon(method), size: 26, color: scheme.primary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}