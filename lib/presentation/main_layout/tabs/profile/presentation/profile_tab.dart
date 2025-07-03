import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/tabs/history.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/tabs/watch_list.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/widgets/build_stat_column.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/widgets/profile_tabs_switcher.dart';


class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.black,
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(
                height: 140.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Image.asset(
                          AssetsManger.avatar1,
                          width: 100.w,
                          height: 100.h,
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'John Doe',
                          style: GoogleFonts.roboto(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color: ColorManager.white,
                          ),
                        ),
                      ],
                    ),

                    Expanded(
                      child: BuildStatColumn(
                        value: 10,
                        label: 'Movies Watched',
                      ),
                    ),
                    Expanded(
                      child: BuildStatColumn(value: 12, label: 'History'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomElevatedButton(
                      text: 'Edit Profile',
                      onPressed: () {

                        Navigator.pushNamed(context, RouteManger.editProfile);
                      },
                    ),
                  ),

                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: REdgeInsets.all(8.0),
                      child: CustomElevatedButton(
                        text: 'Exit',
                        onPressed: () {},
                        backgroundColor: ColorManager.red,
                        foregroundColor: ColorManager.white,
                        icon: Icon(
                          Icons.exit_to_app,
                          color: ColorManager.white,
                          size: 24.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              ProfileTabsSwitcher(selectedIndex: selectedIndex, onTabSelected:(index) {
                setState(() {
                  selectedIndex = index;
                });

              } ),
              SizedBox(height: 20.h),
              Expanded(child: selectedIndex==0?   WatchList() :History())
            ],
          ),
        ),
      ),
    );
  }
}
