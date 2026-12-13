import '../../../../core/utils/results.dart';
import '../entities/thank_you_message.dart';
import '../repositories/thanks_repository.dart';

class GetThankYouMessages {
  const GetThankYouMessages(this._repository);

  final ThanksRepository _repository;

  Future<Result<List<ThankYouMessage>>> call() => _repository.getMessages();
}

class MarkThankYouRead {
  const MarkThankYouRead(this._repository);

  final ThanksRepository _repository;

  Future<Result<void>> call(String id) => _repository.markRead(id);
}