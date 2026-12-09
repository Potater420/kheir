import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

/// The pill under the home header and above the cases list.
class CategoryChip extends StatelessWidget {
  const CategoryChip({
    required this.label,
    required this.onTap,
    super.key,
    this.selected = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Material(
      color: selected ? scheme.primary : scheme.primaryContainer,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.m,
            vertical: AppSpacing.m,
          ),
          child: Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: selected ? scheme.onPrimary : scheme.onPrimaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}

/// "Urgent", "Completed" or "Closed".
class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.label, required this.color, super.key});

  final String label;
  final ({Color background, Color text}) color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.l,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        // Splits the extra line height evenly above and below, so Arabic text
        // sits in the middle of the pill.
        textHeightBehavior: const TextHeightBehavior(
          applyHeightToFirstAscent: false,
          applyHeightToLastDescent: false,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: color.text, height: 1.2),
      ),
    );
  }
}

/// Badge colors for each status, from the Figma status tokens.
({Color background, Color text}) statusColors(bool urgent, bool completed) {
  if (urgent) {
    return (background: AppColors.dangerSubtle, text: AppColors.onDangerSubtle);
  }
  if (completed) {
    return (
      background: AppColors.successSubtle,
      text: AppColors.onSuccessSubtle,
    );
  }
  return (background: AppColors.border, text: AppColors.textSecondary);
}

/// The teal funding bar. It fills from the right in Arabic.
class FundingProgress extends StatelessWidget {
  const FundingProgress({required this.value, super.key});

  final double value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LinearProgressIndicator(
      value: value,
      minHeight: 8,
      color: scheme.primary,
      backgroundColor: scheme.outline,
      borderRadius: BorderRadius.circular(AppRadius.pill),
    );
  }
}
