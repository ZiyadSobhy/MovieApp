// viewmodel/search_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/domain/usecases/movie_search_usecase.dart';

import '../../../browse/presentation/viewmodel/view_model.dart';

class SearchCubit extends Cubit<MovieState> {
  final MovieSearchUseCase searchMoviesUseCase;

  SearchCubit(this.searchMoviesUseCase) : super(MovieInitial());

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      emit(MovieInitial());
      return;
    }
    emit(MovieLoading());
    try {
      final results = await searchMoviesUseCase.call(query);
      emit(MovieLoaded(results));
    } catch (e) {
      emit(MovieError("Search failed: $e"));
    }
  }
}
