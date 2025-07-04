import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/model/MovieDetailResponse.dart';
import '../../data/model/MovieSuggestionsResponse.dart';
import '../../data/model/MovieCastResponse.dart'; // رغم إنه اسمه Cast، هو فيه Parental Guides
import '../../domain/use_case/movie_detail_usecase.dart';

class MovieDetailCubit extends Cubit<MovieDetailState> {
  final MovieDetailUseCase movieDetailUseCase;

  MovieDetailCubit(this.movieDetailUseCase) : super(MovieDetailInitial());

  MovieDetailResponse? movieDetail;
  MovieSuggestionsResponse? suggestions;
  MovieCastResponse? parentalGuides;

  Future<void> fetchMovieDetails(int movieId) async {
    emit(MovieDetailLoading());
    try {
      movieDetail = await movieDetailUseCase.fetchMovieDetails(movieId);
      emit(MovieDetailLoaded(movieDetail!));
    } catch (e) {
      emit(MovieDetailError(e.toString()));
    }
  }

  Future<void> fetchMovieSuggestion(int movieId) async {
    try {
      suggestions = await movieDetailUseCase.fetchMovieSuggestion(movieId);
      emit(MovieSuggestionLoaded(suggestions!));
    } catch (e) {
      emit(MovieSuggestionError(e.toString()));
    }
  }

  Future<void> fetchMovieParentalGuides(int movieId) async {
    try {
      parentalGuides = await movieDetailUseCase.fetchMovieCast(movieId);
      emit(MovieParentalGuideLoaded(parentalGuides!));
    } catch (e) {
      emit(MovieParentalGuideError(e.toString()));
    }
  }
}

abstract class MovieDetailState {}

class MovieDetailInitial extends MovieDetailState {}

class MovieDetailLoading extends MovieDetailState {}

class MovieDetailLoaded extends MovieDetailState {
  final MovieDetailResponse movieDetail;
  MovieDetailLoaded(this.movieDetail);
}

class MovieDetailError extends MovieDetailState {
  final String message;
  MovieDetailError(this.message);
}

class MovieSuggestionLoaded extends MovieDetailState {
  final MovieSuggestionsResponse suggestions;
  MovieSuggestionLoaded(this.suggestions);
}

class MovieSuggestionError extends MovieDetailState {
  final String message;
  MovieSuggestionError(this.message);
}

class MovieParentalGuideLoaded extends MovieDetailState {
  final MovieCastResponse parentalGuides;
  MovieParentalGuideLoaded(this.parentalGuides);
}

class MovieParentalGuideError extends MovieDetailState {
  final String message;
  MovieParentalGuideError(this.message);
}
