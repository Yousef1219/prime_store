import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failure.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(AuthState(user: _repository.currentUser));

  final AuthRepository _repository;

  void resetStatus() =>
      emit(state.copyWith(status: AuthStatus.idle, clearError: true));

  Future<bool> signIn(String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading, clearError: true));
    try {
      final user = await _repository.signIn(email: email, password: password);
      emit(AuthState(user: user, status: AuthStatus.success));
      return true;
    } on Failure catch (failure) {
      emit(state.copyWith(status: AuthStatus.failure, error: failure.message));
      return false;
    }
  }

  Future<bool> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, clearError: true));
    try {
      final user = await _repository.signUp(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone: phone,
        password: password,
      );
      emit(AuthState(user: user, status: AuthStatus.success));
      return true;
    } on Failure catch (failure) {
      emit(state.copyWith(status: AuthStatus.failure, error: failure.message));
      return false;
    }
  }

  Future<bool> resetPassword(String email) async {
    emit(state.copyWith(status: AuthStatus.loading, clearError: true));
    try {
      await _repository.resetPassword(email);
      emit(state.copyWith(status: AuthStatus.success));
      return true;
    } on Failure catch (failure) {
      emit(state.copyWith(status: AuthStatus.failure, error: failure.message));
      return false;
    }
  }

  Future<void> signOut() async {
    await _repository.signOut();
    emit(const AuthState());
  }
}
