import 'package:equatable/equatable.dart';

enum NotificationType {
  donationConfirmed,
  volunteerAccepted,
  urgentCase,
  caseUpdate,
}

class AppNotification extends Equatable {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    this.reference = '',
    this.isRead = false,
    this.donationId,
    this.caseId,
  });

  final String id;
  final NotificationType type;
  final String title;
  final String body;

  /// A short code shown next to the time, like DN-2048.
  final String reference;
  final DateTime createdAt;
  final bool isRead;

  /// Where tapping the notification goes, when it points to something.
  final String? donationId;
  final String? caseId;

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      type: type,
      title: title,
      body: body,
      createdAt: createdAt,
      reference: reference,
      isRead: isRead ?? this.isRead,
      donationId: donationId,
      caseId: caseId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        type,
        title,
        body,
        createdAt,
        reference,
        isRead,
        donationId,
        caseId,
      ];
}