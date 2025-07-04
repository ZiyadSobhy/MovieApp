import 'package:movie_app/presentation/main_layout/tabs/browse/data/data_sources/remote/movie_remote_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/model/ResponseOfMovie.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/repositories/movie_repository.dart';

class MovieRepositoryImp implements MovieRepository {
  final MovieRemoteDataSource movieRemoteDataSource;

  MovieRepositoryImp({required this.movieRemoteDataSource});

  @override
  Future<List<String>> getGenres() async {
    return await movieRemoteDataSource.getGenres();
  }

  @override
  Future<List<MovieDM>> getMoviesByGenre(String genre) async {
    return await movieRemoteDataSource.getMoviesByGenre(genre);
  }
}
