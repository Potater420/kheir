import 'package:equatable/equatable.dart';

/// What the reset screen needs: the email and the code the person typed.
class PasswordResetDraft extends Equatable {
  const PasswordResetDraft({required this.email, required this.code});

  final String email;
  final String code;

  @override
  List<Object?> get props => [email, code];
}