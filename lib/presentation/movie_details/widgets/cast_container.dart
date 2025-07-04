import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';

class CastContainer extends StatelessWidget {
  const CastContainer({
    super.key,
    required this.castName,
    required this.castCharacter,
    required this.imagePath,
  });

  final String castName;
  final String castCharacter;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.grey,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Image.network(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, color: Colors.white),
          ),
        ),
        title: Text(
          'Name :$castName',
          style: GoogleFonts.roboto(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: ColorManager.white,

          ),

        ),
        subtitle: Text(
          'Character : $castCharacter',
          style: GoogleFonts.roboto(
            fontSize: 16.sp,
            color: ColorManager.white,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
