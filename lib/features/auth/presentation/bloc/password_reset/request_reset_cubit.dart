import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/usecases/request_password_reset.dart';

part 'request_reset_state.dart';

/// Asks the server to email a recovery code. Used by the forgot-password
/// screen and by the "resend code" button on the code screen.
class RequestResetCubit extends Cubit<RequestResetState> {
  RequestResetCubit(this._requestReset) : super(const RequestResetState());

  final RequestPasswordReset _requestReset;

  Future<void> send(String email) async {
    if (state.isSending) return;
    emit(const RequestResetState(status: RequestResetStatus.sending));

    final result = await _requestReset(email);
    if (isClosed) return;

    switch (result) {
      case Success():
        emit(
          RequestResetState(
            status: RequestResetStatus.sent,
            email: email.trim(),
          ),
        );
      case Err(:final failure):
        emit(
          RequestResetState(
            status: RequestResetStatus.failure,
            failure: failure,
          ),
        );
    }
  }
}