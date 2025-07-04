import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';

class CustomMovieIcons extends StatelessWidget {
  const CustomMovieIcons({
    super.key,
    required this.iconPath,
    required this.about,
  });

  final String iconPath;
  final double about;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.only(left: 10, top: 16, bottom: 16),
      decoration: BoxDecoration(
        color: ColorManager.grey,
        borderRadius: BorderRadius.circular(16.r),
      ),
      width: 130.w,
      height: 47.h,
      padding: REdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          SvgPicture.asset(iconPath),
          SizedBox(width: 4.w),
          Text(
            "$about",
            style: GoogleFonts.roboto(
              fontWeight: FontWeight.bold,
              fontSize: 24.sp,
              color: ColorManager.white,
            ),
          ),
        ],
      ),
    );
  }
}
