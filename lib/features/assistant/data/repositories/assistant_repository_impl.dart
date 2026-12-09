import '../../../../core/error/failure_exception.dart';
import '../../../../core/utils/results.dart';
import '../../domain/entities/assistant_intent.dart';
import '../../domain/entities/chat.dart';
import '../../domain/repositories/assistant_repository.dart';
import '../datasources/assistant_remote_datasource.dart';
import '../datasources/conversation_storage.dart';

class AssistantRepositoryImpl implements AssistantRepository {
  const AssistantRepositoryImpl(this._remote, this._storage);

  final AssistantRemoteDataSource _remote;
  final ConversationStorage _storage;

  @override
  Future<Result<AssistantIntent>> interpret(String text) async {
    try {
      return Success(await _remote.interpret(text));
    } on FailureException catch (error) {
      return Err(error.failure);
    }
  }

   @override
  Future<Result<List<Conversation>>> loadConversations() async {
    return Success(await _storage.read());
  }

  @override
  Future<Result<void>> saveConversations(
    List<Conversation> conversations,
  ) async {
    await _storage.write(conversations);
    return const Success(null);
  }
}