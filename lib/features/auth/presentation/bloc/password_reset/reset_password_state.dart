part of 'reset_password_cubit.dart';

enum ResetPasswordStatus { initial, submitting, success, failure }

class ResetPasswordState extends Equatable {
  const ResetPasswordState({
    this.status = ResetPasswordStatus.initial,
    this.failure,
  });

  final ResetPasswordStatus status;
  final Failure? failure;

  bool get isSubmitting => status == ResetPasswordStatus.submitting;

  @override
  List<Object?> get props => [status, failure];
}