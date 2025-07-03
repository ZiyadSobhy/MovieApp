import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';

class CastContainer extends StatelessWidget {
  const CastContainer({
    super.key,
    required this.imagePath,
    required this.castName,
    required this.castCharacter,
  });

  final String imagePath;
  final String castName;
  final String castCharacter;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: ColorManager.grey,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            margin: REdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Image.asset(imagePath, fit: BoxFit.fill),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Name : $castName",
                style: GoogleFonts.roboto(
                  fontWeight: FontWeight.normal,
                  fontSize: 20.sp,
                  color: ColorManager.white,
                ),
              ),
              Text(
                "Character : $castCharacter",
                style: GoogleFonts.roboto(
                  fontWeight: FontWeight.normal,
                  fontSize: 20.sp,
                  color: ColorManager.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
