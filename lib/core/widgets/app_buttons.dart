import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

ButtonStyle _base(BuildContext context) {
  return FilledButton.styleFrom(
    minimumSize: const Size.fromHeight(52),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.m),
    ),
    textStyle: Theme.of(context).textTheme.labelLarge,
  );
}

/// The text inside a button. Arabic letters sit a little high in their line,
/// so in Arabic the text is moved down by about 2px to look centered. An
/// optional [caption] adds a smaller second line.
class ButtonLabel extends StatelessWidget {
  const ButtonLabel(this.text, {super.key, this.caption});

  final String text;
  final String? caption;

  /// Padding on top; the text moves down by half of it. Tune if needed.
  static const double _arabicTopPadding = 4;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(top: isArabic ? _arabicTopPadding : 0),
      child: caption == null
          ? Text(text)
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(text),
                Text(
                  caption!,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
    );
  }
}

/// The amber "donate" button. Its text is dark brown, never white. With a
/// [caption] it is taller and shows a second line.
class DonateButton extends StatelessWidget {
  const DonateButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.caption,
    this.isLoading = false,
  });

  final String label;
  final String? caption;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: caption == null ? 52 : 64,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: _base(context).copyWith(
          backgroundColor: WidgetStatePropertyAll(
            onPressed == null && !isLoading
                ? scheme.secondary.withValues(alpha: 0.4)
                : scheme.secondary,
          ),
          foregroundColor: WidgetStatePropertyAll(scheme.onSecondary),
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: scheme.onSecondary,
                ),
              )
            : ButtonLabel(label, caption: caption),
      ),
    );
  }
}

/// A soft teal button for secondary actions.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: _base(context).copyWith(
          backgroundColor: WidgetStatePropertyAll(scheme.primaryContainer),
          foregroundColor: WidgetStatePropertyAll(scheme.onPrimaryContainer),
        ),
        child: ButtonLabel(label),
      ),
    );
  }
}

/// A text-only button for the least important action on a screen.
class GhostButton extends StatelessWidget {
  const GhostButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: theme.colorScheme.primary,
          textStyle: theme.textTheme.labelLarge,
        ),
        child: ButtonLabel(label),
      ),
    );
  }
}

/// A red button for destructive actions, such as deleting the account.
class DangerButton extends StatelessWidget {
  const DangerButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: _base(context).copyWith(
          backgroundColor: WidgetStatePropertyAll(
            onPressed == null && !isLoading
                ? scheme.error.withValues(alpha: 0.4)
                : scheme.error,
          ),
          foregroundColor: WidgetStatePropertyAll(scheme.onError),
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: scheme.onError,
                ),
              )
            : ButtonLabel(label),
      ),
    );
  }
}