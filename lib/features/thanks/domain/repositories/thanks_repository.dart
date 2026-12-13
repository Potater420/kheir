import '../../../../core/utils/results.dart';
import '../entities/thank_you_message.dart';

abstract interface class ThanksRepository {
  /// Newest first.
  Future<Result<List<ThankYouMessage>>> getMessages();

  Future<Result<void>> markRead(String id);
}