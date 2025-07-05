import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
    super.initState();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: ColorManager.black,
      appBar: AppBar(
        backgroundColor: ColorManager.black,
        foregroundColor: ColorManager.yellow,
        centerTitle: true,
        title: Text(
          locale.forget_password,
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
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(AssetsManger.forgetPassword),
                  SizedBox(height: 20.h),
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
                  CustomElevatedButton(
                    text: locale.verify_email,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Trigger verify logic
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
