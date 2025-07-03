import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/data/repositories/movie_action_repositories.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/data/repositories/movie_action_repositories_imp.dart';

class GetActionMoviesUseCase {
  final MovieActionRepositories repository;
  GetActionMoviesUseCase({
    required this.repository
});


  Future<List<MovieDM>> call() {
    return repository.getActionMovies();
  }
}
