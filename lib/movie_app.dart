import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/config/theme/theme_manger.dart';

import 'core/routes/route_manger.dart';

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: const Size(430, 932),
      builder:
          (context, child) => MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateRoute: RouteManger.router,
            initialRoute: RouteManger.pagesOnboarding,
            themeMode: ThemeMode.light,
            theme: ThemeManager.light,
          ),
    );
  }
}
