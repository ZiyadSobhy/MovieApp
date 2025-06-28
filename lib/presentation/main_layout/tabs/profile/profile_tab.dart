import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 389.h,
          width: 430.w,
          color: ColorManager.white10,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(flex: 2,),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          height: 118.h,
                          width: 118.w,
                          child: Image.asset(AssetsManger.profileImage),
                        ),
                        Text(
                          "John Safwat",
                          style: GoogleFonts.roboto(
                            fontWeight: FontWeight.w700,
                            fontSize: 20.sp,
                            color: ColorManager.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "12",
                          style: GoogleFonts.roboto(
                            fontSize: 36.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorManager.white,
                          ),
                        ),
                        Text(
                          "Wish List",
                          style: GoogleFonts.roboto(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorManager.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "10",
                          style: GoogleFonts.roboto(
                            fontSize: 36.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorManager.white,
                          ),
                        ),
                        Text(
                          "History",
                          style: GoogleFonts.roboto(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorManager.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Spacer(flex: 2,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomElevatedButton(
                    widgetOfButton: Text(
                      "Edit Profile",
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.w400,
                        fontSize: 20.sp,
                        color: ColorManager.black,
                      ),
                    ),
                    onPressed: () {},
                    backgroundColor: ColorManager.yellow,
                    width: 253.w,
                    height: 56.h,
                  ),
                  // SizedBox(width: 5.w,),
                  CustomElevatedButton(
                    widgetOfButton: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Exit",
                          style: GoogleFonts.roboto(
                            fontWeight: FontWeight.w400,
                            fontSize: 20.sp,
                            color: ColorManager.white,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Icon(Icons.exit_to_app, color: ColorManager.white),
                      ],
                    ),
                    onPressed: () {},
                    backgroundColor: ColorManager.red,
                    width: 135.w,
                    height: 56.h,
                  ),
                ],
              ),
              Spacer(),
              DefaultTabController(
                length: 2,
                child: TabBar(
                  indicatorColor: ColorManager.yellow,
                  indicatorWeight: 3,
                  labelColor: ColorManager.white,
                  unselectedLabelColor: ColorManager.white,
                  labelStyle: GoogleFonts.roboto(
                    fontWeight: FontWeight.w400,
                    fontSize: 20,
                  ),
                  unselectedLabelStyle: GoogleFonts.roboto(
                    fontWeight: FontWeight.w400,
                    fontSize: 20,
                  ),
                  onTap: (int currentIndex){
                    if(currentIndex==0)
                      {
                        print("hello , i am 0");
                      }
                    else{
                      print("hello , i am 1");
                    }
                  },
                  isScrollable: true,
                  labelPadding: REdgeInsets.symmetric(horizontal: 60),
                  tabs: [
                    Tab(
                      icon: Icon(Icons.list, color: ColorManager.yellow,size: 30,),
                      text: "Watch List",
                    ),
                    Tab(
                      icon: Icon(Icons.folder, color: ColorManager.yellow,size: 30,),
                      text: "History",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
