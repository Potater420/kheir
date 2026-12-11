import 'package:flutter/material.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/charity_case.dart';
import '../case_labels.dart';
import '../case_title_style.dart';
import 'case_widgets.dart';

/// A case in a list: category and city, status, title, progress and amounts.
class CaseCard extends StatelessWidget {
  const CaseCard({required this.item, required this.onTap, super.key});

  final CharityCase item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final badge = statusLabel(l10n, item.status);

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
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${categoryLabel(l10n, item.category)} • ${item.city}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  if (badge != null)
                    StatusBadge(
                      label: badge,
                      color: statusColors(
                        item.status == CaseStatus.urgent,
                        item.status == CaseStatus.completed,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.s),
              Text(
                item.title,
                style: caseTitleStyle(context, theme.textTheme.titleMedium),
              ),
              const SizedBox(height: AppSpacing.m),
              FundingProgress(value: item.progress),
              const SizedBox(height: AppSpacing.m),
              Text(
                l10n.caseRaisedOfTarget(
                  formatEgp(context, item.raisedAmount),
                  formatEgp(context, item.targetAmount),
                ),
                style: theme.textTheme.labelMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.caseRemainingFunded(
                  formatEgp(context, item.remaining),
                  item.percent,
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}