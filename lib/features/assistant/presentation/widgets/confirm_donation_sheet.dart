import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../cases/domain/entities/charity_case.dart';
import '../../../donations/presentation/donation_start.dart';
import '../../../donations/presentation/widgets/donation_widgets.dart';

/// The "do you want to confirm this operation?" sheet. Confirming opens the
/// normal donation flow with the amount already chosen. No money moves
/// before the person completes the payment there.
Future<void> showConfirmDonationSheet(
  BuildContext context, {
  required CharityCase item,
  required int amount,
  required String donorName,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) {
      final l10n = AppLocalizations.of(sheetContext);
      final theme = Theme.of(sheetContext);
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.m,
            children: [
              Text(
                l10n.assistantConfirmTitle,
                style: theme.textTheme.headlineSmall,
              ),
              SurfaceCard(
                children: [
                  Text(
                    l10n.assistantConfirmDonation(formatEgp(context, amount)),
                    style: theme.textTheme.titleMedium,
                  ),
                  Text(
                    '${item.title} • #${item.code}',
                    style: theme.textTheme.bodyMedium,
                  ),
                  Text(
                    l10n.assistantConfirmDonor(donorName),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              Text(
                l10n.assistantConfirmNote,
                style: theme.textTheme.bodySmall,
              ),
              DonateButton(
                label: l10n.assistantConfirmContinue,
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  unawaited(
                    context.push(
                      AppRoutes.donatePath(item.id),
                      extra: DonationStart(charityCase: item, amount: amount),
                    ),
                  );
                },
              ),
              SecondaryButton(
                label: l10n.assistantCancel,
                onPressed: () => Navigator.of(sheetContext).pop(),
              ),
            ],
          ),
        ),
      );
    },
  );
}