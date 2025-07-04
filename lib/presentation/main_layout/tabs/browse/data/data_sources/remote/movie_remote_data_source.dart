import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieDM>> getMoviesByGenre(String genre);

  Future<List<String>> getGenres();
}
