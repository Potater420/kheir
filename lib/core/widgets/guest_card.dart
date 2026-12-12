import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../router/app_router.dart';
import '../theme/app_spacing.dart';
import 'app_buttons.dart';
import 'primary_button.dart';

/// "Be part of the story": shown to guests where a signed-in person would
/// see their own details.
class GuestSignInCard extends StatelessWidget {
  const GuestSignInCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.l),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.l),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [
          Text(l10n.guestCardTitle, style: theme.textTheme.titleLarge),
          Text(
            l10n.guestCardMessage,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          PrimaryButton(
            label: l10n.loginButton,
            onPressed: () => unawaited(context.push(AppRoutes.login)),
          ),
          SecondaryButton(
            label: l10n.registerButton,
            onPressed: () => unawaited(context.push(AppRoutes.register)),
          ),
        ],
      ),
    );
  }
}