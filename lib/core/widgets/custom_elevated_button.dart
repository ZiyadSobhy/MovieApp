import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = ColorManager.yellow,
    this.foregroundColor = ColorManager.black,
    this.icon,
  });

  final String text;
  final void Function() onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final Icon? icon;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 12.0.h, horizontal: 8.0.w),
      ),
      onPressed: onPressed,
      child: FittedBox(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  color: foregroundColor,
                  fontSize: 16.0.sp,
                  fontWeight: FontWeight.w500,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            if (icon != null)
              Padding(
                padding: EdgeInsets.only(left: 6.0.w),
                child: icon!,
              ),
          ],
        ),
      ),
    );
  }
}
