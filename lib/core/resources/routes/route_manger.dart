import 'package:flutter/material.dart';

import '../../../presentation/onboarding/first_onboarding_screen.dart';
import '../../../presentation/onboarding/pages_onboarding.dart';

class RouteManger {
  static const String pagesOnboarding = '/pagesOnboarding';
  static const String firstOnboarding = '/firstOnboarding';

  static Route<dynamic> router(RouteSettings settings) {
    switch (settings.name) {
      case pagesOnboarding:
        return MaterialPageRoute(builder: (_) => PagesOnboarding());
      case (firstOnboarding):
        return MaterialPageRoute(builder: (_) => FirstOnboardingScreen());

      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text(
                    '404 - Route Not Found',
                    style: TextStyle(fontSize: 20, color: Colors.red),
                  ),
                ),
              ),
        );
    }
  }
}
