import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../resources/assets_manger/assets_manger.dart';
import '../resources/color_manger/color_manger.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class SignWithGoogleButton extends StatelessWidget {
  const SignWithGoogleButton({super.key, required this.onPressed});

  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.yellow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 24.0.w),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(SvgsManger.googleIcon),
          SizedBox(width: 8.0.w),
          Text(
            AppLocalizations.of(context)!.sign_in_with_google,
            style: TextStyle(
              color: Colors.black,
              fontSize: 16.0.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}