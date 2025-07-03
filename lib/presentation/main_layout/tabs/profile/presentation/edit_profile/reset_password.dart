import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/extension/text_ex.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/core/widgets/custom_text_formed_field.dart';
import 'package:movie_app/presentation/authentication/data/data_sources/local/auth_shard_prefs_data_source.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

import '../../../../../authentication/domain/viewmodel/view_model.dart';


class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  late AuthShardPrefsDataSource authShardPrefsDataSource;
  String? token;
  late TextEditingController _oldPasswordController;
  late TextEditingController _newPasswordController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _obscureTextOld = true;
  bool _obscureTextNew = true;

  @override
  void initState() {
    super.initState();
    _oldPasswordController = TextEditingController();
    _newPasswordController = TextEditingController();
    authShardPrefsDataSource = AuthShardPrefsDataSource();
    _initializeToken();
  }

  Future<void> _initializeToken() async {
    token = await authShardPrefsDataSource.getToken();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Reset Password',
          style: GoogleFonts.roboto(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        backgroundColor: ColorManager.black,
        foregroundColor: ColorManager.yellow,
        leading: const Icon(Icons.arrow_back, color: ColorManager.yellow),
      ),
      body: SafeArea(
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) async {
            if (!mounted) return;
            Navigator.pop(context); // Close loading

            await Future.delayed(const Duration(milliseconds: 100));
            if (!mounted) return;

            if (state is ResetPasswordSuccess) {
              QuickAlert.show(
                context: context,
                type: QuickAlertType.success,
                title: 'Success',
                text: state.response.message ?? 'Password has been reset successfully!',
                onConfirmBtnTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, RouteManger.signIn);// Close alert
                },
              );
            } else if (state is ResetPasswordFailure) {
              QuickAlert.show(
                context: context,
                type: QuickAlertType.error,
                title: 'Failed',
                text: state.error.replaceFirst('Exception: ', ''),
              );
            }
          },
          child: Padding(
            padding: REdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomTextFormedField(
                    controller: _oldPasswordController,
                    hintText: 'Enter old password',
                    obscureText: _obscureTextOld,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureTextOld
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureTextOld = !_obscureTextOld;
                        });
                      },
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your old password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      if (!value.isValidPassword) {
                        return 'Password must contain upper, lower, number, and special char';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20.h),
                  CustomTextFormedField(
                    controller: _newPasswordController,
                    hintText: 'Enter new password',
                    obscureText: _obscureTextNew,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureTextNew
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureTextNew = !_obscureTextNew;
                        });
                      },
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your new password';
                      }
                      if (value == _oldPasswordController.text.trim()) {
                        return 'New password must be different';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      if (!value.isValidPassword) {
                        return 'Password must contain upper, lower, number, and special char';
                      }
                      return null;
                    },
                  ),
                  const Spacer(),
                  CustomElevatedButton(
                    text: 'Reset Password',
                    onPressed: _resetPassword,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _resetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    if (token == null) {
      if (!mounted) return;
      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: 'Error',
        text: 'Token not ready. Try again shortly.',
      );
      return;
    }

    BlocProvider.of<AuthCubit>(context).resetPassword(
      _oldPasswordController.text.trim(),
      _newPasswordController.text.trim(),
      token!,
    );

    await Future.delayed(const Duration(milliseconds: 100));
    if (!mounted) return;

    QuickAlert.show(
      context: context,
      type: QuickAlertType.loading,
      title: 'Loading...',
      text: 'Please wait...',
      barrierDismissible: false,
    );
  }
}
