import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/core/widgets/custom_text_button.dart';
import 'package:movie_app/core/widgets/custom_text_formed_field.dart';

import '../../../../../core/routes/route_manger.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      appBar: AppBar(
        title: Text('Pick Avatar'),
        backgroundColor: ColorManager.black,
        foregroundColor: ColorManager.yellow,
        titleTextStyle: GoogleFonts.roboto(
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          color: ColorManager.yellow,


        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorManager.yellow),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding:  REdgeInsets.all(16.0),
          child: Column(
            children: [
              Center(child: InkWell(
                
                onTap: _showImagePickerDialog,
                  child: Image.asset(AssetsManger.avatar, width: 150.w, height: 150.h))),
              SizedBox(height: 20.h),
              CustomTextFormedField(hintText: 'John Safwat', obscureText: false,
              prefixIcon: Icons.person,
              ),
              SizedBox(height: 20.h),
              CustomTextFormedField(hintText: '01200000000', obscureText: false,
                prefixIcon: Icons.phone
              ),
              CustomTextButton(color: ColorManager.white ,text: 'Reset Password', onPressed: (){
                Navigator.pushReplacementNamed(context, RouteManger.forgetPassword);
              }),
              Spacer(),
              CustomElevatedButton(text: 'Delete Account', onPressed: (){},
              backgroundColor: ColorManager.red,
              foregroundColor: ColorManager.white,
              ),
              SizedBox(height: 20.h),
              CustomElevatedButton(text: 'Update', onPressed: (){},

              ),

              


            ],
          ),
        ),
      ),
    );
  }

  void _showImagePickerDialog() {

  }
}
