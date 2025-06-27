import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.text,
    required this.onPressed, this.icon,
  });

  final String text;
  final IconData? icon;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Row(
        children: [
          Text(
            text,
            style: TextStyle(
              color: ColorManager.yellow,
              fontSize: 16.0.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 3.w,),
          Icon(icon, color: ColorManager.yellow, size: 14.sp,),
        ],
      ),
    );
  }
}
