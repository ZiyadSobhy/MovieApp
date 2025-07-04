import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/resources/constant_manager/constant_manager.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/presentation/movie_details/presentation/viewmodel/movie_detail_viewmodel.dart';
import 'package:movie_app/presentation/movie_details/widgets/cast_container.dart';
import 'package:movie_app/presentation/movie_details/widgets/custom_genres.dart';
import 'package:movie_app/presentation/movie_details/widgets/custom_movie_icons.dart';
import 'package:movie_app/presentation/movie_details/widgets/custom_text_title.dart';
import 'package:movie_app/presentation/movie_details/widgets/screen_shot_container.dart';
import 'package:url_launcher/url_launcher.dart';

import '../main_layout/tabs/widgets/movie_card.dart';

class MovieDetails extends StatefulWidget {
  final int movieId;

  const MovieDetails({super.key, required this.movieId});

  @override
  State<MovieDetails> createState() => _MovieDetailsState();
}

class _MovieDetailsState extends State<MovieDetails> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<MovieDetailCubit>();
    cubit.fetchMovieDetails(widget.movieId);

    cubit.fetchMovieSuggestion(widget.movieId);
    cubit.fetchMovieParentalGuides(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,

      body: BlocBuilder<MovieDetailCubit, MovieDetailState>(
        builder: (context, state) {
          final cubit = context.read<MovieDetailCubit>();
          final movie = cubit.movieDetail?.data?.movie;
          log('Intro: ${movie?.descriptionIntro}');
          log('Full: ${movie?.descriptionFull}');

          final suggestions = cubit.suggestions?.data?.movies ?? [];

          if (state is MovieDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is MovieDetailError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (movie == null) {
            return const Center(
              child: Text(
                'No movie data available.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main Cover Image
                SizedBox(
                  width: double.infinity,
                  height: 645.h,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        movie.largeCoverImage ?? '',
                        fit: BoxFit.cover,
                      ),
                      Image.asset(AssetsManger.gradiant2, fit: BoxFit.cover),
                      Positioned(
                        top: 30.h,
                        left: 16.w,
                        child: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: SvgPicture.asset(SvgsManger.arrowBack),
                        ),
                      ),
                      Positioned(
                        top: 30.h,
                        right: 22.w,
                        child: IconButton(
                          onPressed: () {
                            if (!ConstantManager.watchList.contains(widget.movieId)) {
                              ConstantManager.watchList.add(widget.movieId);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Added to watch list')),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(

                                const SnackBar(content: Text('Already in watch list')),
                              );
                            }
                            setState(() {});
                          },
                          icon: !ConstantManager.watchList.contains(
                              widget.movieId) ? SvgPicture.asset(
                              SvgsManger.saveIcon) : SvgPicture.asset(
                              SvgsManger.selectedMovieIcon),
                        ),
                      ),
                      Center(
                        child: IconButton(
                          onPressed: () async {
                            final url = movie.url;
                            log('Movie URL: $url');

                            if (url == null || url.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('No video URL available'),
                                ),
                              );
                              return;
                            }

                            final uri = Uri.tryParse(url);
                            if (uri == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Invalid movie URL'),
                                ),
                              );
                              return;
                            }

                            if (await canLaunchUrl(uri)) {
                              await launchUrl(
                                uri,
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Cannot launch this movie URL'),
                                ),
                              );
                            }

                            if (!ConstantManager.historyList.contains(widget.movieId)) {
                              ConstantManager.historyList.add(widget.movieId);
                            }
                            setState(() {});
                          },

                          icon: SvgPicture.asset(SvgsManger.playButton),
                        ),
                      ),
                      Positioned(
                        left: 28.w,
                        right: 28.w,
                        bottom: 66.h,
                        child: Text(
                          movie.titleLong ?? '',
                          style: GoogleFonts.roboto(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: ColorManager.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Positioned(
                        left: 28.w,
                        right: 28.w,
                        bottom: 8.h,
                        child: Text(
                          movie.year?.toString() ?? '',
                          style: GoogleFonts.roboto(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: ColorManager.greyAD,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),

                // Watch Button
                CustomElevatedButton(
                  text: "Watch",
                  onPressed: () async {
                    final url = movie.url;
                    log('Movie URL: $url');

                    if (url == null || url.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('No video URL available')),
                      );
                      return;
                    }

                    final uri = Uri.tryParse(url);
                    if (uri == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Invalid movie URL')),
                      );
                      return;
                    }

                    if (await canLaunchUrl(uri)) {
                      await launchUrl(
                        uri,
                        mode: LaunchMode.externalApplication,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Cannot launch this movie URL'),
                        ),
                      );
                    }

                        if (!ConstantManager.historyList.contains(widget.movieId)) {
                          ConstantManager.historyList.add(widget.movieId);
                        }
                        setState(() {});

                  },
                  backgroundColor: ColorManager.red,
                  foregroundColor: ColorManager.white,
                ),

                // Icons Row
                Row(
                  children: [
                    CustomMovieIcons(
                      iconPath: SvgsManger.heartIcon,
                      about: movie.likeCount ?? 0,
                    ),
                    CustomMovieIcons(
                      iconPath: SvgsManger.clockIcon,
                      about: movie.runtime ?? 0,
                    ),
                    CustomMovieIcons(
                      iconPath: SvgsManger.starIcon,
                      about: movie.rating?.toInt() ?? 0,
                    ),
                  ],
                ),

                // Screenshots
                CustomTextTitle(text: "Screen Shots"),
                if (movie.largeScreenshotImage1 != null)
                  ScreenShotContainer(imagePath: movie.largeScreenshotImage1!),
                if (movie.largeScreenshotImage2 != null)
                  ScreenShotContainer(imagePath: movie.largeScreenshotImage2!),
                if (movie.largeScreenshotImage3 != null)
                  ScreenShotContainer(imagePath: movie.largeScreenshotImage3!),

                // Similar Movies
                CustomTextTitle(text: "Similar"),
                if (suggestions.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: suggestions.length,
                      itemBuilder: (context, i) {
                        final m = suggestions[i];
                        return MovieCard(
                          onTap:
                              () => Navigator.pushReplacementNamed(
                            context,
                            RouteManger.movieDetail,
                            arguments: m.id,
                          ),
                          image: m.mediumCoverImage ?? '',
                          rate: m.rating?.toString() ?? '0.0',
                        );
                      },
                    ),
                  ),

                // Summary
                CustomTextTitle(text: "Summary"),
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Text(
                    _cleanDescription(
                      movie.descriptionIntro,
                      movie.descriptionFull,
                    ),
                    style: GoogleFonts.roboto(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.normal,
                      color: ColorManager.white,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),

                // Genres
                CustomTextTitle(text: "Genres"),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children:
                  movie.genres
                      ?.map((g) => CustomGenres(text: g, onTap: () {}))
                      .toList() ??
                      [],
                ),

                // Cast
                if (movie.cast != null && movie.cast!.isNotEmpty) ...[
                  CustomTextTitle(text: "Cast"),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: movie.cast!.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 2.8,
                      ),
                      itemBuilder: (context, index) {
                        final actor = movie.cast![index];
                        return CastContainer(
                          imagePath: actor.urlSmallImage ?? '',
                          castName: actor.name ?? 'N/A',
                          castCharacter: actor.characterName ?? 'No Info',
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  String _cleanDescription(String? intro, String? full) {
    final desc = (intro?.isNotEmpty == true ? intro : full)?.trim();
    if (desc == null || desc.isEmpty) return 'No summary available';

    return desc.replaceAll('"', '');
  }
}
