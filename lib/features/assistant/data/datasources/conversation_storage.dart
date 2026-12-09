import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/storage/preferences_storage.dart';
import '../../domain/entities/chat.dart';

/// Saves the chats in the phone's secure storage (the Android Keystore), the
/// same place as the login tokens. Only the latest 50 chats are kept.
class ConversationStorage {
  const ConversationStorage(this._secure, this._legacy);

  final FlutterSecureStorage _secure;

  /// Earlier versions kept chats in plain preferences. They are moved here.
  final PreferencesStorage _legacy;

  static const _key = 'assistant_conversations';
  static const _maxConversations = 50;

  Future<List<Conversation>> read() async {
    try {
      var raw = await _secure.read(key: _key);

      final legacy = _legacy.readString(_key);
      if (legacy != null) {
        if (raw == null) {
          raw = legacy;
          await _secure.write(key: _key, value: legacy);
        }
        await _legacy.remove(_key);
      }
      if (raw == null) return const [];

      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return [
        for (final item in decoded)
          if (item is Map<String, dynamic>) _conversationFromJson(item),
      ];
    } on Exception catch (_) {
      // Unreadable data (for example after a Keystore reset): start empty.
      return const [];
    }
  }

  Future<void> write(List<Conversation> conversations) async {
    try {
      await _secure.write(
        key: _key,
        value: jsonEncode(
          conversations
              .take(_maxConversations)
              .map(_conversationToJson)
              .toList(),
        ),
      );
    } on Exception catch (_) {
      // Chats are a convenience, so a failed save must not break the app.
    }
  }

  Map<String, Object?> _conversationToJson(Conversation conversation) {
    return {
      'id': conversation.id,
      'title': conversation.title,
      'created_at': conversation.createdAt.toIso8601String(),
      'updated_at': conversation.updatedAt.toIso8601String(),
      'messages': conversation.messages.map(_messageToJson).toList(),
    };
  }

  Map<String, Object?> _messageToJson(ChatMessage message) {
    return {
      'id': message.id,
      'role': message.role.name,
      'text': message.text,
      'created_at': message.createdAt.toIso8601String(),
      'kind': message.kind.name,
      'case_ids': message.caseIds,
      'donation_id': message.donationId,
      'amount': message.amount,
      'suggestions': message.suggestions.map((item) => item.name).toList(),
      'safety': message.showSafetyNotice,
    };
  }

  Conversation _conversationFromJson(Map<String, dynamic> json) {
    final messages = json['messages'];
    return Conversation(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ??
          DateTime.now(),
      messages: [
        if (messages is List)
          for (final item in messages)
            if (item is Map<String, dynamic>) _messageFromJson(item),
      ],
    );
  }

  ChatMessage _messageFromJson(Map<String, dynamic> json) {
    final caseIds = json['case_ids'];
    final suggestions = json['suggestions'];
    return ChatMessage(
      id: json['id'] as String? ?? '',
      role: ChatRole.values.asNameMap()[json['role']] ?? ChatRole.assistant,
      text: json['text'] as String? ?? '',
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      kind: ChatMessageKind.values.asNameMap()[json['kind']] ??
          ChatMessageKind.text,
      caseIds: [
        if (caseIds is List)
          for (final id in caseIds) '$id',
      ],
      donationId: json['donation_id'] as String?,
      amount: json['amount'] as int?,
      suggestions: [
        if (suggestions is List)
          for (final name in suggestions)
            if (ChatSuggestion.values.asNameMap()[name] != null)
              ChatSuggestion.values.asNameMap()[name]!,
      ],
      showSafetyNotice: json['safety'] as bool? ?? false,
    );
  }
}