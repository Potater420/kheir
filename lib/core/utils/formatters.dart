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

/// "15 October 2026" / "15 أكتوبر 2026".
String formatFullDate(BuildContext context, DateTime date) {
  final language = Localizations.localeOf(context).languageCode;
  return DateFormat('d MMMM y', language).format(date);
}

/// "15 October 2026 • 10:31 AM".
String formatDateTime(BuildContext context, DateTime date) {
  final language = Localizations.localeOf(context).languageCode;
  final time = DateFormat('h:mm a', language).format(date);
  return '${formatFullDate(context, date)} • $time';
}

/// 1000 becomes "1,000". Digits stay Western.
String formatNumber(int value) => NumberFormat('#,###', 'en').format(value);

/// "Just now", "10 minutes ago", "3 hours ago", or the date after a day.
String formatRelative(BuildContext context, DateTime date) {
  final l10n = AppLocalizations.of(context);
  final difference = DateTime.now().difference(date);
  if (difference.inMinutes < 1) return l10n.timeNow;
  if (difference.inMinutes < 60) {
    return l10n.timeMinutesAgo(difference.inMinutes);
  }
  if (difference.inHours < 24) return l10n.timeHoursAgo(difference.inHours);
  return formatFullDate(context, date);
}

/// "10:31 AM" / "10:31 ص".
String formatTime(BuildContext context, DateTime date) {
  final language = Localizations.localeOf(context).languageCode;
  return DateFormat('h:mm a', language).format(date);
}
