import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  AuthService._();

  static final SupabaseClient _supabase = Supabase.instance.client;

  /// Returns the currently logged-in user.
  static User? get currentUser => _supabase.auth.currentUser;

  /// Returns true if a user is logged in.
  static bool get isLoggedIn => currentUser != null;

  /// Register a new user using email and password.
  static Future<AuthResponse> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email.trim(),
        password: password,
        data: {
          'full_name': fullName.trim(),
        },
      );

      return response;
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Something went wrong while creating your account.',
      );
    }
  }

  /// Login using email and password.
  static Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );

      return response;
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Unable to login. Please try again.',
      );
    }
  }

  /// Sign in with Google.
  static Future<void> signInWithGoogle() async {
    try {
      await _supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: kIsWeb
            ? null
            : 'io.supabase.flutter://login-callback',
      );
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Google sign in failed.',
      );
    }
  }

  /// Send password reset email.
  static Future<void> sendPasswordResetEmail({
    required String email,
  }) async {
    try {
      await _supabase.auth.resetPasswordForEmail(
        email.trim(),
      );
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Failed to send password reset email.',
      );
    }
  }

  /// Update password after opening the reset link.
  static Future<UserResponse> updatePassword({
    required String newPassword,
  }) async {
    try {
      final response = await _supabase.auth.updateUser(
        UserAttributes(
          password: newPassword,
        ),
      );

      return response;
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Unable to update password.',
      );
    }
  }

  /// Logout current user.
  static Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Logout failed.',
      );
    }
  }

  /// Alias for signOut()
  static Future<void> logout() async {
    await signOut();
  }

  /// Listen to authentication state changes.
  static Stream<AuthState> get authStateChanges =>
      _supabase.auth.onAuthStateChange;
}