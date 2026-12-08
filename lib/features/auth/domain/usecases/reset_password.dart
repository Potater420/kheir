import '../../../../core/utils/results.dart';
import '../repositories/auth_repository.dart';

class ResetPassword {
  const ResetPassword(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({
    required String email,
    required String code,
    required String password,
  }) {
    return _repository.resetPassword(
      email: email,
      code: code,
      password: password,
    );
  }
}