import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';

import 'package:movie_app/presentation/main_layout/tabs/browse/components/build_elements_of_browse.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/tab_design.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/presentation/viewmodel/view_model.dart';
class BrowseTab extends StatefulWidget {
  const BrowseTab({super.key, this.initialGenre});
  final String? initialGenre;

  @override
  State<BrowseTab> createState() => _BrowseTabState();
}

class _BrowseTabState extends State<BrowseTab> {
  int selectedTabIndex = 0;
  Color selectedBackGroundColor = ColorManager.yellow;
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MovieCubit>();

    return BlocBuilder<MovieCubit, MovieState>(
      builder: (context, state) {
        if (state is MovieInitial) {
          cubit.fetchGenres();
          return const Center(child: CircularProgressIndicator());
        }

        final genres = cubit.genres;

        return Container(
          color: ColorManager.black,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              if (genres.isNotEmpty)
                Expanded(
                  flex: 2,
                  child: Material(
                    color: Colors.transparent,
                    child: DefaultTabController(
                      length: genres.length,
                      child: TabBar(
                        dividerColor: ColorManager.transparent,
                        isScrollable: true,
                        onTap: (int index) {
                          selectedTabIndex = index;
                          cubit.fetchMoviesByGenre(genres[index]);
                          setState(() {});
                        },
                        tabs: [
                          for (int i = 0; i < genres.length; i++)
                            TabDesign(
                              isSelected: selectedTabIndex == i,
                              tab: Tab(text: genres[i]),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              Expanded(
                flex: 11,
                child: Builder(
                  builder: (context) {
                    if (state is MovieLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is MovieLoaded) {
                      final movies = state.movies;
                      return GridView.builder(
                        padding: const EdgeInsets.all(8),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.7,
                        ),
                        itemCount: movies.length,
                        itemBuilder: (context, index) {
                          return BuildElementOfBrowse(
                            image: movies[index].largeCoverImage,
                            rate: movies[index].rating.toString(),
                            onTap: (){
                              Navigator.pushNamed(context, RouteManger.movieDetail,
                              arguments: movies[index].id,
                              );
                            },
                          );
                        },
                      );
                    } else if (state is MovieError) {
                      return Center(child: Text(state.message));
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
