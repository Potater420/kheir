import 'package:flutter/material.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';

/// The three bars at the top: amount, payment, confirmation.
class DonationStepBar extends StatelessWidget {
  const DonationStepBar({required this.current, super.key});

  /// 0 = amount, 1 = payment, 2 = confirmation.
  final int current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final labels = [
      l10n.donationStepAmount,
      l10n.donationStepPayment,
      l10n.donationStepConfirm,
    ];

    return Row(
      spacing: AppSpacing.s,
      children: [
        for (var index = 0; index < labels.length; index++)
          Expanded(
            child: Column(
              spacing: 6,
              children: [
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: index <= current ? scheme.primary : scheme.outline,
                    borderRadius: BorderRadius.circular(AppRadius.xs),
                  ),
                ),
                Text(
                  labels[index],
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelSmall,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The bar at the bottom of a step that holds its main button.
class StickyAction extends StatelessWidget {
  const StickyAction({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.m,
      ),
      child: child,
    );
  }
}

/// The big round icon at the top of review and result screens.
class StepMedallion extends StatelessWidget {
  const StepMedallion({
    required this.icon,
    required this.background,
    required this.color,
    super.key,
  });

  final IconData icon;
  final Color background;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 104,
      height: 104,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.medallion),
      ),
      child: Icon(icon, size: 52, color: color),
    );
  }
}

/// A white card with a border and a soft shadow.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.l),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.l),
        border: Border.all(color: scheme.outline),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F123C29),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.m,
        children: children,
      ),
    );
  }
}

/// An icon with a title and a smaller line under it.
class InfoRow extends StatelessWidget {
  const InfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 52),
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(subtitle, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DonationStatusPill extends StatelessWidget {
  const DonationStatusPill({
    required this.label,
    required this.background,
    required this.foreground,
    super.key,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        textHeightBehavior: const TextHeightBehavior(
          applyHeightToFirstAscent: false,
          applyHeightToLastDescent: false,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: foreground, height: 1.2),
      ),
    );
  }
}
