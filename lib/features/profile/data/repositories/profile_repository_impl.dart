import '../../../../core/error/failure_exception.dart';
import '../../../../core/utils/results.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remote);

  final ProfileRemoteDataSource _remote;

  @override
  Future<Result<AppUser>> updateProfile({
    required AppUser current,
    required String fullName,
    required String phone,
  }) {
    return _guard(
      () => _remote.updateProfile(
        current: current,
        fullName: fullName,
        phone: phone,
      ),
    );
  }

  @override
  Future<Result<void>> deleteAccount() => _guard(_remote.deleteAccount);

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on FailureException catch (error) {
      return Err(error.failure);
    }
  }
}