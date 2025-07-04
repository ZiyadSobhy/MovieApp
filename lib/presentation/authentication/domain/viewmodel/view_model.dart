import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/ResetPasswordResponse.dart';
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
      emit(RegisterFailure(e.toString()));
    }
  }

  Future<void> resetPassword(
      String oldPassword,
      String newPassword,
      String token,
      ) async {
    emit(AuthLoading());
    try {
      final response = await authUSeCase.resetPassword(
        oldPassword,
        newPassword,
        token,
      );
      emit(ResetPasswordSuccess(response));
    } catch (e) {
      emit(ResetPasswordFailure(e.toString()));
    }
  }

  Future<void> login(LoginRequest request) async {
    emit(AuthLoading());
    try {
      final response = await authUSeCase.login(request);
      log(response.data!);
      emit(LoginSuccess(response.data!));
    } catch (e) {
      emit(LoginFailure(e.toString()));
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

class ResetPasswordSuccess extends AuthState {
  final ResetPasswordResponse response;
  ResetPasswordSuccess(this.response);
}

class RegisterFailure extends AuthState {
  final String error;
  RegisterFailure(this.error);
}

class LoginFailure extends AuthState {
  final String error;
  LoginFailure(this.error);
}

class ResetPasswordFailure extends AuthState {
  final String error;
  ResetPasswordFailure(this.error);
}
