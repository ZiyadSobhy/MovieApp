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
  final num about;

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
      padding: REdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            iconPath,
            width: 20.w,
            height: 20.h,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                about is double ? about.toStringAsFixed(1) : "$about",
                style: GoogleFonts.roboto(
                  fontWeight: FontWeight.bold,
                  fontSize: 20.sp,
                  color: ColorManager.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
