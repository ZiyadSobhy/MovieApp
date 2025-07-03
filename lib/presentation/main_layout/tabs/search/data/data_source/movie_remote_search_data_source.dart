import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';

abstract class MovieRemoteSearchDataSource{
  Future<List<MovieDM>>searchMovies(String query);

}