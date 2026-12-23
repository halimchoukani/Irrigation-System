import 'auth_user.dart';

abstract interface class AuthRepository {
  Future<AuthUser?> currentUser();
  Future<AuthUser> signIn({required String email, required String password});
  Future<AuthUser> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<void> sendPasswordResetEmail(String email);
  Future<AuthUser> updateProfile({required String name, required String email});
  Future<void> signOut();
}
