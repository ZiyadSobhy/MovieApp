import 'package:movie_app/presentation/movie_details/data/repositories/movie_detail_repositories.dart';

import '../../data/model/MovieCastResponse.dart';
import '../../data/model/MovieDetailResponse.dart';
import '../../data/model/MovieSuggestionsResponse.dart';

class MovieDetailUseCase {
  MovieDetailRepositories movieDetailRepositories;

  MovieDetailUseCase({required this.movieDetailRepositories});

  Future<MovieDetailResponse> fetchMovieDetails(int movieId) {
    return movieDetailRepositories.fetchMovieDetails(movieId);
  }
  Future<MovieSuggestionsResponse>fetchMovieSuggestion(int movieId){
    return movieDetailRepositories.fetchMovieSuggestion(movieId);
  }
  Future<MovieCastResponse> fetchMovieCast(int movieId){
    return movieDetailRepositories.fetchMovieParentalGuides(movieId);
  }
}
