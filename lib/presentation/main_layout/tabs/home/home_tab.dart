import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/core/widgets/custom_text_button.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/presentation/viewmodel/movie_action_viewmodel.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/widgets/slider_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../browse/browse_tab.dart';
import '../widgets/movie_card.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late ActionMoviesCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<ActionMoviesCubit>();
    cubit.fetchActionMovies();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActionMoviesCubit, MovieState>(
      builder: (context, state) {
        if (state is MovieLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is MovieLoaded) {
          final movies = state.movies;
          return Column(
            children: [
              SliderWidget(movies: movies),
              Container(
                color: ColorManager.black,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      AppLocalizations.of(context)!.action, // ← "Action"
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.normal,
                        fontSize: 20,
                        color: ColorManager.white,
                      ),
                    ),
                    const Spacer(),
                    CustomTextButton(
                      text: AppLocalizations.of(context)!.see_more, // ← "See More"
                      icon: Icons.arrow_forward,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BrowseTab(
                              initialGenre: "Action",
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  color: ColorManager.black,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: movies.length,
                    itemBuilder: (context, index) {
                      final movie = movies[index];
                      return MovieCard(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RouteManger.movieDetail,
                            arguments: movie.id,
                          );
                        },
                        image: movie.largeCoverImage,
                        rate: movie.rating.toString(),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        } else if (state is MovieError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: Colors.white),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
