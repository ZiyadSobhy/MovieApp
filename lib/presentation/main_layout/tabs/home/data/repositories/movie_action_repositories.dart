import '../../../browse/data/model/ResponseOfMovie.dart';

abstract class MovieActionRepositories{

  Future<List<MovieDM>> getActionMovies();

}