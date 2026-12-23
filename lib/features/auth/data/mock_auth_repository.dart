import '../domain/auth_repository.dart';
import '../domain/auth_user.dart';

class MockAuthRepository implements AuthRepository {
  AuthUser? _user = const AuthUser(
    id: 'usr_01',
    name: 'Samir Haddad',
    email: 'samir@verdantfarm.io',
  );

  @override
  Future<AuthUser?> currentUser() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return _user;
  }

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (password.length < 6) {
      throw Exception('Invalid credentials');
    }
    _user = AuthUser(
      id: 'usr_01',
      name: email.split('@').first,
      email: email.trim(),
    );
    return _user!;
  }

  @override
  Future<AuthUser> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 950));
    _user = AuthUser(
      id: 'usr_01',
      name: name.trim(),
      email: email.trim(),
    );
    return _user!;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
  }

  @override
  Future<AuthUser> updateProfile({
    required String name,
    required String email,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _user = (_user ?? const AuthUser(id: 'usr_01', name: '', email: ''))
        .copyWith(name: name.trim(), email: email.trim());
    return _user!;
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _user = null;
  }
}
