import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.yellow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 12.0.h, horizontal: 24.0.w),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: ColorManager.black,
          fontSize: 20.0.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
