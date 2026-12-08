import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../../cases/domain/entities/charity_case.dart';
import '../../../domain/entities/donation.dart';
import '../../../domain/usecases/create_donation.dart';

part 'donation_flow_state.dart';

/// Runs the whole donation flow on one screen: amount, payment method,
/// review, gateway and the result.
class DonationFlowCubit extends Cubit<DonationFlowState> {
  DonationFlowCubit({
    required this._createDonation,
    required this.charityCase,
    int? initialAmount,
  }) : super(
         DonationFlowState(amount: _startAmount(charityCase, initialAmount)),
       );

  /// The amount the flow opens with: the requested one, or 500, but never
  /// more than the case still needs.
  static int _startAmount(CharityCase item, int? requested) {
    final wanted = requested ?? 500;
    return wanted > item.remaining ? item.remaining : wanted;
  }

  final CreateDonation _createDonation;
  final CharityCase charityCase;

  int get minAmount => charityCase.remaining < 10 ? 1 : 10;
  int get maxAmount => charityCase.remaining;

  bool isAmountValid(int? amount) =>
      amount != null && amount >= minAmount && amount <= maxAmount;

  void setAmount(int? amount) {
    emit(state.copyWith(amount: amount, clearAmount: amount == null));
  }

  void setAnonymous({required bool value}) {
    emit(state.copyWith(anonymous: value));
  }

  void setMessage(String message) => emit(state.copyWith(message: message));

  void selectMethod(PaymentMethod method) {
    emit(state.copyWith(method: method));
  }

  void next() {
    final target = switch (state.step) {
      DonationStep.amount =>
        isAmountValid(state.amount) ? DonationStep.method : null,
      DonationStep.method => DonationStep.review,
      DonationStep.review => DonationStep.gateway,
      DonationStep.gateway ||
      DonationStep.success ||
      DonationStep.failed ||
      DonationStep.pending => null,
    };
    if (target != null) emit(state.copyWith(step: target));
  }

  /// Goes one step back. Returns false when there is nothing to go back to,
  /// so the screen can close the flow instead.
  bool back() {
    if (state.isProcessing) return true;
    final target = switch (state.step) {
      DonationStep.method => DonationStep.amount,
      DonationStep.review => DonationStep.method,
      DonationStep.gateway => DonationStep.review,
      DonationStep.amount ||
      DonationStep.success ||
      DonationStep.failed ||
      DonationStep.pending => null,
    };
    if (target == null) return false;
    emit(state.copyWith(step: target));
    return true;
  }

  void changeMethod() => emit(state.copyWith(step: DonationStep.method));

  void tryAgain() {
    emit(state.copyWith(step: DonationStep.gateway, clearFailure: true));
  }

  Future<void> pay({DonationStatus? mockOutcome}) async {
    final amount = state.amount;
    if (amount == null || state.isProcessing) return;
    emit(state.copyWith(isProcessing: true, clearFailure: true));

    final result = await _createDonation(
      DonationRequest(
        caseId: charityCase.id,
        caseTitle: charityCase.title,
        caseCode: charityCase.code,
        amount: amount,
        method: state.method,
        anonymous: state.anonymous,
        message: state.message.trim(),
        mockOutcome: mockOutcome,
      ),
    );
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            isProcessing: false,
            donation: value,
            step: switch (value.status) {
              DonationStatus.confirmed => DonationStep.success,
              DonationStatus.failed => DonationStep.failed,
              DonationStatus.refunded => DonationStep.failed,
              DonationStatus.pending => DonationStep.pending,
            },
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(isProcessing: false, failure: failure));
    }
  }
}
