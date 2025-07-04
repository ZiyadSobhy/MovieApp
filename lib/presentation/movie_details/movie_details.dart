import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/build_elements_of_browse.dart';
import 'package:movie_app/presentation/movie_details/widgets/cast_container.dart';
import 'package:movie_app/presentation/movie_details/widgets/custom_genres.dart';
import 'package:movie_app/presentation/movie_details/widgets/custom_movie_icons.dart';
import 'package:movie_app/presentation/movie_details/widgets/custom_text_title.dart';
import 'package:movie_app/presentation/movie_details/widgets/screen_shot_container.dart';

import '../../core/resources/assets_manger/assets_manger.dart';
import '../main_layout/tabs/browse/components/browse_widget.dart';

class MovieDetails extends StatelessWidget {
  const MovieDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: 645.h,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image(
                    image: AssetImage(AssetsManger.doctorStrangeMovieCard),
                    fit: BoxFit.cover,
                  ),
                  Image(
                    image: AssetImage(AssetsManger.gradiant2),
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 30.h,
                    left: 16.w,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: SvgPicture.asset(SvgsManger.arrowBack),
                    ),
                  ),
                  Positioned(
                    top: 30.h,
                    right: 22.w,
                    child: IconButton(
                      onPressed: () {},
                      icon: SvgPicture.asset(SvgsManger.saveIcon),
                    ),
                  ),
                  Center(
                    child: IconButton(
                      onPressed: () {},
                      icon: SvgPicture.asset(SvgsManger.playButton),
                    ),
                  ),
                  Positioned(
                    left: 28.w,
                    right: 28.w,
                    bottom: 66.h,
                    child: Text(
                      "Doctor Strange in the Multiverse  of Madness",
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
                      "2022",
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
            CustomElevatedButton(
              text: "Watch",
              onPressed: () {},
              backgroundColor: ColorManager.red,
              foregroundColor: ColorManager.white,
            ),
            Row(
              children: [
                CustomMovieIcons(iconPath: SvgsManger.heartIcon, about: 15),
                CustomMovieIcons(iconPath: SvgsManger.clockIcon, about: 90),
                CustomMovieIcons(iconPath: SvgsManger.starIcon, about: 7.5),
              ],
            ),
            CustomTextTitle(text: "Screen Shots"),
            ScreenShotContainer(imagePath: AssetsManger.movieScreenShot1),
            ScreenShotContainer(imagePath: AssetsManger.movieScreenShot2),
            ScreenShotContainer(imagePath: AssetsManger.movieScreenShot3),
            CustomTextTitle(text: "Similar"),
            BuildElementOfBrowse(image: AssetsManger.captainAmericaMovieCard, rate: '10'),
            SizedBox(height: 8.h),
            BuildElementOfBrowse(image: AssetsManger.captainAmericaMovieCard, rate: '10'),
            SizedBox(height: 16.h),
            CustomTextTitle(text: "Summary"),
            Padding(
              padding: REdgeInsets.only(left: 16, bottom: 12),
              child: Text(
                "Following the events of Spider-Man No Way Home, Doctor Strange unwittingly casts a forbidden spell that accidentally opens up the multiverse. With help from Wong and Scarlet Witch, Strange confronts various versions of himself as well as teaming up with the young America Chavez while traveling through various realities and working to restore reality as he knows it. Along the way, Strange and his allies realize they must take on a powerful new adversary who seeks to take over the multiverse.—Blazer346 ",
                style: GoogleFonts.roboto(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                  color: ColorManager.white,
                ),
              ),
            ),
            CustomTextTitle(text: "Cast"),
            CastContainer(
              imagePath: AssetsManger.cast1,
              castName: "Hayley Atwell",
              castCharacter: "Captain Carter",
            ),
            CastContainer(
              imagePath: AssetsManger.cast2,
              castName: "Elizabeth Olsen",
              castCharacter: "Wanda Maximoff / \nThe Scarlet Witch",
            ),
            CastContainer(
              imagePath: AssetsManger.cast3,
              castName: "Rachel McAdams",
              castCharacter: "Dr. Christine Palmer",
            ),
            CastContainer(
              imagePath: AssetsManger.cast4,
              castName: " Charlize Theron",
              castCharacter: "Clea",
            ),
            CustomTextTitle(text: "Genres"),
            Column(
              children: [
                Row(
                  children: [
                    CustomGenres(text: "Action", onTap: () {}),
                    CustomGenres(text: "Sci-Fi", onTap: () {}),
                    CustomGenres(text: "Adventure", onTap: () {}),
                  ],
                ),
                Row(
                  children: [
                    CustomGenres(text: "Fantasy", onTap: () {}),
                    CustomGenres(text: "Horror", onTap: () {}),
                  ],
                ),
              ],
            ),
            SizedBox(height: 60.h),
          ],
        ),
      ),
    );
  }
}
