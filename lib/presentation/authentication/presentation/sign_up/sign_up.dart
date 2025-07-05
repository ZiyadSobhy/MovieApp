import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/extension/text_ex.dart';
import 'package:movie_app/presentation/authentication/data/models/RegisterRequest.dart';
import 'package:movie_app/presentation/authentication/domain/viewmodel/view_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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
  final List<String> avatar = [
    AssetsManger.avatar1,
    AssetsManger.avatar2,
    AssetsManger.avatar3,
    AssetsManger.avatar4,
    AssetsManger.avatar5,
    AssetsManger.avatar6,
    AssetsManger.avatar7,
    AssetsManger.avatar8,
    AssetsManger.avatar9,
    AssetsManger.avatar10,
  ];

  int selectedAvatarIndex = 0;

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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          locale.register,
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
          if (state is RegisterSuccess) {
            Fluttertoast.showToast(
              msg: locale.account_created_successfully,
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );
            Navigator.pushNamed(context, RouteManger.signIn);
          } else if (state is RegisterFailure) {
            Fluttertoast.showToast(
              msg: state.error,
              backgroundColor: Colors.red,
              textColor: Colors.white,
            );
          }
        },
        builder: (context, state) {
          bool isLoading = state is AuthLoading;

          return Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: REdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 90.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: avatar.length,
                            separatorBuilder: (_, __) => SizedBox(width: 10.w),
                            itemBuilder: (context, index) {
                              final isSelected = selectedAvatarIndex == index;
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedAvatarIndex = index;
                                  });
                                },
                                child: Container(
                                  width: 70.w,
                                  height: 70.h,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: isSelected ? ColorManager.yellow : Colors.transparent,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    child: Image.asset(
                                      avatar[index],
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 20.h),

                        // Name
                        CustomTextFormedField(
                          hintText: locale.name,
                          obscureText: false,
                          prefixIcon: Icons.person_rounded,
                          controller: _nameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return locale.please_enter_your_name;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20.h),

                        // Email
                        CustomTextFormedField(
                          hintText: locale.email,
                          obscureText: false,
                          prefixIcon: Icons.email_rounded,
                          controller: _emailController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return locale.please_enter_your_email;
                            }
                            if (!value.isValidEmail) {
                              return locale.please_enter_valid_email;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20.h),

                        // Password
                        CustomTextFormedField(
                          hintText: locale.password,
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
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return locale.please_enter_password;
                            }
                            if (value.length < 6) {
                              return locale.password_min_length;
                            }
                            if (!value.isValidPassword) {
                              return locale.password_complexity;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20.h),

                        // Confirm Password
                        CustomTextFormedField(
                          hintText: locale.confirm_password,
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
                              return locale.please_confirm_password;
                            }
                            if (value != _passwordController.text) {
                              return locale.passwords_do_not_match;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20.h),

                        // Phone Number
                        CustomTextFormedField(
                          hintText: locale.phone_number,
                          obscureText: false,
                          prefixIcon: Icons.phone_rounded,
                          controller: _phoneController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return locale.please_enter_phone_number;
                            }
                            if (!value.isValidEgyptianPhone) {
                              return locale.invalid_egyptian_phone_number;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20.h),

                        // Create Account Button
                        CustomElevatedButton(
                          onPressed: () => _register(context),
                          text: locale.create_account,
                        ),
                        SizedBox(height: 20.h),

                        // Already have an account
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              locale.already_have_account,
                              style: TextStyle(
                                color: ColorManager.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            CustomTextButton(
                              text: locale.login,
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
              ),

              if (isLoading)
                Container(
                  color: Colors.black.withOpacity(0.5),
                  child: Center(
                    child: CircularProgressIndicator(color: ColorManager.yellow),
                  ),
                ),
            ],
          );
        },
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
        avaterId: selectedAvatarIndex + 1,
      ),
    );
  }
}
