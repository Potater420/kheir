part of 'notifications_cubit.dart';

enum NotificationsStatus { loading, loaded, failure }

class NotificationsState extends Equatable {
  const NotificationsState({
    this.status = NotificationsStatus.loading,
    this.items = const [],
    this.failure,
  });

  final NotificationsStatus status;
  final List<AppNotification> items;
  final Failure? failure;

  int get unreadCount => items.where((item) => !item.isRead).length;

  @override
  List<Object?> get props => [status, items, failure];
}