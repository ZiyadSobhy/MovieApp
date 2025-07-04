import 'package:dio/dio.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/data/data_source/movie_remote_search_data_source.dart';

class MovieApiSearchDataSource implements MovieRemoteSearchDataSource{
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://yts.mx/api/v2')); //https://yts.mx/api/v2
  @override
  Future<List<MovieDM>> searchMovies(String query)async {
    try {
      final response = await _dio.get('/list_movies.json', queryParameters: {
        'query_term': query,
      });
      print('Response data: ${response.data}');

      final moviesJson = response.data['data']['movies'] as List<dynamic>?;

      if (moviesJson == null) {
        return [];
      }
      return moviesJson.map((e) => MovieDM.fromJson(e)).toList();
    } catch (e) {
      throw Exception("Search failed: $e");
    }

  }

}