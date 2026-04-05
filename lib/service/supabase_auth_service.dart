import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAuthService {
  final SupabaseClient _client = Supabase.instance.client;

  // SIGN UP
  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signUp(email: email, password: password);
  }

  // SIGN IN
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> resetPassword({required String email}) async {
    await _client.auth.resetPasswordForEmail(
      email,
      redirectTo: 'io.supabase.flutter://reset-callback',
    );
  }

  Future<void> updatePassword(String newPassword) async {
  await _client.auth.updateUser(
    UserAttributes(password: newPassword),
  );
}

  // SIGN OUT
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  // CURRENT USER
  User? get currentUser => _client.auth.currentUser;

  // AUTH STATE LISTENER
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;
}
