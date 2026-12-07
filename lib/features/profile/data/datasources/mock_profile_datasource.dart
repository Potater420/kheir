import '../../../auth/domain/entities/app_user.dart';
import 'profile_remote_datasource.dart';

/// Fake profile changes. Edits last until the app restarts, because the saved
/// session on the phone is not rewritten.
class MockProfileDataSource implements ProfileRemoteDataSource {
  const MockProfileDataSource();

  @override
  Future<AppUser> updateProfile({
    required AppUser current,
    required String fullName,
    required String phone,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return AppUser(
      id: current.id,
      fullName: fullName.trim(),
      email: current.email,
      phone: phone.trim(),
      type: current.type,
    );
  }

  /// The mock never contacts the server, so no real account is deleted. The
  /// app only signs out afterwards.
  @override
  Future<void> deleteAccount() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
  }
}