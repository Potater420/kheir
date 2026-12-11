import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/case_filter.dart';
import '../../domain/entities/charity_case.dart';
import '../case_labels.dart';
import 'case_widgets.dart';

/// The case filters sheet. Returns the chosen filter when "Show" is pressed,
/// and null if the sheet is dismissed. [countFor] tells how many cases a
/// filter would show, so the button can say it.
Future<CaseFilter?> showCaseFilterSheet(
  BuildContext context, {
  required CaseFilter initial,
  required Future<int?> Function(CaseFilter filter) countFor,
}) {
  return showModalBottomSheet<CaseFilter>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _CaseFilterSheet(initial: initial, countFor: countFor),
  );
}

class _CaseFilterSheet extends StatefulWidget {
  const _CaseFilterSheet({required this.initial, required this.countFor});

  final CaseFilter initial;
  final Future<int?> Function(CaseFilter filter) countFor;

  @override
  State<_CaseFilterSheet> createState() => _CaseFilterSheetState();
}

class _CaseFilterSheetState extends State<_CaseFilterSheet> {
  late CaseFilter _draft = widget.initial;
  late final TextEditingController _amount = TextEditingController(
    text: widget.initial.maxRemaining?.toString() ?? '',
  );
  int? _count;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_refreshCount());
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _set(CaseFilter filter) {
    setState(() => _draft = filter);
    unawaited(_refreshCount());
  }

  Future<void> _refreshCount() async {
    final request = ++_request;
    final count = await widget.countFor(_draft);
    if (mounted && request == _request) setState(() => _count = count);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    Widget section(String title, List<Widget> chips) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          Wrap(spacing: AppSpacing.s, runSpacing: AppSpacing.s, children: chips),
        ],
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.l,
            children: [
              Text(
                l10n.filtersCasesTitle,
                style: theme.textTheme.headlineSmall,
              ),
              section(l10n.filtersCategory, [
                for (final category in CaseCategory.values)
                  CategoryChip(
                    label: categoryLabel(l10n, category),
                    selected: _draft.category == category,
                    // Tapping the chosen one again clears it.
                    onTap: () => _set(
                      _draft.category == category
                          ? _draft.copyWith(clearCategory: true)
                          : _draft.copyWith(category: category),
                    ),
                  ),
              ]),
              section(l10n.filtersPriority, [
                CategoryChip(
                  label: l10n.filtersAllCases,
                  selected: !_draft.urgentOnly,
                  onTap: () => _set(_draft.copyWith(urgentOnly: false)),
                ),
                CategoryChip(
                  label: l10n.filtersUrgentOnly,
                  selected: _draft.urgentOnly,
                  onTap: () => _set(_draft.copyWith(urgentOnly: true)),
                ),
              ]),
              section(l10n.filtersFunding, [
                for (final funding in CaseFunding.values)
                  CategoryChip(
                    label: switch (funding) {
                      CaseFunding.active => l10n.filtersActive,
                      CaseFunding.completed => l10n.statusCompleted,
                      CaseFunding.closed => l10n.statusClosed,
                    },
                    selected: _draft.funding == funding,
                    onTap: () => _set(
                      _draft.funding == funding
                          ? _draft.copyWith(clearFunding: true)
                          : _draft.copyWith(funding: funding),
                    ),
                  ),
              ]),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.s,
                children: [
                  Text(
                    l10n.filtersMaxRemaining,
                    style: theme.textTheme.titleMedium,
                  ),
                  TextField(
                    controller: _amount,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(7),
                    ],
                    onChanged: (value) {
                      final amount = int.tryParse(value);
                      _set(
                        amount == null
                            ? _draft.copyWith(clearMaxRemaining: true)
                            : _draft.copyWith(maxRemaining: amount),
                      );
                    },
                    decoration: InputDecoration(
                      hintText: l10n.filtersAnyAmount,
                      prefixIcon: const Icon(Icons.payments_outlined),
                      suffixText: l10n.currencyEgp,
                      filled: true,
                      fillColor: theme.colorScheme.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.m),
                      ),
                    ),
                  ),
                ],
              ),
              PrimaryButton(
                label: _count == null
                    ? l10n.filtersShowResults
                    : l10n.filtersShowCases(_count!),
                onPressed: () => Navigator.of(context).pop(_draft),
              ),
              TextButton(
                onPressed: () {
                  _amount.clear();
                  _set(const CaseFilter());
                },
                child: Text(l10n.casesClearFilters),
              ),
            ],
          ),
        ),
      ),
    );
  }
}