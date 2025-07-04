import '../model/MovieCastResponse.dart';
import '../model/MovieDetailResponse.dart';
import '../model/MovieSuggestionsResponse.dart';

abstract class MovieDetailRepositories{

  Future<MovieDetailResponse> fetchMovieDetails(int movieId);
  Future<MovieSuggestionsResponse>fetchMovieSuggestion(int movieId);
  Future<MovieCastResponse> fetchMovieParentalGuides(int movieId);

}