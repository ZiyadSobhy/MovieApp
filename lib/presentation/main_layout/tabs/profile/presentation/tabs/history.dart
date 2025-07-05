import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/presentation/movie_details/presentation/viewmodel/movie_detail_viewmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../core/resources/constant_manager/constant_manager.dart';
import '../../../../../movie_details/data/model/MovieDetailResponse.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  late MovieDetailCubit cubit;
  final Map<int, Movie> movieMap = {};

  @override
  void initState() {
    super.initState();
    cubit = context.read<MovieDetailCubit>();
    loadHistoryFromPrefs().then((_) => fetchAllMovies());
  }

  Future<void> loadHistoryFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? stringList = prefs.getStringList('history_list');
    if (stringList != null) {
      ConstantManager.historyList = stringList.map(int.parse).toList();
    }
  }

  Future<void> fetchAllMovies() async {
    movieMap.clear();
    for (var id in ConstantManager.historyList) {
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

  void removeFromHistoryList(int id) {
    setState(() {
      ConstantManager.historyList.remove(id);
      movieMap.remove(id);
    });
    saveHistoryList();
  }

  Future<void> saveHistoryList() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = ConstantManager.historyList.map((e) => e.toString()).toList();
    await prefs.setStringList('history_list', ids);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      body: movieMap.isEmpty
          ? Center(child: Image.asset(AssetsManger.emptyMovieList))
          : Padding(
        padding: REdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: movieMap.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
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
                      borderRadius: BorderRadius.circular(12.r),
                      image: DecorationImage(
                        image: NetworkImage(movie.largeCoverImage ?? ''),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      icon: Icon(
                        Icons.delete,
                        color: Colors.red,
                        size: 40.sp,
                      ),
                      onPressed: () => removeFromHistoryList(movieId),
                    ),
                  ),
                  Positioned(
                    top: 10.h,
                    left: 5.w,
                    child: Container(
                      height: 40.h,
                      width: 60.w,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.star,
                            size: 16.sp,
                            color: Colors.yellow,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            movie.rating?.toStringAsFixed(1) ?? 'N/A',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.sp,
                            ),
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


