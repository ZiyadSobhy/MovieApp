import 'package:movie_app/presentation/authentication/data/data_sources/local/auth_local_data_source.dart';
import 'package:movie_app/presentation/authentication/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginResponse.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterRequest.dart';

import 'package:movie_app/presentation/authentication/data/models/RegisterResponse.dart';
import 'package:movie_app/presentation/authentication/data/models/ResetPasswordRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/ResetPasswordResponse.dart';

import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  final AuthLocalDataStore authLocalDataStore;

  AuthRepositoryImpl(this.authLocalDataStore, {
    required this.authRemoteDataSource,
  });

  @override
  Future<RegisterResponse> register(RegisterRequest registerRequest) async {
    return await authRemoteDataSource.register(registerRequest);
  }

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    final response = await authRemoteDataSource.login(loginRequest);
    authLocalDataStore.saveToken(response.data!);
    return response;
  }

  @override
  Future<ResetPasswordResponse> resetPassword(String oldPassword,
      String newPassword, String token) async {
    return await authRemoteDataSource.resetPassword(oldPassword, newPassword, token);
  }



}
