import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/entities/donation.dart';

String methodTitle(AppLocalizations l10n, PaymentMethod method) {
  return switch (method) {
    PaymentMethod.card => l10n.paymentCardTitle,
    PaymentMethod.wallet => l10n.paymentWalletTitle,
    PaymentMethod.fawry => l10n.paymentFawryTitle,
    PaymentMethod.instapay => l10n.paymentInstapayTitle,
  };
}

String methodSubtitle(AppLocalizations l10n, PaymentMethod method) {
  return switch (method) {
    PaymentMethod.card => l10n.paymentCardSubtitle,
    PaymentMethod.wallet => l10n.paymentWalletSubtitle,
    PaymentMethod.fawry => l10n.paymentFawrySubtitle,
    PaymentMethod.instapay => l10n.paymentInstapaySubtitle,
  };
}

IconData methodIcon(PaymentMethod method) {
  return switch (method) {
    PaymentMethod.card => Icons.credit_card,
    PaymentMethod.wallet => Icons.account_balance_wallet_outlined,
    PaymentMethod.fawry => Icons.receipt_long_outlined,
    PaymentMethod.instapay => Icons.account_balance_outlined,
  };
}

String donationStatusLabel(AppLocalizations l10n, DonationStatus status) {
  return switch (status) {
    DonationStatus.confirmed => l10n.donationStatusConfirmed,
    DonationStatus.pending => l10n.donationStatusPending,
    DonationStatus.failed => l10n.donationStatusFailed,
    DonationStatus.refunded => l10n.donationStatusRefunded,
  };
}

({Color background, Color text}) donationStatusColors(DonationStatus status) {
  return switch (status) {
    DonationStatus.confirmed => (
      background: AppColors.successSubtle,
      text: AppColors.onSuccessSubtle,
    ),
    DonationStatus.failed => (
      background: AppColors.dangerSubtle,
      text: AppColors.onDangerSubtle,
    ),
    DonationStatus.pending || DonationStatus.refunded => (
      background: AppColors.donateSubtle,
      text: AppColors.onDonateSubtle,
    ),
  };
}
