import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/core/widgets/custom_text_formed_field.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/presentation/viewmodel/search_viewmodel.dart';
import '../browse/presentation/viewmodel/view_model.dart';
import '../widgets/movie_card.dart';

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: ColorManager.black,
      body: Padding(
        padding: REdgeInsets.all(8.0),
        child: SafeArea(
          child: Column(
            children: [
              CustomTextFormedField(
                onChanged: (value) {
                  context.read<SearchCubit>().search(value);
                },
                hintText: loc.search,
                obscureText: false,
                prefixIcon: Icons.search_outlined,
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: BlocBuilder<SearchCubit, MovieState>(
                  builder: (context, state) {
                    if (state is MovieLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is MovieLoaded) {
                      final movies = state.movies;
                      if (movies.isEmpty) {
                        return Center(
                          child: Text(
                            loc.noResultsFound,
                            style: TextStyle(color: ColorManager.white),
                          ),
                        );
                      }
                      return GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 8.h,
                          crossAxisSpacing: 8.w,
                          childAspectRatio: 0.7,
                        ),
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
                      );
                    } else if (state is MovieError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: TextStyle(color: ColorManager.white),
                        ),
                      );
                    } else if (state is MovieInitial) {
                      return Center(
                        child: Text(
                          loc.startTypingToSearch,
                          style: TextStyle(color: ColorManager.white),
                        ),
                      );
                    }
                    return Container();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
