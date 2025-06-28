import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.text,
    required this.onPressed, this.icon,
    this.color = ColorManager.yellow,
  });

  final String text;
  final IconData? icon;
  final void Function() onPressed;
  final Color color ;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Row(
        children: [
          Text(
            text,
            style: TextStyle(
              color: color,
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
