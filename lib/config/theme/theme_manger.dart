import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';

class ThemeManager {
  static final ThemeData light = ThemeData(
    scaffoldBackgroundColor: ColorManager.black,
    tabBarTheme: TabBarTheme(
      tabAlignment: TabAlignment.start,
      indicatorColor: ColorManager.transparent,
      dividerColor: ColorManager.transparent,
      labelColor: ColorManager.black,
      labelStyle: GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        fontSize: 20,
      ),
      unselectedLabelColor: ColorManager.yellow,
      unselectedLabelStyle: GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        fontSize: 20,
      ),
    ),
  );
  static final ThemeData dark = ThemeData();
}
