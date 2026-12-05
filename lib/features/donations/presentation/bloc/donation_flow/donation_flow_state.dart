part of 'donation_flow_cubit.dart';

enum DonationStep { amount, method, review, gateway, success, failed, pending }

class DonationFlowState extends Equatable {
  const DonationFlowState({
    this.step = DonationStep.amount,
    this.amount,
    this.anonymous = false,
    this.message = '',
    this.method = PaymentMethod.card,
    this.isProcessing = false,
    this.donation,
    this.failure,
  });

  final DonationStep step;
  final int? amount;
  final bool anonymous;
  final String message;
  final PaymentMethod method;
  final bool isProcessing;
  final Donation? donation;
  final Failure? failure;

  bool get isResult =>
      step == DonationStep.success ||
      step == DonationStep.failed ||
      step == DonationStep.pending;

  DonationFlowState copyWith({
    DonationStep? step,
    int? amount,
    bool clearAmount = false,
    bool? anonymous,
    String? message,
    PaymentMethod? method,
    bool? isProcessing,
    Donation? donation,
    Failure? failure,
    bool clearFailure = false,
  }) {
    return DonationFlowState(
      step: step ?? this.step,
      amount: clearAmount ? null : (amount ?? this.amount),
      anonymous: anonymous ?? this.anonymous,
      message: message ?? this.message,
      method: method ?? this.method,
      isProcessing: isProcessing ?? this.isProcessing,
      donation: donation ?? this.donation,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  List<Object?> get props => [
        step,
        amount,
        anonymous,
        message,
        method,
        isProcessing,
        donation,
        failure,
      ];
}