import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../l10n/generated/app_localizations.dart';

/// "EGP 42,000" in English, "42,000 ج.م" in Arabic. Digits stay Western
/// so they match the Figma screens.
String formatEgp(BuildContext context, int amount) {
  final number = NumberFormat('#,###', 'en').format(amount);
  return AppLocalizations.of(context).amountEgp(number);
}

/// "15 October" / "15 أكتوبر".
String formatDay(BuildContext context, DateTime date) {
  final language = Localizations.localeOf(context).languageCode;
  return DateFormat('d MMMM', language).format(date);
}