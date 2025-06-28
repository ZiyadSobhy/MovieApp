import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/extension/text_ex.dart';

import '../../../../core/resources/assets_manger/assets_manger.dart';
import '../../../../core/resources/color_manger/color_manger.dart';
import '../../../../core/routes/route_manger.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_button.dart';
import '../../../../core/widgets/custom_text_formed_field.dart';
import '../../../../core/widgets/sign_with_google_button.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  bool _obscureText = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Image.asset(
                      AssetsManger.movieLogo,
                      height: 100.h,
                      width: 100.w,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  CustomTextFormedField(
                    hintText: 'Email',
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!value.isValidEmail) {
                        return 'Please enter a valid email address';
                      }
                      // Add more validation if needed
                      return null;
                    },
                    controller: _emailController,
                    prefixIcon: Icons.email_rounded,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextFormedField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      // Add more validation if needed
                      return null;
                    },
                    hintText: 'Password',
                    obscureText: _obscureText,
                    controller: _passwordController,
                    prefixIcon: Icons.lock_rounded,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureText
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      Spacer(),
                      CustomTextButton(
                        text: 'Forget Password ?',
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            RouteManger.forgetPassword,
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  CustomElevatedButton(widgetOfButton: Text('Login',style: GoogleFonts.roboto(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                    color: ColorManager.black,
                  ),), onPressed: () {}, backgroundColor:ColorManager.yellow , width: 398, height: 56,),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don\'t have an account ?',
                        style: TextStyle(
                          color: ColorManager.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      CustomTextButton(
                        text: 'Create Account',
                        onPressed: () {
                          Navigator.pushNamed(context, RouteManger.signUp);
                          // Navigate to Sign Up screen
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: ColorManager.yellow,
                          thickness: 1.0,
                          indent: 8.0.w,
                          endIndent: 8.0.w,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            color: ColorManager.yellow,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: ColorManager.yellow,
                          thickness: 1.0,
                          indent: 8.0.w,
                          endIndent: 8.0.w,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  SignWithGoogleButton(onPressed: () {}),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
