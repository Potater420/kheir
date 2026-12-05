import '../../../../core/error/failure_exception.dart';
import '../../../../core/utils/results.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_remote_datasource.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  const NotificationsRepositoryImpl(this._remote);

  final NotificationsRemoteDataSource _remote;

  @override
  Future<Result<List<AppNotification>>> getNotifications() {
    return _guard(_remote.getNotifications);
  }

  @override
  Future<Result<void>> markRead(String id) {
    return _guard(() => _remote.markRead(id));
  }

  @override
  Future<Result<void>> markAllRead() => _guard(_remote.markAllRead);

  @override
  Future<Result<void>> dismiss(String id) {
    return _guard(() => _remote.dismiss(id));
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on FailureException catch (error) {
      return Err(error.failure);
    }
  }
}