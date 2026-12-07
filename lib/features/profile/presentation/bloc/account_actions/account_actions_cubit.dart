import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../../auth/domain/entities/app_user.dart';
import '../../../domain/usecases/delete_account.dart';
import '../../../domain/usecases/update_profile.dart';

part 'account_actions_state.dart';

/// Saving profile changes and deleting the account.
class AccountActionsCubit extends Cubit<AccountActionsState> {
  AccountActionsCubit({
    required this._updateProfile,
    required this._deleteAccount,
  }) : super(const AccountActionsState());

  final UpdateProfile _updateProfile;
  final DeleteAccount _deleteAccount;

  Future<void> saveProfile({
    required AppUser current,
    required String fullName,
    required String phone,
  }) async {
    if (state.isBusy) return;
    emit(const AccountActionsState(status: AccountActionStatus.saving));

    final result = await _updateProfile(
      current: current,
      fullName: fullName,
      phone: phone,
    );
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        emit(AccountActionsState(status: AccountActionStatus.saved, user: value));
      case Err(:final failure):
        emit(
          AccountActionsState(
            status: AccountActionStatus.failure,
            failure: failure,
          ),
        );
    }
  }

  Future<void> deleteAccount() async {
    if (state.isBusy) return;
    emit(const AccountActionsState(status: AccountActionStatus.deleting));

    final result = await _deleteAccount();
    if (isClosed) return;

    switch (result) {
      case Success():
        emit(const AccountActionsState(status: AccountActionStatus.deleted));
      case Err(:final failure):
        emit(
          AccountActionsState(
            status: AccountActionStatus.failure,
            failure: failure,
          ),
        );
    }
  }
}