import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../core/resources/color_manger/color_manger.dart';


class BuildStatColumn extends StatelessWidget {
  const BuildStatColumn({super.key, required this.label, required this.value});

  final String label;

  final int value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$value',
          style: GoogleFonts.roboto(
            fontSize: 36.sp,
            fontWeight: FontWeight.w700,
            color: ColorManager.white,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: GoogleFonts.roboto(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: ColorManager.white,
          ),
          textAlign: TextAlign.center,


        ),
      ],
    );
  }
}
