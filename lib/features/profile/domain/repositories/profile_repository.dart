import '../../../../core/utils/results.dart';
import '../../../auth/domain/entities/app_user.dart';

abstract interface class ProfileRepository {
  /// Saves the editable details and returns the updated user.
  Future<Result<AppUser>> updateProfile({
    required AppUser current,
    required String fullName,
    required String phone,
  });

  Future<Result<void>> deleteAccount();
}