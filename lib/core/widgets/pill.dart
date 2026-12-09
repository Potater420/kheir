import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// A small rounded label, like a status badge.
class Pill extends StatelessWidget {
  const Pill({
    required this.label,
    required this.background,
    required this.foreground,
    super.key,
    this.horizontal = AppSpacing.l,
    this.vertical = AppSpacing.xs,
  });

  final String label;
  final Color background;
  final Color foreground;
  final double horizontal;
  final double vertical;

  /// Arabic letters sit a little high in their line, so the text is moved
  /// down by this many pixels. Change it if a label still looks off-center.
  static const double _arabicNudge = 2;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final nudge = isArabic ? _arabicNudge : 0.0;
    final bottom = vertical > nudge ? vertical - nudge : 0.0;

    return Container(
      padding: EdgeInsets.fromLTRB(
        horizontal,
        vertical + nudge,
        horizontal,
        bottom,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: foreground,
              height: 1.2,
            ),
      ),
    );
  }
}