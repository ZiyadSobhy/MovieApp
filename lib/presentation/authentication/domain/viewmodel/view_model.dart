import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginRequest.dart';
import 'package:movie_app/presentation/authentication/domain/usecases/auth_usecase.dart';

import '../../data/models/RegisterRequest.dart';
import '../../data/models/RegisterResponse.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.authUSeCase) : super(AuthInitial());
  final AuthUSeCase authUSeCase;

  Future<void> registerUser(RegisterRequest request) async {
    emit(AuthLoading());
    try {
      final response = await authUSeCase.register(request);
      emit(RegisterSuccess(response));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> login(LoginRequest request) async {
    emit(AuthLoading());
    try {
      final response = await authUSeCase.login(request);
      emit(LoginSuccess(response.data!));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}

sealed class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class RegisterSuccess extends AuthState {
  final RegisterResponse response;

  RegisterSuccess(this.response);
}

class LoginSuccess extends AuthState {
  final String token;
  LoginSuccess(this.token);
}

class AuthFailure extends AuthState {
  final String error;

  AuthFailure(this.error);
}
