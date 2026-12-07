import '../../../../core/utils/results.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../repositories/profile_repository.dart';

class UpdateProfile {
  const UpdateProfile(this._repository);

  final ProfileRepository _repository;

  Future<Result<AppUser>> call({
    required AppUser current,
    required String fullName,
    required String phone,
  }) {
    return _repository.updateProfile(
      current: current,
      fullName: fullName,
      phone: phone,
    );
  }
}