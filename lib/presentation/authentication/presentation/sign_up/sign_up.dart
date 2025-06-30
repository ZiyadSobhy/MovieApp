import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/extension/text_ex.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterRequest.dart';
import 'package:movie_app/presentation/authentication/domain/viewmodel/view_model.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

import '../../../../core/resources/assets_manger/assets_manger.dart';
import '../../../../core/resources/color_manger/color_manger.dart';
import '../../../../core/routes/route_manger.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_button.dart';
import '../../../../core/widgets/custom_text_formed_field.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final avatars = [
    AssetsManger.avatar1,
    AssetsManger.avatar2,
    AssetsManger.avatar3,
  ];
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  late TextEditingController _phoneController;
  bool _obscureText = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Register',
          style: GoogleFonts.roboto(
            fontSize: 20.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
        foregroundColor: ColorManager.yellow,
        backgroundColor: ColorManager.black,
      ),
      backgroundColor: ColorManager.black,
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            QuickAlert.show(
              context: context,
              type: QuickAlertType.loading,
              title: 'Loading...',
              text: 'Please wait',
              barrierDismissible: false,
            );
          } else if (state is RegisterSuccess) {
            Navigator.pop(context);
            QuickAlert.show(
              context: context,
              type: QuickAlertType.success,
              title: 'Success',
              text: 'Account created successfully',
              onConfirmBtnTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, RouteManger.signIn);
              },
            );
          } else if (state is RegisterFailure) {
            Navigator.pop(context);
            QuickAlert.show(
              context: context,
              type: QuickAlertType.error,
              title: 'Error',
              text: state.error,
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: avatars.map((avatar) => buildAvatar(avatar)).toList(),
                    ),
                    SizedBox(height: 20.h),
                    CustomTextFormedField(
                      hintText: 'Name',
                      obscureText: false,
                      prefixIcon: Icons.person_rounded,
                      controller: _nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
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
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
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
                          return 'Password must contain at least one uppercase letter, one lowercase letter, one number, and one special character';
                        }
                        return null;
                      },
                      hintText: 'Password',
                      obscureText: _obscureText,
                      controller: _passwordController,
                      prefixIcon: Icons.lock_rounded,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureText ? Icons.visibility_off_rounded : Icons.visibility_rounded,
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
                    CustomTextFormedField(
                      hintText: 'Confirm Password',
                      obscureText: _obscureText,
                      controller: _confirmPasswordController,
                      prefixIcon: Icons.lock_rounded,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureText ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        if (!value.isValidPassword) {
                          return 'Password must be at least 8 characters long, contain at least one uppercase letter, one lowercase letter, one digit, and one special character';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    CustomTextFormedField(
                      hintText: 'Phone Number',
                      obscureText: false,
                      prefixIcon: Icons.phone_rounded,
                      controller: _phoneController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number';
                        }
                        if (!value.isValidEgyptianPhone()) {
                          return 'Please enter a valid Egyptian phone number';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    CustomElevatedButton(
                      onPressed: () => _register(context),
                      text: 'Create Account',
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account ?',
                          style: TextStyle(
                            color: ColorManager.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        CustomTextButton(
                          text: 'Login',
                          onPressed: () {
                            Navigator.pushNamed(context, RouteManger.signIn);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildAvatar(String imagePath, {double size = 60}) {
    return GestureDetector(
      onTap: () {
        // Handle avatar tap
      },
      child: CircleAvatar(
        radius: size / 2,
        backgroundImage: AssetImage(imagePath),
      ),
    );
  }

  void _register(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    BlocProvider.of<AuthCubit>(context).registerUser(
      RegisterRequest(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        confirmPassword: _confirmPasswordController.text.trim(),
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        avaterId: 1,
      ),
    );
  }
}
