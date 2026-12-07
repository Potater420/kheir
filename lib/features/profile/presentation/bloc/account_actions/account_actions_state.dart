part of 'account_actions_cubit.dart';

enum AccountActionStatus { idle, saving, saved, deleting, deleted, failure }

class AccountActionsState extends Equatable {
  const AccountActionsState({
    this.status = AccountActionStatus.idle,
    this.user,
    this.failure,
  });

  final AccountActionStatus status;
  final AppUser? user;
  final Failure? failure;

  bool get isSaving => status == AccountActionStatus.saving;

  bool get isDeleting => status == AccountActionStatus.deleting;

  bool get isBusy => isSaving || isDeleting;

  @override
  List<Object?> get props => [status, user, failure];
}