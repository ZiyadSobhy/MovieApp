import '../../../browse/data/model/ResponseOfMovie.dart';

abstract class MovieActionDataSource{
  Future<List<MovieDM>> getActionMovies();



}