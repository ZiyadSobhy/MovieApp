import '../model/ResponseOfMovie.dart';

abstract class MovieRepository{
  Future<List<MovieDM>> getMoviesByGenre(String genre);

  Future<List<String>> getGenres();
}