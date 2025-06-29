import 'package:movie_app/presentation/authentication/data/models/LoginRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginResponse.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterResponse.dart';

abstract class AuthRemoteDataSource {
  Future<RegisterResponse> register(RegisterRequest registerRequest);

  Future<LoginResponse> login(LoginRequest loginRequest);
 //Future<void> resetPassword(String oldPassword,String newPassword ,String token);
}
