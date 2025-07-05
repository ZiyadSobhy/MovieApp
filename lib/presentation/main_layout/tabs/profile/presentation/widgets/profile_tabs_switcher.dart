import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ProfileTabsSwitcher extends StatelessWidget {
  const ProfileTabsSwitcher({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final int selectedIndex;
  final Function(int) onTabSelected;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildTab(
          icon: Icons.list,
          label: loc.watchlist,
          isSelected: selectedIndex == 0,
          onTap: () => onTabSelected(0),
        ),
        _buildTab(
          icon: Icons.folder,
          label: loc.history,
          isSelected: selectedIndex == 1,
          onTap: () => onTabSelected(1),
        ),
      ],
    );
  }

  Widget _buildTab({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            size: 30.w,
            color: isSelected ? ColorManager.yellow : ColorManager.yellow,
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? ColorManager.white : ColorManager.white,
              fontSize: 20.sp,
            ),
          ),
          if (isSelected)
            Container(
              margin: EdgeInsets.only(top: 4.h),
              height: 3.h,
              width: 100.w,
              color: ColorManager.yellow,
            ),
        ],
      ),
    );
  }
}
