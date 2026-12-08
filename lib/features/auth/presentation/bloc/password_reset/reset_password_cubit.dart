import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/usecases/reset_password.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this._resetPassword) : super(const ResetPasswordState());

  final ResetPassword _resetPassword;

  Future<void> submit({
    required String email,
    required String code,
    required String password,
  }) async {
    if (state.isSubmitting) return;
    emit(const ResetPasswordState(status: ResetPasswordStatus.submitting));

    final result = await _resetPassword(
      email: email,
      code: code,
      password: password,
    );
    if (isClosed) return;

    switch (result) {
      case Success():
        emit(const ResetPasswordState(status: ResetPasswordStatus.success));
      case Err(:final failure):
        emit(
          ResetPasswordState(
            status: ResetPasswordStatus.failure,
            failure: failure,
          ),
        );
    }
  }
}