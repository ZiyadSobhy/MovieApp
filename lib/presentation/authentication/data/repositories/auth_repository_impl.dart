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

  AuthRepositoryImpl({required this.authRemoteDataSource});

  @override
  Future<RegisterResponse> register(RegisterRequest registerRequest) async {
    return await authRemoteDataSource.register(registerRequest);
  }

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    return await authRemoteDataSource.login(loginRequest);
  }


}
