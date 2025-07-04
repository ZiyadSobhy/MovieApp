import 'package:flutter/material.dart';
import 'package:movie_app/presentation/main_layout/main_layout.dart';
import 'package:movie_app/presentation/movie_details/movie_details.dart';
import '../../../presentation/authentication/presentation/forget_password/forget_password.dart';
import '../../../presentation/authentication/presentation/sign_in/sign_in.dart';
import '../../../presentation/authentication/presentation/sign_up/sign_up.dart';
import '../../../presentation/onboarding/first_onboarding_screen.dart';
import '../../../presentation/onboarding/pages_onboarding.dart';

import '../../presentation/main_layout/tabs/profile/data/model/ResposoneFetch.dart' as profile_model;

import '../../presentation/main_layout/tabs/profile/presentation/edit_profile/edit_profile.dart';
import '../../presentation/main_layout/tabs/profile/presentation/edit_profile/reset_password.dart';

class RouteManger {
  static const String pagesOnboarding = '/pagesOnboarding';
  static const String firstOnboarding = '/firstOnboarding';
  static const String signIn = '/signIn';
  static const String signUp = '/signUp';
  static const String forgetPassword = '/forgetPassword';
  static const String mainLayout = '/mainLayout';
  static const String editProfile = '/editProfile';
  static const String resetPassword = '/resetPassword';
  static const String movieDetail='/movieDetail';

  static Route<dynamic> router(RouteSettings settings) {
    switch (settings.name) {
      case pagesOnboarding:
        return MaterialPageRoute(builder: (_) => PagesOnboarding());

      case firstOnboarding:
        return MaterialPageRoute(builder: (_) => FirstOnboardingScreen());

      case signIn:
        return MaterialPageRoute(builder: (_) => SignIn());

      case signUp:
        return MaterialPageRoute(builder: (_) => SignUp());

      case forgetPassword:
        return MaterialPageRoute(builder: (_) => ForgetPassword());

      case mainLayout:
        return MaterialPageRoute(builder: (_) => MainLayout());
      case movieDetail:
        final movieId = int.tryParse(settings.arguments.toString()) ?? 0;
        return MaterialPageRoute(
          builder: (_) => MovieDetails(movieId: movieId),
        );


      case editProfile:
        final args = settings.arguments;
        if (args is! profile_model.Data) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Text(
                  'Invalid or missing user data',
                  style: TextStyle(fontSize: 20, color: Colors.red),
                ),
              ),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => EditProfile(userData: args),
        );

      case resetPassword:
        return MaterialPageRoute(builder: (_) => ResetPassword());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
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
