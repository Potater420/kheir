import 'package:equatable/equatable.dart';

import 'charity_case.dart';

/// Whether a case still takes donations: active (including urgent),
/// completed (fully funded) or closed (ended).
enum CaseFunding { active, completed, closed }

/// Everything the cases list can be narrowed by, apart from the search text.
class CaseFilter extends Equatable {
  const CaseFilter({
    this.category,
    this.urgentOnly = false,
    this.funding,
    this.maxRemaining,
  });

  final CaseCategory? category;
  final bool urgentOnly;
  final CaseFunding? funding;

  /// Only cases that still need this much or less.
  final int? maxRemaining;

  int get activeCount =>
      (category != null ? 1 : 0) +
      (urgentOnly ? 1 : 0) +
      (funding != null ? 1 : 0) +
      (maxRemaining != null ? 1 : 0);

  bool get isActive => activeCount > 0;

  CaseFilter copyWith({
    CaseCategory? category,
    bool clearCategory = false,
    bool? urgentOnly,
    CaseFunding? funding,
    bool clearFunding = false,
    int? maxRemaining,
    bool clearMaxRemaining = false,
  }) {
    return CaseFilter(
      category: clearCategory ? null : (category ?? this.category),
      urgentOnly: urgentOnly ?? this.urgentOnly,
      funding: clearFunding ? null : (funding ?? this.funding),
      maxRemaining:
          clearMaxRemaining ? null : (maxRemaining ?? this.maxRemaining),
    );
  }

  @override
  List<Object?> get props => [category, urgentOnly, funding, maxRemaining];
}