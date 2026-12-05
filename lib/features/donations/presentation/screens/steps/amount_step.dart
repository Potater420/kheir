import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/l10n/generated/app_localizations.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/app_buttons.dart';
import '../../../../../core/widgets/inline_notice.dart';
import '../../../../cases/presentation/case_labels.dart';
import '../../bloc/donation_flow/donation_flow_cubit.dart';
import '../../widgets/donation_widgets.dart';

class AmountStep extends StatefulWidget {
  const AmountStep({super.key});

  @override
  State<AmountStep> createState() => _AmountStepState();
}

class _AmountStepState extends State<AmountStep> {
  static const _presets = [100, 200, 500, 1000];

  late final TextEditingController _amountController;
  late final TextEditingController _messageController;
  bool _touched = false;

  @override
  void initState() {
    super.initState();
    final state = context.read<DonationFlowCubit>().state;
    _amountController = TextEditingController(
      text: state.amount?.toString() ?? '',
    );
    _messageController = TextEditingController(text: state.message);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _selectPreset(int value) {
    final text = '$value';
    _amountController.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    setState(() => _touched = true);
    context.read<DonationFlowCubit>().setAmount(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final cubit = context.read<DonationFlowCubit>();
    final item = cubit.charityCase;

    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.m),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return BlocBuilder<DonationFlowCubit, DonationFlowState>(
      builder: (context, state) {
        final valid = cubit.isAmountValid(state.amount);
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
                    const DonationStepBar(current: 0),
                    SurfaceCard(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.m,
                            vertical: AppSpacing.s,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(
                              AppRadius.pill,
                            ),
                          ),
                          child: Text(
                            l10n.donationCaseChip(
                              categoryLabel(l10n, item.category),
                              item.code,
                            ),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                        ),
                        Text(item.title, style: theme.textTheme.titleMedium),
                        Text(
                          l10n.donationRemainingOfTarget(
                            formatEgp(context, item.remaining),
                            formatEgp(context, item.targetAmount),
                          ),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                    Text(
                      l10n.donationHowMuch,
                      style: theme.textTheme.titleLarge,
                    ),
                    Row(
                      spacing: AppSpacing.s,
                      children: [
                        for (final preset in _presets)
                          Expanded(
                            child: _AmountOption(
                              value: preset,
                              selected: state.amount == preset,
                              enabled: preset <= cubit.maxAmount,
                              onTap: () => _selectPreset(preset),
                            ),
                          ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.s,
                      children: [
                        Text(
                          l10n.donationOtherAmount,
                          style: theme.textTheme.labelMedium,
                        ),
                        TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(7),
                          ],
                          onChanged: (value) {
                            setState(() => _touched = true);
                            cubit.setAmount(int.tryParse(value));
                          },
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.payments_outlined),
                            suffixText: l10n.currencyEgp,
                            errorText: _touched && !valid
                                ? l10n.donationAmountRange(
                                    formatEgp(context, cubit.minAmount),
                                    formatEgp(context, cubit.maxAmount),
                                  )
                                : null,
                            filled: true,
                            fillColor: scheme.surface,
                            border: border(scheme.outline),
                            enabledBorder: border(scheme.outline),
                            focusedBorder: border(scheme.primary, 2),
                            errorBorder: border(scheme.error),
                            focusedErrorBorder: border(scheme.error, 2),
                          ),
                        ),
                      ],
                    ),
                    SurfaceCard(
                      children: [
                        Row(
                          spacing: AppSpacing.m,
                          children: [
                            Switch(
                              value: state.anonymous,
                              onChanged: (value) =>
                                  cubit.setAnonymous(value: value),
                            ),
                            Expanded(
                              child: Text(
                                l10n.donationAnonymous,
                                style: theme.textTheme.labelMedium,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          l10n.donationAnonymousNote,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.s,
                      children: [
                        Text(
                          l10n.donationMessageLabel,
                          style: theme.textTheme.labelMedium,
                        ),
                        TextField(
                          controller: _messageController,
                          maxLength: 200,
                          onChanged: cubit.setMessage,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            counterText: '',
                            prefixIcon: const Icon(Icons.chat_bubble_outline),
                            filled: true,
                            fillColor: scheme.surface,
                            border: border(scheme.outline),
                            enabledBorder: border(scheme.outline),
                            focusedBorder: border(scheme.primary, 2),
                          ),
                        ),
                      ],
                    ),
                    InlineNotice(message: l10n.donationAmountNotice),
                  ],
                ),
              ),
            ),
            StickyAction(
              child: DonateButton(
                label: l10n.donationContinue(
                  formatEgp(context, state.amount ?? 0),
                ),
                onPressed: valid ? cubit.next : null,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AmountOption extends StatelessWidget {
  const _AmountOption({
    required this.value,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final int value;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: selected ? scheme.primary : scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.m),
          side: BorderSide(color: selected ? scheme.primary : scheme.outline),
        ),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(AppRadius.m),
          child: SizedBox(
            height: 52,
            child: Center(
              child: Text(
                formatNumber(value),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: selected ? scheme.onPrimary : scheme.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}