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

/// The amber "donate" button. Its text is dark brown, never white.
class DonateButton extends StatelessWidget {
  const DonateButton({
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
            : Text(label),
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
          foregroundColor: WidgetStatePropertyAll(scheme.primary),
        ),
        child: Text(label),
      ),
    );
  }
}

/// A text-only button for the least important action on a screen.
class GhostButton extends StatelessWidget {
  const GhostButton({required this.label, required this.onPressed, super.key});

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
        child: Text(label),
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
            : Text(label),
      ),
    );
  }
}
