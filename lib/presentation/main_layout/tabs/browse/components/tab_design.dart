import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';

class TabDesign extends StatelessWidget {
  const TabDesign({super.key,required this.isSelected,required this.tab});
  final bool isSelected;
  final Tab tab;
  @override
  Widget build(BuildContext context) {
    return Container(
     padding: REdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected?ColorManager.yellow:ColorManager.transparent,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: ColorManager.yellow,
          width: 3.w,
        )
      ),
      child: tab,
    );
  }
}
