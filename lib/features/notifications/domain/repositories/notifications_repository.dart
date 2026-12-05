import '../../../../core/utils/results.dart';
import '../entities/app_notification.dart';

abstract interface class NotificationsRepository {
  /// Newest first.
  Future<Result<List<AppNotification>>> getNotifications();

  Future<Result<void>> markRead(String id);

  Future<Result<void>> markAllRead();

  Future<Result<void>> dismiss(String id);
}