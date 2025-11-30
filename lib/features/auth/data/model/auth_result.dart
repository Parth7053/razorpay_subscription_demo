import 'user_model.dart';

/// Result class for auth operations
class AuthResult {
  final bool success;
  final String message;
  final UserModel? user;

  const AuthResult._({required this.success, required this.message, this.user});

  factory AuthResult.success({required String message, UserModel? user}) {
    return AuthResult._(success: true, message: message, user: user);
  }

  factory AuthResult.failure({required String message}) {
    return AuthResult._(success: false, message: message);
  }

  @override
  String toString() {
    return 'AuthResult(success: $success, message: $message, user: $user)';
  }
}
