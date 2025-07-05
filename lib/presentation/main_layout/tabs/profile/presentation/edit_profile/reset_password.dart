import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/extension/text_ex.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/core/widgets/custom_text_formed_field.dart';
import 'package:movie_app/presentation/authentication/data/data_sources/local/auth_shard_prefs_data_source.dart';
import '../../../../../authentication/domain/viewmodel/view_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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

  void _showToast(String message, {bool isError = false}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: isError ? Colors.red : Colors.green,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: ColorManager.black,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          loc.reset_password,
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

            if (state is AuthLoading) {
              _showToast(loc.loading);
            } else if (state is ResetPasswordSuccess) {
              _showToast(state.response.message ?? loc.password_reset_success);
              await Future.delayed(const Duration(seconds: 2));
              if (!mounted) return;
              Navigator.pop(context);
            } else if (state is ResetPasswordFailure) {
              _showToast(state.error.replaceFirst('Exception: ', ''), isError: true);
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
                    hintText: loc.enter_old_password,
                    obscureText: _obscureTextOld,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureTextOld ? Icons.visibility_off_rounded : Icons.visibility_rounded,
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
                        return loc.please_enter_old_password;
                      }
                      if (value.length < 6) {
                        return loc.password_min_length;
                      }
                      if (!value.isValidPassword) {
                        return loc.password_requirements;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20.h),
                  CustomTextFormedField(
                    controller: _newPasswordController,
                    hintText: loc.enter_new_password,
                    obscureText: _obscureTextNew,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureTextNew ? Icons.visibility_off_rounded : Icons.visibility_rounded,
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
                        return loc.please_enter_new_password;
                      }
                      if (value == _oldPasswordController.text.trim()) {
                        return loc.password_must_be_different;
                      }
                      if (value.length < 6) {
                        return loc.password_min_length;
                      }
                      if (!value.isValidPassword) {
                        return loc.password_requirements;
                      }
                      return null;
                    },
                  ),
                  const Spacer(),
                  CustomElevatedButton(
                    text: loc.reset_password,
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
      _showToast('Token not ready. Try again shortly.', isError: true);
      return;
    }

    BlocProvider.of<AuthCubit>(context).resetPassword(
      _oldPasswordController.text.trim(),
      _newPasswordController.text.trim(),
      token!,
    );
  }
}
