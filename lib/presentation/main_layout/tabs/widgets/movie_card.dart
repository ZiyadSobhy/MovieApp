import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';

import '../../../../core/resources/assets_manger/assets_manger.dart';

class MovieCard extends StatelessWidget {
  MovieCard(
      {super.key, required this.index, this.isCarousel = false, this.rate, this.imagePath});

  static List<String> moviePaths = [
    AssetsManger.carsFightMovieCard,
    AssetsManger.war1917MovieCard,
    AssetsManger.captainAmericaMovieCard,
    AssetsManger.doctorWhoMovieCard,
    AssetsManger.blackWidowMovieCard,
    AssetsManger.theDarkNightMovieCard,
  ];
  final int index;
  final int? rate;
  final String? imagePath;
  bool isCarousel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, RouteManger.movieDetails);
      },
      child: Stack(
        children: [
          Container(
            margin: REdgeInsets.symmetric(horizontal: 8),
            height: isCarousel == false ? 279.h : 351.h,
            width: isCarousel == false ? 190.w : 234.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                  image: AssetImage(moviePaths[index]), fit: BoxFit.cover),
            ),
          ),
          Positioned(
            left: 10,
            top: 10,
            child: Container(
              width: 58,
              height: 28,
              decoration: BoxDecoration(
                color: ColorManager.black54,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "7.7",
                    style: GoogleFonts.roboto(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: ColorManager.white
                    ),
                  ),
                  SizedBox(
                    height: 15,
                    width: 15,
                    child: Image.asset(AssetsManger.star),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
