import 'package:equatable/equatable.dart';

enum PaymentMethod { card, wallet, fawry, instapay }

enum DonationStatus { confirmed, failed, pending, refunded }

class DonationRequest extends Equatable {
  const DonationRequest({
    required this.caseId,
    required this.caseTitle,
    required this.caseCode,
    required this.amount,
    required this.method,
    this.anonymous = false,
    this.message = '',
    this.mockOutcome,
  });

  final String caseId;

  /// The mock keeps these so the history can show them. The real API knows
  /// the case already and ignores them.
  final String caseTitle;
  final String caseCode;
  final int amount;
  final PaymentMethod method;
  final bool anonymous;
  final String message;

  /// Only the mock payment reads this, so each result screen can be tested.
  final DonationStatus? mockOutcome;

  @override
  List<Object?> get props => [
        caseId,
        caseTitle,
        caseCode,
        amount,
        method,
        anonymous,
        message,
        mockOutcome,
      ];
}

class Donation extends Equatable {
  const Donation({
    required this.id,
    required this.caseId,
    required this.caseTitle,
    required this.caseCode,
    required this.amount,
    required this.method,
    required this.status,
    required this.anonymous,
    required this.createdAt,
  });

  /// The reference shown on the receipt, for example DN-2048.
  final String id;
  final String caseId;
  final String caseTitle;
  final String caseCode;
  final int amount;
  final PaymentMethod method;
  final DonationStatus status;
  final bool anonymous;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        id,
        caseId,
        caseTitle,
        caseCode,
        amount,
        method,
        status,
        anonymous,
        createdAt,
      ];
}