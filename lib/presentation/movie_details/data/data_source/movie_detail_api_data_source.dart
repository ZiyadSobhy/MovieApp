import 'package:dio/dio.dart';
import 'package:movie_app/presentation/movie_details/data/data_source/movie_detail_data_source.dart';
import 'package:movie_app/presentation/movie_details/data/model/MovieCastResponse.dart';
import 'package:movie_app/presentation/movie_details/data/model/MovieDetailResponse.dart';
import 'package:movie_app/presentation/movie_details/data/model/MovieSuggestionsResponse.dart';

class MovieDetailApiDataSource implements MovieDetailDataSource {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://yts.mx/api/v2/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
    ),
  );

  @override
  Future<MovieDetailResponse> fetchMovieDetails(int movieId) async {
    try {
      final response = await _dio.get(
        'movie_details.json',
        queryParameters: {
          'movie_id': movieId,
          'with_images': true,
          'with_cast': true,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        return MovieDetailResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to load movie details');
      }
    } on DioException catch (e) {
      throw Exception('Dio Error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected Error: $e');
    }
  }

  @override
  Future<MovieSuggestionsResponse> fetchMovieSuggestion(int movieId) async {
    try {
      final response = await _dio.get(
        'movie_suggestions.json',
        queryParameters: {'movie_id': movieId},
      );

      if (response.statusCode == 200 && response.data != null) {
        return MovieSuggestionsResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to load movie suggestions');
      }
    } on DioException catch (e) {
      throw Exception('Dio Error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected Error: $e');
    }
  }

  @override
  Future<MovieCastResponse> fetchMovieCast(int movieId) async {
    try {
      final response = await _dio.get(
        'movie_parental_guides.json',
        queryParameters: {'movie_id': movieId},
      );

      if (response.statusCode == 200 && response.data != null) {
        return MovieCastResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to load parental guides');
      }
    } on DioException catch (e) {
      throw Exception('Dio Error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected Error: $e');
    }
  }
}
