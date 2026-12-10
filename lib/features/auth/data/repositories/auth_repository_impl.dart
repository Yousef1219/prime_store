import '../../../../core/error/failure.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

/// Stands in for the auth API: validates input the way the backend would and
/// keeps the signed-in user for the session.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({this.latency = const Duration(milliseconds: 600)});

  final Duration latency;
  AppUser? _user;
  final Map<String, AppUser> _accounts = {};

  @override
  AppUser? get currentUser => _user;

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(latency);
    if (password.length < 8) {
      throw const AuthFailure('Password must be at least 8 characters');
    }
    final known = _accounts[email.toLowerCase()];
    final user = known ??
        AppUser(
          firstName: _capitalise(email.split('@').first),
          lastName: '',
          email: email,
        );
    _user = user;
    return user;
  }

  @override
  Future<AppUser> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String password,
  }) async {
    await Future<void>.delayed(latency);
    if (password.length < 8) {
      throw const AuthFailure('Password must be at least 8 characters');
    }
    final user = AppUser(
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
    );
    _accounts[email.toLowerCase()] = user;
    _user = user;
    return user;
  }

  @override
  Future<void> resetPassword(String email) async {
    await Future<void>.delayed(latency);
    if (email.trim().isEmpty) {
      throw const ValidationFailure('Enter your email address');
    }
  }

  @override
  Future<void> signOut() async {
    _user = null;
  }

  String _capitalise(String value) =>
      value.isEmpty ? value : value[0].toUpperCase() + value.substring(1);
}
