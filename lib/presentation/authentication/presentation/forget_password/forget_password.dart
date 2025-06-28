import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/extension/text_ex.dart';

import '../../../../core/resources/assets_manger/assets_manger.dart';
import '../../../../core/resources/color_manger/color_manger.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_formed_field.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  late TextEditingController _emailController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      appBar: AppBar(
        backgroundColor: ColorManager.black,
        foregroundColor: ColorManager.yellow,
        centerTitle: true,
        title: Text(
          'Forget Password',
          style: TextStyle(
            color: ColorManager.yellow,
            fontSize: 20.0.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorManager.yellow),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(AssetsManger.forgetPassword),
                SizedBox(height: 20.h),
                CustomTextFormedField(
                  hintText: 'Email',
                  obscureText: false,
                  prefixIcon: Icons.email_rounded,
                  controller: _emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.isValidEmail) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                CustomElevatedButton(
                  widgetOfButton: Text(
                    'Verify Email',
                    style: GoogleFonts.roboto(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w400,
                      color: ColorManager.black,
                    ),
                  ),
                  onPressed: () {},
                  backgroundColor: ColorManager.yellow,
                  width: 398,
                  height: 56,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
