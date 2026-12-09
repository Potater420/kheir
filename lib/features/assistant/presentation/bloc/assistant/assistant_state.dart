import 'package:equatable/equatable.dart';

import '../../../../cases/domain/entities/charity_case.dart';
import '../../../../donations/domain/entities/donation.dart';
import '../../../domain/entities/chat.dart';

class AssistantState extends Equatable {
  const AssistantState({
    required this.current,
    this.history = const [],
    this.isThinking = false,
    this.rateLimitedUntil,
    this.cases = const {},
    this.donations = const {},
  });

  /// The chat on screen. It is saved only once it has a message.
  final Conversation current;

  /// Earlier chats, newest first.
  final List<Conversation> history;
  final bool isThinking;
  final DateTime? rateLimitedUntil;

  /// Cards are stored as ids. These hold the loaded cases and donations.
  final Map<String, CharityCase> cases;
  final Map<String, Donation> donations;

  bool get isRateLimited =>
      rateLimitedUntil != null && DateTime.now().isBefore(rateLimitedUntil!);

  AssistantState copyWith({
    Conversation? current,
    List<Conversation>? history,
    bool? isThinking,
    DateTime? rateLimitedUntil,
    bool clearRateLimit = false,
    Map<String, CharityCase>? cases,
    Map<String, Donation>? donations,
  }) {
    return AssistantState(
      current: current ?? this.current,
      history: history ?? this.history,
      isThinking: isThinking ?? this.isThinking,
      rateLimitedUntil:
          clearRateLimit ? null : (rateLimitedUntil ?? this.rateLimitedUntil),
      cases: cases ?? this.cases,
      donations: donations ?? this.donations,
    );
  }

  @override
  List<Object?> get props =>
      [current, history, isThinking, rateLimitedUntil, cases, donations];
}