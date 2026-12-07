import '../../../auth/domain/entities/app_user.dart';

/// Where profile changes are sent. Today it is a mock.
abstract interface class ProfileRemoteDataSource {
  Future<AppUser> updateProfile({
    required AppUser current,
    required String fullName,
    required String phone,
  });

  Future<void> deleteAccount();
}