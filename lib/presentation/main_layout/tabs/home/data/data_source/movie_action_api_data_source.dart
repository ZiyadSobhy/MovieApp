import 'package:dio/dio.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/data/data_source/movie_action_data_source.dart';

class MovieActionApiDataSource implements MovieActionDataSource {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://yts.mx/api/v2'));

  @override
  Future<List<MovieDM>> getActionMovies() async {
    try {
      final response = await _dio.get(
        '/list_movies.json',
        queryParameters: {
          'genre': 'Action',
          'limit': 30,
          'sort_by': 'date_added',
          'order_by': 'desc',
        },
      );

      final moviesJson = response.data['data']['movies'] as List<dynamic>;
      return moviesJson.map((e) => MovieDM.fromJson(e)).toList();
    } catch (e) {
      throw Exception("Failed to fetch action movies: $e");
    }
  }
}
