import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScreenShotContainer extends StatelessWidget {
  const ScreenShotContainer({super.key, required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: REdgeInsets.all(16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r)),
      child: Image.network(imagePath),
    );
  }
}
