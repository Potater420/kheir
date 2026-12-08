import '../../../../core/error/failure_exception.dart';
import '../../../../core/utils/results.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  Future<Result<AppUser?>> getCurrentUser() {
    return _guard<AppUser?>(_remote.getCurrentUser);
  }

  @override
  Future<Result<AppUser>> login({
    required String identifier,
    required String password,
  }) {
    return _guard<AppUser>(
      () => _remote.login(identifier: identifier, password: password),
    );
  }

  @override
  Future<Result<void>> requestRegistrationCode({
    required String email,
    required String phone,
  }) {
    return _guard<void>(
      () => _remote.requestRegistrationCode(email: email, phone: phone),
    );
  }

  @override
  Future<Result<AppUser>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String code,
  }) {
    return _guard<AppUser>(
      () => _remote.register(
        fullName: fullName,
        email: email,
        phone: phone,
        password: password,
        code: code,
      ),
    );
  }

  @override
  Future<Result<void>> logout() {
    return _guard<void>(() async {
      await _remote.logout();
    });
  }

  @override
  Future<Result<void>> requestPasswordReset({required String email}) {
    return _guard<void>(() => _remote.requestPasswordReset(email: email));
  }

  @override
  Future<Result<void>> resetPassword({
    required String email,
    required String code,
    required String password,
  }) {
    return _guard<void>(
      () => _remote.resetPassword(email: email, code: code, password: password),
    );
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on FailureException catch (error) {
      return Err(error.failure);
    }
  }
}
