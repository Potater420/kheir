import 'package:equatable/equatable.dart';

enum CaseCategory { health, education, food, housing }

/// urgent and active accept donations. completed (fully funded) and closed
/// (ended) do not.
enum CaseStatus { urgent, active, completed, closed }

class CaseUpdate extends Equatable {
  const CaseUpdate({required this.date, required this.text});

  final DateTime date;
  final String text;

  @override
  List<Object?> get props => [date, text];
}

class CharityCase extends Equatable {
  const CharityCase({
    required this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.category,
    required this.city,
    required this.status,
    required this.targetAmount,
    required this.raisedAmount,
    this.updates = const [],
    this.story = '',
    this.storyAuthor = '',
  });

  final String id;
  final String code;
  final String title;
  final String description;
  final CaseCategory category;
  final String city;
  final CaseStatus status;
  final int targetAmount;
  final int raisedAmount;
  final List<CaseUpdate> updates;

  /// The case in the beneficiary's own words (first person), with who wrote
  /// it. Empty when there is none. With the real backend this must come from
  /// the beneficiary, with their consent.
  final String story;
  final String storyAuthor;

  int get remaining {
    final left = targetAmount - raisedAmount;
    return left < 0 ? 0 : left;
  }

  double get progress {
    if (targetAmount == 0) return 0;
    final value = raisedAmount / targetAmount;
    return value > 1 ? 1 : value;
  }

  int get percent => (progress * 100).round();

  bool get acceptsDonations =>
      status == CaseStatus.urgent || status == CaseStatus.active;

  @override
  List<Object?> get props => [
        id,
        code,
        title,
        description,
        category,
        city,
        status,
        targetAmount,
        raisedAmount,
        updates,
        story,
        storyAuthor,
      ];
}