import 'package:equatable/equatable.dart';

enum ThankYouRole { beneficiary, family, charity }

/// A thank-you note to a donor from the people their donation helped.
class ThankYouMessage extends Equatable {
  const ThankYouMessage({
    required this.id,
    required this.caseId,
    required this.caseTitle,
    required this.fromName,
    required this.role,
    required this.message,
    required this.createdAt,
    this.donationId,
    this.isRead = false,
  });

  final String id;
  final String caseId;
  final String caseTitle;
  final String fromName;
  final ThankYouRole role;
  final String message;
  final DateTime createdAt;

  /// The donation this thanks is for, when it is about one donation.
  final String? donationId;
  final bool isRead;

  ThankYouMessage copyWith({bool? isRead}) {
    return ThankYouMessage(
      id: id,
      caseId: caseId,
      caseTitle: caseTitle,
      fromName: fromName,
      role: role,
      message: message,
      createdAt: createdAt,
      donationId: donationId,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  List<Object?> get props => [
        id,
        caseId,
        caseTitle,
        fromName,
        role,
        message,
        createdAt,
        donationId,
        isRead,
      ];
}