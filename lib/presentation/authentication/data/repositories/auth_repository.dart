import 'package:movie_app/presentation/authentication/data/models/LoginRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginResponse.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterResponse.dart';
import 'package:movie_app/presentation/authentication/data/models/ResetPasswordRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/ResetPasswordResponse.dart';

abstract class AuthRepository {
  Future<RegisterResponse> register(RegisterRequest registerRequest);

  Future<LoginResponse> login(LoginRequest loginRequest);

  // Future<ResetPasswordResponse> resetPassword(
  //   ResetPasswordRequest resetPasswordRequest,
  // );
}
