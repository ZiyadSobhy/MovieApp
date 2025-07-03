import 'package:movie_app/presentation/main_layout/tabs/search/data/repositories/movie_search_repositories/movie_search_repositories.dart';

import '../../../browse/data/model/ResponseOfMovie.dart';

class MovieSearchUseCase {
  final MovieSearchRepositories movieSearchRepositories;

  MovieSearchUseCase({required this.movieSearchRepositories});

  Future<List<MovieDM>> call(String query) {
    return movieSearchRepositories.searchMovies(query);
  }
}
