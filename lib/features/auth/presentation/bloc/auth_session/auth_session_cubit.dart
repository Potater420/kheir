import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/results.dart';
import '../../../domain/entities/app_user.dart';
import '../../../domain/usecases/get_current_user.dart';
import '../../../domain/usecases/logout_user.dart';

part 'auth_session_state.dart';

/// Knows whether someone is signed in. Not signed in means "guest": the
/// person can browse, and is asked to sign in when they try to donate.
/// Lives for the whole app, so any screen can read it. It also reacts when
/// the network layer reports the session is over.
class AuthSessionCubit extends Cubit<AuthSessionState> {
  AuthSessionCubit({
    required this._getCurrentUser,
    required this._logoutUser,
    required Stream<void> sessionExpired,
  }) : super(const AuthSessionState()) {
    _expiredSubscription = sessionExpired.listen((_) {
      if (isClosed) return;
      emit(
        const AuthSessionState(
          status: AuthSessionStatus.unauthenticated,
          expired: true,
        ),
      );
    });
  }

  final GetCurrentUser _getCurrentUser;
  final LogoutUser _logoutUser;
  late final StreamSubscription<void> _expiredSubscription;

  String? _returnTo;

  bool get isSignedIn => state.status == AuthSessionStatus.authenticated;

  /// Remembers the screen to open after the person signs in or signs up, for
  /// example the case they wanted to donate to.
  void setReturnTo(String? location) => _returnTo = location;

  /// Gives back (and forgets) the remembered screen.
  String? takeReturnTo() {
    final location = _returnTo;
    _returnTo = null;
    return location;
  }

  /// Called once at startup (by the splash screen).
  Future<void> checkSession() async {
    final result = await _getCurrentUser();
    final user = switch (result) {
      Success(:final value) => value,
      Err() => null,
    };
    if (isClosed) return;
    emit(
      user == null
          ? const AuthSessionState(status: AuthSessionStatus.unauthenticated)
          : AuthSessionState(
              status: AuthSessionStatus.authenticated,
              user: user,
            ),
    );
  }

  void signedIn(AppUser user) {
    emit(
      AuthSessionState(status: AuthSessionStatus.authenticated, user: user),
    );
  }

  Future<void> signOut() async {
    final result = await _logoutUser();
    if (isClosed || result is! Success<void>) return;
    emit(const AuthSessionState(status: AuthSessionStatus.unauthenticated));
  }

  @override
  Future<void> close() async {
    await _expiredSubscription.cancel();
    return super.close();
  }
}