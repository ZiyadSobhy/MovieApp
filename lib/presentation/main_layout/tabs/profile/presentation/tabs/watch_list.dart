import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/presentation/movie_details/presentation/viewmodel/movie_detail_viewmodel.dart';

import '../../../../../../core/resources/constant_manager/constant_manager.dart';
import '../../../../../movie_details/data/model/MovieDetailResponse.dart';

class WatchList extends StatefulWidget {
  const WatchList({super.key});

  @override
  State<WatchList> createState() => _WatchListState();
}

class _WatchListState extends State<WatchList> {
  late MovieDetailCubit cubit;
  final Map<int, Movie> movieMap = {};

  @override
  void initState() {
    super.initState();
    cubit = context.read<MovieDetailCubit>();
    fetchAllMovies();
  }

  Future<void> fetchAllMovies() async {
    movieMap.clear();

    for (var id in ConstantManager.watchList) {
      try {
        final response = await cubit.movieDetailUseCase.fetchMovieDetails(id);
        final movie = response.data?.movie;
        if (movie != null) {
          movieMap[id] = movie;
        }
      } catch (_) {}
    }

    if (mounted) setState(() {});
  }

  void removeFromWatchList(int id) {
    setState(() {
      ConstantManager.watchList.remove(id);
      movieMap.remove(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      body:
          movieMap.isEmpty
              ? const Center(
                child: Text(
                  "No movies yet",
                  style: TextStyle(color: Colors.white),
                ),
              )
              : Padding(
                padding: const EdgeInsets.all(12.0),
                child: GridView.builder(
                  itemCount: movieMap.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final movieId = movieMap.keys.elementAt(index);
                    final movie = movieMap[movieId]!;

                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteManger.movieDetail,
                          arguments: movieId,
                        );
                      },
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: NetworkImage(
                                  movie.largeCoverImage ?? '',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                                size: 40,
                              ),
                              onPressed: () => removeFromWatchList(movieId),
                            ),
                          ),
                          Positioned(
                            top: 10,
                            left: 5,
                            child: Container(
                              height: 40,
                              width: 60,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.star,
                                    size: 16,
                                    color: Colors.yellow,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    movie.rating?.toStringAsFixed(1) ?? 'N/A',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
    );
  }
}
