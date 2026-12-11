import 'package:flutter/material.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/donation.dart';
import '../bloc/donation_history/donation_history_cubit.dart';
import '../payment_labels.dart';

/// The donation filters sheet: a status and a date range. Returns the chosen
/// filter when "Show" is pressed, and null if the sheet is dismissed.
Future<DonationFilter?> showDonationFilterSheet(
  BuildContext context, {
  required DonationFilter initial,
  required int Function(DonationFilter filter) countFor,
}) {
  return showModalBottomSheet<DonationFilter>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _DonationFilterSheet(initial: initial, countFor: countFor),
  );
}

class _DonationFilterSheet extends StatefulWidget {
  const _DonationFilterSheet({required this.initial, required this.countFor});

  final DonationFilter initial;
  final int Function(DonationFilter filter) countFor;

  @override
  State<_DonationFilterSheet> createState() => _DonationFilterSheetState();
}

class _DonationFilterSheetState extends State<_DonationFilterSheet> {
  late DonationFilter _draft = widget.initial;

  Future<void> _pickDate({required bool isFrom}) async {
    final now = DateTime.now();
    final current = isFrom ? _draft.from : _draft.to;
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? now,
      firstDate: DateTime(2020),
      lastDate: now,
    );
    if (picked == null) return;
    setState(() {
      _draft = isFrom
          ? _draft.copyWith(from: picked)
          : _draft.copyWith(to: picked);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    Widget statusChip(DonationStatus status) {
      final selected = _draft.status == status;
      return Material(
        color: selected ? scheme.primary : scheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: InkWell(
          onTap: () => setState(() {
            _draft = selected
                ? _draft.copyWith(clearStatus: true)
                : _draft.copyWith(status: status);
          }),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.l,
              vertical: AppSpacing.m,
            ),
            child: Text(
              donationStatusLabel(l10n, status),
              style: theme.textTheme.labelMedium?.copyWith(
                color: selected ? scheme.onPrimary : scheme.onPrimaryContainer,
              ),
            ),
          ),
        ),
      );
    }

    Widget dateField({
      required String label,
      required DateTime? value,
      required bool isFrom,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s,
        children: [
          Text(label, style: theme.textTheme.titleMedium),
          Material(
            color: scheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.m),
              side: BorderSide(color: scheme.outline),
            ),
            child: InkWell(
              onTap: () => _pickDate(isFrom: isFrom),
              borderRadius: BorderRadius.circular(AppRadius.m),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.l,
                  vertical: AppSpacing.m,
                ),
                child: Row(
                  spacing: AppSpacing.m,
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 20),
                    Expanded(
                      child: Text(
                        value == null
                            ? l10n.filtersSelectDate
                            : formatFullDate(context, value),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: value == null
                              ? scheme.onSurfaceVariant
                              : scheme.onSurface,
                        ),
                      ),
                    ),
                    if (value != null)
                      InkResponse(
                        onTap: () => setState(() {
                          _draft = isFrom
                              ? _draft.copyWith(clearFrom: true)
                              : _draft.copyWith(clearTo: true);
                        }),
                        child: const Icon(Icons.close, size: 18),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }

    final count = widget.countFor(_draft);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.l,
          children: [
            Text(
              l10n.filtersDonationsTitle,
              style: theme.textTheme.headlineSmall,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s,
              children: [
                Text(
                  l10n.filtersDonationStatus,
                  style: theme.textTheme.titleMedium,
                ),
                Wrap(
                  spacing: AppSpacing.s,
                  runSpacing: AppSpacing.s,
                  children: [
                    for (final status in DonationStatus.values)
                      statusChip(status),
                  ],
                ),
              ],
            ),
            dateField(
              label: l10n.filtersFromDate,
              value: _draft.from,
              isFrom: true,
            ),
            dateField(
              label: l10n.filtersToDate,
              value: _draft.to,
              isFrom: false,
            ),
            PrimaryButton(
              label: l10n.filtersShowDonations(count),
              onPressed: () => Navigator.of(context).pop(_draft),
            ),
            TextButton(
              onPressed: () => setState(() => _draft = const DonationFilter()),
              child: Text(l10n.casesClearFilters),
            ),
          ],
        ),
      ),
    );
  }
}