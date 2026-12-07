import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/error_view.dart';
import '../../domain/entities/donation.dart';
import '../bloc/donation_history/donation_history_cubit.dart';
import '../payment_labels.dart';
import '../widgets/donation_widgets.dart';

class DonationHistoryScreen extends StatelessWidget {
  const DonationHistoryScreen({super.key});

  Future<void> _pickFilter(BuildContext context) async {
    final cubit = context.read<DonationHistoryCubit>();
    final l10n = AppLocalizations.of(context);
    final options = <DonationStatus?>[null, ...DonationStatus.values];

    final picked = await showModalBottomSheet<({DonationStatus? value})>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.l),
                child: Text(
                  l10n.historyFilterTitle,
                  style: Theme.of(sheetContext).textTheme.titleMedium,
                ),
              ),
              for (final option in options)
                ListTile(
                  title: Text(
                    option == null
                        ? l10n.historyAll
                        : donationStatusLabel(l10n, option),
                  ),
                  trailing: option == cubit.state.filter
                      ? Icon(
                          Icons.check,
                          color: Theme.of(sheetContext).colorScheme.primary,
                        )
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop((value: option)),
                ),
            ],
          ),
        );
      },
    );
    if (picked != null) cubit.setFilter(picked.value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.historyTitle),
        centerTitle: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<DonationHistoryCubit, DonationHistoryState>(
          builder: (context, state) {
            if (state.status == HistoryStatus.failure) {
              return ErrorView(
                message: failureMessage(l10n, state.failure!),
                onRetry: () =>
                    unawaited(context.read<DonationHistoryCubit>().load()),
              );
            }
            if (state.status == HistoryStatus.loading && state.all.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            final cubit = context.read<DonationHistoryCubit>();
            final visible = state.visible;

            return RefreshIndicator(
              onRefresh: cubit.load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.s,
                  AppSpacing.xl,
                  AppSpacing.xxl,
                ),
                children: [
                  Row(
                    spacing: AppSpacing.s,
                    children: [
                      _FilterChip(
                        label: l10n.historyAll,
                        selected: state.filter == null,
                        onTap: () => cubit.setFilter(null),
                      ),
                      _FilterChip(
                        label: state.filter == null
                            ? l10n.historyFilterStatus
                            : donationStatusLabel(l10n, state.filter!),
                        selected: state.filter != null,
                        trailing: Icons.keyboard_arrow_down,
                        onTap: () => unawaited(_pickFilter(context)),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.m),
                  Text(
                    l10n.historySummary(
                      formatEgp(context, state.confirmedTotal),
                      state.confirmedCount,
                    ),
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.l),
                  if (visible.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xxl),
                      child: Column(
                        spacing: AppSpacing.s,
                        children: [
                          Icon(
                            Icons.volunteer_activism_outlined,
                            size: 48,
                            color: scheme.onSurfaceVariant,
                          ),
                          Text(
                            l10n.historyEmptyTitle,
                            style: theme.textTheme.titleMedium,
                          ),
                          Text(
                            l10n.historyEmptyMessage,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    )
                  else
                    for (final donation in visible)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.l),
                        child: _DonationTile(
                          donation: donation,
                          onTap: () => unawaited(
                            context.push(
                              AppRoutes.donationDetailPath(donation.id),
                            ),
                          ),
                        ),
                      ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.trailing,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final foreground = selected ? scheme.onPrimary : scheme.onPrimaryContainer;

    return Material(
      color: selected ? scheme.primary : scheme.primaryContainer,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.l,
            vertical: AppSpacing.m,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.xs,
            children: [
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(color: foreground),
              ),
              if (trailing != null) Icon(trailing, size: 18, color: foreground),
            ],
          ),
        ),
      ),
    );
  }
}

class _DonationTile extends StatelessWidget {
  const _DonationTile({required this.donation, required this.onTap});

  final Donation donation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = donationStatusColors(donation.status);

    return Material(
      color: scheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.l),
        side: BorderSide(color: scheme.outline),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.l),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      formatEgp(context, donation.amount),
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  DonationStatusPill(
                    label: donationStatusLabel(l10n, donation.status),
                    background: colors.background,
                    foreground: colors.text,
                  ),
                ],
              ),
              Text(donation.caseTitle, style: theme.textTheme.titleMedium),
              Text(
                l10n.historyItemMeta(
                  donation.id,
                  formatFullDate(context, donation.createdAt),
                ),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
