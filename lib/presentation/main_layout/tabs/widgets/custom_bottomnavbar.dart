import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';

import '../../../../core/resources/color_manger/color_manger.dart';

class CustomBottomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: REdgeInsets.all(16),
        padding: REdgeInsets.symmetric(horizontal: 33, vertical: 19),
        decoration: BoxDecoration(
          color: ColorManager.grey,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () => onTap(0),
              icon:
                  currentIndex == 0
                      ? SvgPicture.asset(SvgsManger.selectedHomeTab)
                      : SvgPicture.asset(SvgsManger.unselectedHomeTab),
            ),
            const Spacer(),
            IconButton(
              onPressed: () => onTap(1),
              icon:
                  currentIndex == 1
                      ? SvgPicture.asset(SvgsManger.selectedSearchTab)
                      : SvgPicture.asset(SvgsManger.unselectedSearchTab),
            ),
            const Spacer(),
            IconButton(
              onPressed: () => onTap(2),
              icon:
                  currentIndex == 2
                      ? SvgPicture.asset(SvgsManger.selectedBrowseTab)
                      : SvgPicture.asset(SvgsManger.unselectedBrowseTab),
            ),
            const Spacer(),
            IconButton(
              onPressed: () => onTap(3),
              icon:
                  currentIndex == 3
                      ? SvgPicture.asset(SvgsManger.selectedProfileTab)
                      : SvgPicture.asset(SvgsManger.unselectedProfileTab),
            ),
          ],
        ),
      ),
    );
  }
}
