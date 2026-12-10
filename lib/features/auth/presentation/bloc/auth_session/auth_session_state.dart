part of 'auth_session_cubit.dart';

enum AuthSessionStatus { unknown, authenticated, unauthenticated }

class AuthSessionState extends Equatable {
  const AuthSessionState({
    this.status = AuthSessionStatus.unknown,
    this.user,
    this.expired = false,
  });

  final AuthSessionStatus status;
  final AppUser? user;

  /// True when the session ended because the server stopped accepting it,
  /// not because the person signed out.
  final bool expired;

  @override
  List<Object?> get props => [status, user, expired];
}