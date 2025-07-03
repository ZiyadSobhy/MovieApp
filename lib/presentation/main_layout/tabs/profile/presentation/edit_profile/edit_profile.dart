import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/core/widgets/custom_text_button.dart';
import 'package:movie_app/core/widgets/custom_text_formed_field.dart';

import '../../../../../../core/routes/route_manger.dart';


class EditProfile extends StatefulWidget {
  EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  List<String> avatar = [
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
          padding: REdgeInsets.all(16.0),
          child: Column(
            children: [
              Center(
                child: InkWell(
                  onTap: () => _showImagePickerDialog(context),
                  child: Image.asset(
                    avatar[selectedAvatarIndex],
                    width: 150.w,
                    height: 150.h,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              CustomTextFormedField(
                hintText: 'John Safwat',
                obscureText: false,
                prefixIcon: Icons.person,
              ),
              SizedBox(height: 20.h),
              CustomTextFormedField(
                hintText: '01200000000',
                obscureText: false,
                prefixIcon: Icons.phone,
              ),
              CustomTextButton(
                color: ColorManager.white,
                text: 'Reset Password',
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    RouteManger.resetPassword,
                  );
                },
              ),
              Spacer(),
              CustomElevatedButton(
                text: 'Delete Account',
                onPressed: () {},
                backgroundColor: ColorManager.red,
                foregroundColor: ColorManager.white,
              ),
              SizedBox(height: 20.h),
              CustomElevatedButton(text: 'Update', onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showImagePickerDialog(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              color: ColorManager.black,
              padding: EdgeInsets.all(16.w),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16.0.w,
                  mainAxisSpacing: 16.0.h,
                ),
                itemCount: avatar.length,
                itemBuilder: (context, index) {
                  final isSelected = selectedAvatarIndex == index;
                  return InkWell(
                    onTap: () {
                      // ✅ Update both states
                      setState(() {
                        selectedAvatarIndex = index;
                      });
                      setModalState(() {}); // ✅ this updates the bottom sheet UI
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected ? ColorManager.yellow : Colors.transparent,
                        border: Border.all(
                          color: ColorManager.yellow,
                          width: 2.0.w,
                        ),
                        borderRadius: BorderRadius.circular(16.0.r),
                      ),
                      child: Image.asset(
                        avatar[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

}
