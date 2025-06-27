import 'package:flutter/material.dart';

import 'core/resources/routes/route_manger.dart';

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: RouteManger.router,
      initialRoute: RouteManger.firstOnboarding,
    );
  }
}
