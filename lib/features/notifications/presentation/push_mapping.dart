import '../../../core/push/push_service.dart';
import '../domain/entities/app_notification.dart';

/// Turns a push message into an entry for the notifications list.
AppNotification notificationFromPush(
  PushMessage message, {
  bool isRead = false,
}) {
  final type = switch (message.type) {
    'donation_confirmed' => NotificationType.donationConfirmed,
    'volunteer_accepted' => NotificationType.volunteerAccepted,
    'urgent_case' => NotificationType.urgentCase,
    'case_update' => NotificationType.caseUpdate,
    _ => message.donationId != null
        ? NotificationType.donationConfirmed
        : NotificationType.caseUpdate,
  };

  return AppNotification(
    id: 'push-${DateTime.now().microsecondsSinceEpoch}',
    type: type,
    title: message.title,
    body: message.body,
    reference: message.reference ?? message.donationId ?? '',
    createdAt: DateTime.now(),
    isRead: isRead,
    donationId: message.donationId,
    caseId: message.caseId,
  );
}