import 'package:equatable/equatable.dart';

import '../../domain/entities/app_user.dart';

enum AuthStatus { idle, loading, success, failure }

class AuthState extends Equatable {
  const AuthState({this.user, this.status = AuthStatus.idle, this.error});

  final AppUser? user;
  final AuthStatus status;
  final String? error;

  bool get isSignedIn => user != null;
  bool get isLoading => status == AuthStatus.loading;

  AuthState copyWith({
    AppUser? user,
    bool clearUser = false,
    AuthStatus? status,
    String? error,
    bool clearError = false,
  }) {
    return AuthState(
      user: clearUser ? null : (user ?? this.user),
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [user, status, error];
}
