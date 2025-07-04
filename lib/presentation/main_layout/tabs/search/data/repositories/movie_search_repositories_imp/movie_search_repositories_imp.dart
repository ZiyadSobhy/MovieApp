import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/data/data_source/movie_remote_search_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/data/repositories/movie_search_repositories/movie_search_repositories.dart';

class MovieSearchRepositoriesImp implements MovieSearchRepositories {
  MovieRemoteSearchDataSource movieRemoteSearchDataSource;

  MovieSearchRepositoriesImp({required this.movieRemoteSearchDataSource});

  @override
  Future<List<MovieDM>> searchMovies(String query) async {
    return await movieRemoteSearchDataSource.searchMovies(query);
  }
}
