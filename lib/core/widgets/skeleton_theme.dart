import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../theme/app_colors.dart';

/// Sets the look of every loading skeleton in the app: a calm, slow pulse
/// between two soft teal-gray tones, instead of the default white shimmer.
/// Change the colors in `app_colors.dart`, or the speed here.
class SkeletonTheme extends StatelessWidget {
  const SkeletonTheme({required this.child, super.key});

  final Widget child;

  /// A longer duration makes the pulse slower and calmer.
  static const Duration _pulse = Duration(milliseconds: 1800);

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return SkeletonizerConfig(
      data: SkeletonizerConfigData(
        // Follow the app's theme, not the phone's.
        brightness: brightness,
        effectResolver: (_) => PulseEffect(
          from: isDark ? AppColors.darkSkeletonBase : AppColors.skeletonBase,
          to: isDark
              ? AppColors.darkSkeletonHighlight
              : AppColors.skeletonHighlight,
          duration: _pulse,
        ),
      ),
      child: child,
    );
  }
}