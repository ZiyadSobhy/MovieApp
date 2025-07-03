import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/resources/color_manger/color_manger.dart';

class CustomTextTitle extends StatelessWidget {
  const CustomTextTitle({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.only(left: 16, bottom: 12, top: 12),
      child: Text(
        text,
        style: GoogleFonts.roboto(
          fontSize: 24.sp,
          fontWeight: FontWeight.bold,
          color: ColorManager.white,
        ),
      ),
    );
  }
}
