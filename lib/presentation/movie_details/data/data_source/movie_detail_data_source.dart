import 'package:movie_app/presentation/movie_details/data/model/MovieCastResponse.dart';
import 'package:movie_app/presentation/movie_details/data/model/MovieSuggestionsResponse.dart';

import '../model/MovieDetailResponse.dart';

abstract class MovieDetailDataSource{
  Future<MovieDetailResponse> fetchMovieDetails(int movieId);
  Future<MovieSuggestionsResponse>fetchMovieSuggestion(int movieId);
  Future<MovieCastResponse>fetchMovieCast(int movieId);


}



