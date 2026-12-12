import 'package:equatable/equatable.dart';

enum ChatRole { user, assistant }

/// What an assistant message shows besides its text.
enum ChatMessageKind { text, donation, cases, confirmDonation, outOfScope }

/// A quick reply shown under a message.
enum ChatSuggestion {
  donationStatus,
  recommendCase,
  urgentCases,
  healthCases,
  contactSupport,
  signIn,
}

class ChatMessage extends Equatable {
  const ChatMessage({
    required this.id,
    required this.role,
    required this.text,
    required this.createdAt,
    this.kind = ChatMessageKind.text,
    this.caseIds = const [],
    this.donationId,
    this.amount,
    this.suggestions = const [],
    this.showSafetyNotice = false,
  });

  final String id;
  final ChatRole role;
  final String text;
  final DateTime createdAt;
  final ChatMessageKind kind;

  /// Cards are stored as ids and loaded again when the chat is opened.
  final List<String> caseIds;
  final String? donationId;
  final int? amount;
  final List<ChatSuggestion> suggestions;
  final bool showSafetyNotice;

  @override
  List<Object?> get props => [
        id,
        role,
        text,
        createdAt,
        kind,
        caseIds,
        donationId,
        amount,
        suggestions,
        showSafetyNotice,
      ];
}

class Conversation extends Equatable {
  const Conversation({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.title = '',
    this.messages = const [],
  });

  factory Conversation.empty() {
    final now = DateTime.now();
    return Conversation(
      id: '${now.microsecondsSinceEpoch}',
      createdAt: now,
      updatedAt: now,
    );
  }

  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String title;
  final List<ChatMessage> messages;

  bool get isEmpty => messages.isEmpty;

  Conversation copyWith({
    String? title,
    List<ChatMessage>? messages,
    DateTime? updatedAt,
  }) {
    return Conversation(
      id: id,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      title: title ?? this.title,
      messages: messages ?? this.messages,
    );
  }

  @override
  List<Object?> get props => [id, createdAt, updatedAt, title, messages];
}