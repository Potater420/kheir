import '../../../../core/utils/results.dart';
import '../entities/assistant_intent.dart';
import '../entities/chat.dart';
import '../repositories/assistant_repository.dart';

class InterpretMessage {
  const InterpretMessage(this._repository);

  final AssistantRepository _repository;

  Future<Result<AssistantIntent>> call(String text) {
    return _repository.interpret(text);
  }
}

class LoadConversations {
  const LoadConversations(this._repository);

  final AssistantRepository _repository;

  Future<Result<List<Conversation>>> call() {
    return _repository.loadConversations();
  }
}

class SaveConversations {
  const SaveConversations(this._repository);

  final AssistantRepository _repository;

  Future<Result<void>> call(List<Conversation> conversations) {
    return _repository.saveConversations(conversations);
  }
}