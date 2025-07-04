import '../../../../browse/data/model/ResponseOfMovie.dart';

abstract class MovieSearchRepositories{

  Future<List<MovieDM>> searchMovies(String query);


}