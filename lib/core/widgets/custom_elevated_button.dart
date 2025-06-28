import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.onPressed, required this.backgroundColor, required this.width, required this.height, required this.widgetOfButton,
  });

  final Widget widgetOfButton;
  final void Function() onPressed;
  final Color backgroundColor;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(width, height),
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 12.0.h, horizontal: 24.0.w),
      ),
      onPressed: onPressed,
      child: widgetOfButton,
    );
  }
}
