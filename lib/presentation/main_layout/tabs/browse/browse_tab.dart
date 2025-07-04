import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/tab_design.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/presentation/viewmodel/view_model.dart';
import 'package:movie_app/presentation/main_layout/tabs/widgets/movie_card.dart';

class BrowseTab extends StatefulWidget {
  const BrowseTab({super.key, this.initialGenre});
  final String? initialGenre;

  @override
  State<BrowseTab> createState() => _BrowseTabState();
}

class _BrowseTabState extends State<BrowseTab> with TickerProviderStateMixin {
  late TabController _tabController;
  int selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<MovieCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (cubit.genres.isNotEmpty && widget.initialGenre != null) {
        final index = cubit.genres.indexOf(widget.initialGenre!);
        if (index != -1) {
          setState(() {
            selectedTabIndex = index;
            _tabController.index = index;
          });
          cubit.fetchMoviesByGenre(widget.initialGenre!);
        } else {
          cubit.fetchMoviesByGenre(cubit.genres[0]);
        }
      } else {
        cubit.fetchGenres();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final cubit = context.read<MovieCubit>();
    if (cubit.genres.isNotEmpty) {
      _tabController = TabController(length: cubit.genres.length, vsync: this, initialIndex: selectedTabIndex);
      _tabController.addListener(() {
        if (_tabController.indexIsChanging) {
          setState(() {
            selectedTabIndex = _tabController.index;
          });
          cubit.fetchMoviesByGenre(cubit.genres[selectedTabIndex]);
        }
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MovieCubit>();

    return BlocBuilder<MovieCubit, MovieState>(
      builder: (context, state) {
        if (state is MovieInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        final genres = cubit.genres;

        if (genres.isEmpty) {
          return const Center(child: Text("No genres available"));
        }

        return Container(
          color: ColorManager.black,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Material(
                  color: Colors.transparent,
                  child: TabBar(
                    controller: _tabController,
                    dividerColor: Colors.transparent,
                    isScrollable: true,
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
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.7,
                        ),
                        itemCount: movies.length,
                        itemBuilder: (context, index) {
                          return MovieCard(
                            image: movies[index].largeCoverImage,
                            rate: movies[index].rating.toString(),
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                RouteManger.movieDetail,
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
