import 'package:equatable/equatable.dart';

enum AssistantIntentType {
  greeting,
  donationStatus,
  recommendCase,
  urgentCases,
  healthCases,
  confirmDonation,
  volunteer,
  medical,
  unknown,
}

/// What the assistant understood from a message. The real assistant will
/// return the same thing, and the app then fetches the data it needs.
class AssistantIntent extends Equatable {
  const AssistantIntent(this.type, {this.amount});

  final AssistantIntentType type;
  final int? amount;

  @override
  List<Object?> get props => [type, amount];
}