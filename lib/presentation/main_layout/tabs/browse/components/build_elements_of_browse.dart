import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';

import '../../../../../core/resources/assets_manger/assets_manger.dart';

class BuildElementOfBrowse extends StatelessWidget {
  const BuildElementOfBrowse({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 279.h,
          width: 190.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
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
    );
  }
}
