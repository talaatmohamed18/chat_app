import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';

import '../../data/models/user_model.dart';
import '../repo/auth_repo.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepository;

  AuthCubit(this._authRepository) : super(const AuthState());

  Future<void> init() async {
    final user = await _authRepository.getUser();
    if (user != null) {
      emit(state.copyWith(status: AuthStatus.authenticated, user: () => user));
    } else {
      emit(state.copyWith(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> login(String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final user = await _authRepository.login(email, password);

      emit(state.copyWith(status: AuthStatus.authenticated, user: () => user));
    } catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.toString()));
    }
  }

  Future<void> signup({
    required String fullname,
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final user = await _authRepository.signup(fullname, email, password);

      emit(state.copyWith(status: AuthStatus.authenticated, user: () => user));
    } catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.toString()));
    }
  }

  Future<void> logout() async {
    try {
      await _authRepository.logout();

      emit(state.copyWith(status: AuthStatus.unauthenticated));
    } catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.toString()));
    }
  }
}
