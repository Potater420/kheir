import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// The style of a case title: the usual text style in maple. The two colors
/// are in `app_colors.dart`.
TextStyle? caseTitleStyle(BuildContext context, TextStyle? base) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return base?.copyWith(
    color: isDark ? AppColors.darkMaple : AppColors.maple,
  );
}