import 'package:movie_app/presentation/main_layout/tabs/browse/data/repositories/movie_repository.dart';

import '../../data/model/ResponseOfMovie.dart';

class MovieUseCase {
  final MovieRepository movieRepository;

  MovieUseCase({required this.movieRepository});

  Future<List<MovieDM>> getMoviesByGenre(String genre)  {
    return  movieRepository.getMoviesByGenre(genre);
  }

  Future<List<String>> getGenres()  {
    return  movieRepository.getGenres();
  }
}
