import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:movie_app/core/extension/text_ex.dart';
import 'package:movie_app/presentation/authentication/data/models/LoginRequest.dart';
import 'package:movie_app/presentation/authentication/domain/viewmodel/view_model.dart';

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
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      body: SafeArea(
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthLoading) {
              Fluttertoast.showToast(
                msg: "Loading...",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.black87,
                textColor: Colors.white,
              );
            } else if (state is LoginSuccess) {
              Fluttertoast.showToast(
                msg: "Login Successful!",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );
              Future.delayed(const Duration(seconds: 2), () {
                Navigator.pushReplacementNamed(context, RouteManger.mainLayout);
              });
            } else if (state is LoginFailure) {
              Fluttertoast.showToast(
                msg: state.error.replaceFirst('Exception: ', ''),
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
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
                        if (!value.isValidPassword) {
                          return 'Password must be at least 8 characters long, contain uppercase, lowercase, digit and special char';
                        }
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
                    CustomElevatedButton(text: 'Login', onPressed: _login),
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
      ),
    );
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    BlocProvider.of<AuthCubit>(context).login(
      LoginRequest(
        password: _passwordController.text.trim(),
        email: _emailController.text.trim(),
      ),
    );
  }
}
