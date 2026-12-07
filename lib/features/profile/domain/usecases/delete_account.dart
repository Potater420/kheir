import '../../../../core/utils/results.dart';
import '../repositories/profile_repository.dart';

class DeleteAccount {
  const DeleteAccount(this._repository);

  final ProfileRepository _repository;

  Future<Result<void>> call() => _repository.deleteAccount();
}