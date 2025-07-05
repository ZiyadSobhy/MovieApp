import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/model/MovieDetailResponse.dart';
import '../../data/model/MovieSuggestionsResponse.dart';
import '../../data/model/MovieCastResponse.dart';
import '../../domain/use_case/movie_detail_usecase.dart';

class MovieDetailCubit extends Cubit<MovieDetailState> {
  final MovieDetailUseCase movieDetailUseCase;

  MovieDetailResponse? _movieDetail;
  MovieSuggestionsResponse? _suggestions;
  MovieCastResponse? _parentalGuides;

  MovieDetailCubit(this.movieDetailUseCase) : super(MovieDetailInitial());

  Future<void> fetchAllMovieData(int movieId) async {
    emit(MovieDetailLoading());

    try {
      // تحميل كل البيانات دفعة واحدة
      _movieDetail = await movieDetailUseCase.fetchMovieDetails(movieId);
      _suggestions = await movieDetailUseCase.fetchMovieSuggestion(movieId);
      _parentalGuides = await movieDetailUseCase.fetchMovieCast(movieId);

      emit(
        MovieDetailFullLoaded(
          movieDetail: _movieDetail!,
          suggestions: _suggestions!,
          parentalGuides: _parentalGuides!,
        ),
      );
    } catch (e) {
      emit(MovieDetailError(e.toString()));
    }
  }
}

abstract class MovieDetailState {}

class MovieDetailInitial extends MovieDetailState {}

class MovieDetailLoading extends MovieDetailState {}

class MovieDetailFullLoaded extends MovieDetailState {
  final MovieDetailResponse movieDetail;
  final MovieSuggestionsResponse suggestions;
  final MovieCastResponse parentalGuides;

  MovieDetailFullLoaded({
    required this.movieDetail,
    required this.suggestions,
    required this.parentalGuides,
  });
}

class MovieDetailError extends MovieDetailState {
  final String message;
  MovieDetailError(this.message);
}
