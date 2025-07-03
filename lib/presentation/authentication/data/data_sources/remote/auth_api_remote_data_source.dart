import 'package:dio/dio.dart';
import 'package:movie_app/presentation/authentication/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginResponse.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterRequest.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterResponse.dart';
import 'package:movie_app/presentation/authentication/data/models/ResetPasswordResponse.dart';

class AuthApiRemoteDataSource implements AuthRemoteDataSource {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://route-movie-apis.vercel.app/'), //  https://route-movie-apis.vercel.app/
  );

  @override
  Future<RegisterResponse> register(RegisterRequest registerRequest) async {
    try {
      final response = await _dio.post(
        'auth/register',
        data: registerRequest.toJson(),
      );

      if (response.statusCode == 201) {
        return RegisterResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to register: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final data = e.response!.data;
        final message = data['message'];

        if (message is List && message.isNotEmpty) {
          final combinedMessage = message.join('\n');
          throw Exception(combinedMessage);
        }

        if (message is String) {
          throw Exception(message);
        }

        throw Exception('Unknown server error');
      } else {
        throw Exception('Connection error. Please try again.');
      }
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    try {
      final response = await _dio.post(
        'auth/login',
        data: loginRequest.toJson(),
      );
      if (response.statusCode == 200) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to login: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final data = e.response!.data;
        final message = data['message'];

        if (message is List && message.isNotEmpty) {
          final combinedMessage = message.join('\n');
          throw Exception(combinedMessage);
        }

        if (message is String) {
          throw Exception(message);
        }

        throw Exception('Unknown server error');
      } else {
        throw Exception('Connection error. Please try again.');
      }
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  @override
  Future<ResetPasswordResponse> resetPassword(
    String oldPassword,
    String newPassword,
    String token,
  ) async {
    try {
      final response = await _dio.patch(
        'auth/reset-password',
        data: {'oldPassword': oldPassword, 'newPassword': newPassword},
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 201) {
        // Password reset was successful
        return ResetPasswordResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to reset password: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final data = e.response!.data;
        final message = data['message'];

        if (message is List && message.isNotEmpty) {
          final combinedMessage = message.join('\n');
          throw Exception(combinedMessage);
        }

        if (message is String) {
          throw Exception(message);
        }

        throw Exception('Unknown server error');
      } else {
        throw Exception('Connection error. Please try again.');
      }
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }



}
