import 'package:movie_app/presentation/movie_details/data/data_source/movie_detail_data_source.dart';
import 'package:movie_app/presentation/movie_details/data/model/MovieCastResponse.dart';
import 'package:movie_app/presentation/movie_details/data/model/MovieDetailResponse.dart';
import 'package:movie_app/presentation/movie_details/data/model/MovieSuggestionsResponse.dart';

import 'movie_detail_repositories.dart';

class MovieDetailRepositoriesImp implements MovieDetailRepositories {
  MovieDetailDataSource movieDetailDataSource;

  MovieDetailRepositoriesImp({required this.movieDetailDataSource});

  @override
  Future<MovieDetailResponse> fetchMovieDetails(int movieId) async {
    return await movieDetailDataSource.fetchMovieDetails(movieId);
  }

  @override
  Future<MovieSuggestionsResponse> fetchMovieSuggestion(int movieId) async{
    return await movieDetailDataSource.fetchMovieSuggestion(movieId);
  }

  @override
  Future<MovieCastResponse> fetchMovieParentalGuides(int movieId)async{
    return await movieDetailDataSource.fetchMovieCast(movieId);
  }
}
