import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/services/supabase_service.dart';
import '../model/auth_result.dart';
import '../model/user_model.dart';

/// Abstract interface for authentication operations
abstract class AuthRepository {
  /// Sign in with email and password
  Future<AuthResult> signIn({required String email, required String password});

  /// Sign up with email and password
  Future<AuthResult> signUp({
    required String email,
    required String password,
    String? name,
  });

  /// Sign out current user
  Future<AuthResult> signOut();

  /// Send password reset email
  Future<AuthResult> resetPassword(String email);

  /// Check if user is authenticated
  bool get isAuthenticated;

  /// Get current user from users table
  Future<UserModel?> getCurrentUser();
}

/// Implementation of AuthRepository using Supabase
class AuthRepositoryImpl implements AuthRepository {
  final SupabaseClient _client;

  AuthRepositoryImpl() : _client = Get.find<SupabaseService>().client;

  /// Fetch user from users table by auth_id
  Future<UserModel?> _fetchUserByAuthId(String authId) async {
    try {
      final response = await _client
          .from('users')
          .select()
          .eq('auth_id', authId)
          .maybeSingle();

      if (response != null) {
        return UserModel.fromJson(response);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Create or update user record in users table
  Future<UserModel?> _upsertUserRecord({
    required String authId,
    required String email,
    String? fullName,
  }) async {
    try {
      final response = await _client
          .from('users')
          .upsert({
            'id': authId,
            'auth_id': authId,
            'email': email,
            'full_name': fullName ?? '',
          })
          .select()
          .single();

      return UserModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.session != null && response.user != null) {
        final user = await _fetchUserByAuthId(response.user!.id);
        return AuthResult.success(message: AppStrings.welcomeBack, user: user);
      }
      return AuthResult.failure(message: AppStrings.signInFailed);
    } on AuthException catch (e) {
      return AuthResult.failure(message: e.message);
    } catch (e) {
      return AuthResult.failure(message: AppStrings.unexpectedError);
    }
  }

  @override
  Future<AuthResult> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: name != null ? {'name': name} : null,
      );

      if (response.user != null) {
        final user = await _upsertUserRecord(
          authId: response.user!.id,
          email: email,
          fullName: name,
        );

        return AuthResult.success(
          message: AppStrings.accountCreated,
          user: user,
        );
      }
      return AuthResult.failure(message: AppStrings.signUpFailed);
    } on AuthException catch (e) {
      return AuthResult.failure(message: e.message);
    } catch (e) {
      return AuthResult.failure(message: AppStrings.unexpectedError);
    }
  }

  @override
  Future<AuthResult> signOut() async {
    try {
      await _client.auth.signOut();
      return AuthResult.success(message: AppStrings.signedOutSuccessfully);
    } on AuthException catch (e) {
      return AuthResult.failure(message: e.message);
    } catch (e) {
      return AuthResult.failure(message: AppStrings.unexpectedError);
    }
  }

  @override
  Future<AuthResult> resetPassword(String email) async {
    try {
      await _client.auth.resetPasswordForEmail(email);
      return AuthResult.success(message: AppStrings.passwordResetSent);
    } on AuthException catch (e) {
      return AuthResult.failure(message: e.message);
    } catch (e) {
      return AuthResult.failure(message: AppStrings.unexpectedError);
    }
  }

  @override
  bool get isAuthenticated => _client.auth.currentSession != null;

  @override
  Future<UserModel?> getCurrentUser() async {
    final authUser = _client.auth.currentUser;
    if (authUser == null) return null;
    return _fetchUserByAuthId(authUser.id);
  }
}
