import '../../../../core/utils/results.dart';
import '../entities/app_notification.dart';
import '../repositories/notifications_repository.dart';

class GetNotifications {
  const GetNotifications(this._repository);

  final NotificationsRepository _repository;

  Future<Result<List<AppNotification>>> call() {
    return _repository.getNotifications();
  }
}

class MarkNotificationRead {
  const MarkNotificationRead(this._repository);

  final NotificationsRepository _repository;

  Future<Result<void>> call(String id) => _repository.markRead(id);
}

class MarkAllNotificationsRead {
  const MarkAllNotificationsRead(this._repository);

  final NotificationsRepository _repository;

  Future<Result<void>> call() => _repository.markAllRead();
}

class DismissNotification {
  const DismissNotification(this._repository);

  final NotificationsRepository _repository;

  Future<Result<void>> call(String id) => _repository.dismiss(id);
}