import '../../domain/entities/assistant_intent.dart';

/// Where the assistant's understanding comes from. Today it is a keyword
/// mock. Later it is the backend's AI.
abstract interface class AssistantRemoteDataSource {
  Future<AssistantIntent> interpret(String text);
}