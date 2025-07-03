import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';

class CustomTextFormedField extends StatelessWidget {
  const CustomTextFormedField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    required this.obscureText,
    this.validator,
    this.onChanged
  });

  final String hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(
        color: ColorManager.white,
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
      ),
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: ColorManager.grey,
        hintText: hintText,
        hintStyle: TextStyle(
          color: ColorManager.white,
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon:
            prefixIcon != null
                ? Icon(prefixIcon, color: ColorManager.white)
                : null,
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: ColorManager.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0.r),
          borderSide: BorderSide(color: ColorManager.grey),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: ColorManager.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.4),
          borderSide: BorderSide(color: ColorManager.red),
        ),
      ),
    );
  }
}
