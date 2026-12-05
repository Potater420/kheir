import '../../domain/entities/app_notification.dart';

/// Where notifications come from. Today it is a mock.
abstract interface class NotificationsRemoteDataSource {
  Future<List<AppNotification>> getNotifications();

  Future<void> markRead(String id);

  Future<void> markAllRead();

  Future<void> dismiss(String id);
}