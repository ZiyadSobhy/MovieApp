import 'package:movie_app/presentation/authentication/data/models/LoginRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginResponse.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/ResetPasswordResponse.dart';

import '../../data/models/RegisterResponse.dart';
import '../../data/repositories/auth_repository.dart';

class AuthUSeCase {
  final AuthRepository repository;

  AuthUSeCase({required this.repository});

  Future<RegisterResponse> register(RegisterRequest request) {
    return repository.register(request);
  }

  Future<LoginResponse> login(LoginRequest loginRequest) {
    return repository.login(loginRequest);
  }

  Future<ResetPasswordResponse> resetPassword(
    String oldPassword,
    String newPassword,
    String token,
  ) async {
    return repository.resetPassword(oldPassword, newPassword, token);
  }
}
