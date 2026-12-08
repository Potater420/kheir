part of 'request_reset_cubit.dart';

enum RequestResetStatus { initial, sending, sent, failure }

class RequestResetState extends Equatable {
  const RequestResetState({
    this.status = RequestResetStatus.initial,
    this.email = '',
    this.failure,
  });

  final RequestResetStatus status;
  final String email;
  final Failure? failure;

  bool get isSending => status == RequestResetStatus.sending;

  @override
  List<Object?> get props => [status, email, failure];
}