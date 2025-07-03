import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/domain/usecases/movie_usecase.dart';
import '../../data/model/ResponseOfMovie.dart';

class MovieCubit extends Cubit<MovieState> {
  final MovieUseCase movieUseCase;

  MovieCubit(this.movieUseCase) : super(MovieInitial());

  List<String> genres = [];

  Future<void> fetchGenres() async {
    emit(MovieLoading());
    try {
      genres = await movieUseCase.getGenres();
      emit(GenresLoaded(genres));
      if (genres.isNotEmpty) {
        fetchMoviesByGenre(genres[0]);
      }
    } catch (e) {
      emit(MovieError("Failed to load genres: $e"));
    }
  }

  Future<void> fetchMoviesByGenre(String genre) async {
    emit(MovieLoading());
    try {
      final movies = await movieUseCase.getMoviesByGenre(genre);
      emit(MovieLoaded(movies));
    } catch (e) {
      emit(MovieError("Failed to load movies: $e"));
    }
  }
}

sealed class MovieState {}

class MovieInitial extends MovieState {}

class MovieLoading extends MovieState {}

class GenresLoaded extends MovieState {
  final List<String> genres;

  GenresLoaded(this.genres);
}

class MovieLoaded extends MovieState {
  final List<MovieDM> movies;

  MovieLoaded(this.movies);
}

class MovieError extends MovieState {
  final String message;

  MovieError(this.message);
}
