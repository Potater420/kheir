import '../domain/entities/app_notification.dart';

/// Made-up notifications that the loading skeletons draw their shapes from.
final List<AppNotification> skeletonNotifications = List.generate(
  4,
  (index) => AppNotification(
    id: 'skeleton-$index',
    type: NotificationType.donationConfirmed,
    title: 'A notification title goes here',
    body: 'A short sentence that explains what happened.',
    createdAt: DateTime(2026),
    reference: 'DN-0000',
    isRead: index > 1,
  ),
);