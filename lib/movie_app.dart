import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/config/theme/theme_manger.dart';
import 'package:movie_app/provider/config_provider.dart';
import 'package:provider/provider.dart';
import 'core/routes/route_manger.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MovieApp extends StatefulWidget {
  final String initialRoute;

  const MovieApp({super.key, required this.initialRoute});

  @override
  State<MovieApp> createState() => _MovieAppState();
}

class _MovieAppState extends State<MovieApp> {
  @override
  void initState() {
    super.initState();
    initialization();
  }

  void initialization() async {
    await Future.delayed(const Duration(seconds: 2));
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<ConfigProvider>(context);

    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.light,
        theme: ThemeManager.light,
        locale: Locale(configProvider.currentLanguage),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [
          Locale('en'), // English
          Locale('ar'), // Arabic
        ],
        initialRoute: widget.initialRoute,
        onGenerateRoute: RouteManger.router,
      ),
    );
  }
}
