import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../domain/entities/charity_case.dart';

String categoryLabel(AppLocalizations l10n, CaseCategory category) {
  return switch (category) {
    CaseCategory.health => l10n.categoryHealth,
    CaseCategory.education => l10n.categoryEducation,
    CaseCategory.food => l10n.categoryFood,
    CaseCategory.housing => l10n.categoryHousing,
  };
}

IconData categoryIcon(CaseCategory category) {
  return switch (category) {
    CaseCategory.health => Icons.favorite_border,
    CaseCategory.education => Icons.school_outlined,
    CaseCategory.food => Icons.restaurant_outlined,
    CaseCategory.housing => Icons.home_work_outlined,
  };
}

/// The badge text for a status. Normal active cases have no badge.
String? statusLabel(AppLocalizations l10n, CaseStatus status) {
  return switch (status) {
    CaseStatus.urgent => l10n.statusUrgent,
    CaseStatus.completed => l10n.statusCompleted,
    CaseStatus.closed => l10n.statusClosed,
    CaseStatus.active => null,
  };
}