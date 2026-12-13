import '../../../../core/error/failure_exception.dart';
import '../../../../core/utils/results.dart';
import '../../domain/entities/thank_you_message.dart';
import '../../domain/repositories/thanks_repository.dart';
import '../datasources/thanks_remote_datasource.dart';

class ThanksRepositoryImpl implements ThanksRepository {
  const ThanksRepositoryImpl(this._remote);

  final ThanksRemoteDataSource _remote;

  @override
  Future<Result<List<ThankYouMessage>>> getMessages() {
    return _guard(_remote.getMessages);
  }

  @override
  Future<Result<void>> markRead(String id) {
    return _guard(() => _remote.markRead(id));
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on FailureException catch (error) {
      return Err(error.failure);
    }
  }
}