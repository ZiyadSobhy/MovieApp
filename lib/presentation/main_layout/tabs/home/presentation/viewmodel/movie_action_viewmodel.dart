import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';

import '../../domain/use_case/movie_action_usecase.dart';

abstract class MovieState {}

class MovieInitial extends MovieState {}

class MovieLoading extends MovieState {}

class MovieLoaded extends MovieState {
  final List<MovieDM> movies;

  MovieLoaded(this.movies);
}

class MovieError extends MovieState {
  final String message;

  MovieError(this.message);
}

class ActionMoviesCubit extends Cubit<MovieState> {
  final GetActionMoviesUseCase useCase;

  ActionMoviesCubit(this.useCase) : super(MovieInitial());

  Future<void> fetchActionMovies() async {
    emit(MovieLoading());
    try {
      final movies = await useCase();
      emit(MovieLoaded(movies));
    } catch (e) {
      emit(MovieError(e.toString()));
    }
  }
}
