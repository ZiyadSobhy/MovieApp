import 'package:dio/dio.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/data/data_sources/remote/profile_remote_data_source.dart';

import '../../model/ResposoneFetch.dart';

class ProfileRemoteApiDataSource implements ProfileRemoteDataSource {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://route-movie-apis.vercel.app/',
    ), //https://route-movie-apis.vercel.app/
  );

  // Inject Dio instance

  @override
  Future<ResposoneFetch> getProfile(String token) async {
    try {
      final response = await _dio.get(
        'profile',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return ResposoneFetch.fromJson(response.data);
      } else {
        throw Exception('Failed to fetch profile: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      final data = e.response?.data;
      final message =
          data is Map && data['message'] != null
              ? data['message'].toString()
              : 'Unknown error';

      throw Exception(message);
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  @override
  Future<String> updateProfile({
    required String token,
    String? name,
    String? email,
    String? phone,
    int? avaterId,
  }) async {
    final Dio dio = Dio(
      BaseOptions(baseUrl: 'https://route-movie-apis.vercel.app/'),
    );

    try {
      final response = await dio.patch(
        'profile',
        data: {
          if (name != null) "name": name,
          if (email != null) "email": email,
          if (phone != null) "phone": phone,
          if (avaterId != null) "avaterId": avaterId,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return response.data['message'] ?? "Profile updated.";
      } else {
        throw Exception("Failed to update profile: ${response.statusMessage}");
      }
    } on DioException catch (e) {
      final msg = e.response?.data['message'] ?? "Unknown error";
      throw Exception("Error: $msg");
    }
  }

  @override
  @override
  Future<String> deleteProfile({required String token}) async {
    try {
      final response = await _dio.delete(
        'profile',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return response.data['message'] ?? "Account deleted successfully.";
      } else {
        throw Exception("Failed to delete profile: ${response.statusMessage}");
      }
    } on DioException catch (e) {
      final msg = e.response?.data['message'] ?? "Unknown error";
      throw Exception("Error: $msg");
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }
}
