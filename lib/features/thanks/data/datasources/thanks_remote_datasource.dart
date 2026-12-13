import '../../domain/entities/thank_you_message.dart';

/// Where thank-you messages come from. Today it is a mock.
abstract interface class ThanksRemoteDataSource {
  Future<List<ThankYouMessage>> getMessages();

  Future<void> markRead(String id);
}