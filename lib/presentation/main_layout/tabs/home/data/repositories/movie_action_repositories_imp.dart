import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/data/data_source/movie_action_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/data/repositories/movie_action_repositories.dart';

class MovieActionRepositoriesImp implements MovieActionRepositories {
  MovieActionDataSource movieActionDataSource;

  MovieActionRepositoriesImp({required this.movieActionDataSource});

  @override
  Future<List<MovieDM>> getActionMovies() async{
 return await movieActionDataSource.getActionMovies();
  }
}
