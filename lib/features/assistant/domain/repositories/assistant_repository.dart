import '../../../../core/utils/results.dart';
import '../entities/assistant_intent.dart';
import '../entities/chat.dart';

abstract interface class AssistantRepository {
  /// Works out what a message is asking for.
  Future<Result<AssistantIntent>> interpret(String text);

  Future<Result<List<Conversation>>> loadConversations();

  /// Replaces the saved conversations.
  Future<Result<void>> saveConversations(List<Conversation> conversations);
}