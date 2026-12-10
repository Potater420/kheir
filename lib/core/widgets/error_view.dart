import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../error/failure.dart';
import '../l10n/generated/app_localizations.dart';
import '../router/app_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import 'app_buttons.dart';
import 'primary_button.dart';

/// Shown when a screen could not load. [failure] picks the title, the icon
/// and the small help code. [message] is the text under the title.
class ErrorView extends StatelessWidget {
  const ErrorView({
    required this.message,
    required this.onRetry,
    super.key,
    this.failure,
  });

  final String message;
  final VoidCallback onRetry;
  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isNetwork = failure is NetworkFailure;
    final code = switch (failure) {
      NetworkFailure() => 'NET-102',
      ServerFailure() => 'SRV-500',
      TooManyRequestsFailure() => 'LIM-429',
      SessionExpiredFailure() => 'AUTH-401',
      null => null,
      _ => 'ERR-000',
    };

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.m,
          children: [
            Center(
              child: Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  color: AppColors.dangerSubtle,
                  borderRadius: BorderRadius.circular(AppRadius.medallion),
                ),
                child: Icon(
                  isNetwork ? Icons.wifi_off : Icons.cloud_off_outlined,
                  size: 52,
                  color: AppColors.danger,
                ),
              ),
            ),
            Text(
              isNetwork ? l10n.stateOfflineTitle : l10n.stateErrorTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.s),
            PrimaryButton(label: l10n.commonRetry, onPressed: onRetry),
            SecondaryButton(
              label: l10n.donationContactSupport,
              onPressed: () => unawaited(context.push(AppRoutes.help)),
            ),
            if (code != null)
              Text(
                l10n.stateHelpCode(code),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}