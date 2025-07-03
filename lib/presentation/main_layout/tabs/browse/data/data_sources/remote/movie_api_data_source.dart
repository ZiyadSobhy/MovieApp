import 'package:dio/dio.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/data_sources/remote/movie_remote_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';

class MovieApiDataSource implements MovieRemoteDataSource {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://yts.mx/api/v2'));

  @override
  Future<List<String>> getGenres() async {
    try {
      final response = await _dio.get('/list_movies.json');
      final movies = response.data['data']['movies'] as List<dynamic>;
      final genresSet = <String>{};
      for (var movie in movies) {
        if (movie['genres'] != null) {
          genresSet.addAll(List<String>.from(movie['genres']));
        }
      }

      return genresSet.toList();
    } catch (e) {
      throw Exception("Failed to fetch genres: $e");
    }
  }

  @override
  Future<List<MovieDM>> getMoviesByGenre(String genre) async {
    try {
      final response = await _dio.get(
        '/list_movies.json',
        queryParameters: {'genre': genre},
      );

      final moviesJson = response.data['data']['movies'] as List<dynamic>;
      return moviesJson.map((movie) => MovieDM.fromJson(movie)).toList();
    } catch (e) {
      throw Exception("Failed to fetch movies by genre: $e");
    }
  }
}
