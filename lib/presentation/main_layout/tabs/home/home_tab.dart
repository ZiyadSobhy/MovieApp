import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/build_elements_of_browse.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/presentation/viewmodel/movie_action_viewmodel.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/widgets/slider_widget.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/widgets/movie_card.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/widgets/custom_text_button.dart';
import 'package:google_fonts/google_fonts.dart';

import '../browse/browse_tab.dart';


class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = context.read<ActionMoviesCubit>();
        cubit.fetchActionMovies();
        return cubit;
      },
      child: BlocBuilder<ActionMoviesCubit, MovieState>(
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
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        "Action",
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.normal,
                          fontSize: 20,
                          color: ColorManager.white,
                        ),
                      ),
                      Spacer(),
                      CustomTextButton(
                        text: "See More",
                        icon: Icons.arrow_forward,
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                              builder: (_) => BrowseTab(
                            initialGenre: "Action",
                          ),
                          ));
                        }



                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    color: ColorManager.black,
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: movies.length,
                      itemBuilder: (context, index) {
                        final movie = movies[index];
                        return BuildElementOfBrowse(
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
            return Center(child: Text(state.message));
          }
          return Container();
        },
      ),
    );
  }
}
