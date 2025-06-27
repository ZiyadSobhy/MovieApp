import 'package:flutter/material.dart';

import '../../core/resources/assets_manger/assets_manger.dart';
import '../../core/resources/routes/route_manger.dart';
import 'onboarding_screen.dart';
import 'onbording_model.dart';

class PagesOnboarding extends StatelessWidget {
  const PagesOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScreen(
      pages: [
        OnboardingModel(
          title: 'Explore All Genres',
          description:
              'Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.',
          backgroundImage: AssetsManger.onboardingMovie1,
        ),
        OnboardingModel(
          title: 'Explore All Genres',
          description:
              'Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.',
          backgroundImage: AssetsManger.onboardingMovie2,
        ),
        OnboardingModel(
          description:
              'Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.',
          title: 'Create Watchlists',
          backgroundImage: AssetsManger.onboardingMovie3,
        ),
        OnboardingModel(
          description:
              'Share your thoughts on the movies you ve watched. Dive deep into film details and help others discover great movies with your reviews.',
          title: 'Rate, Review, and Learn',
          backgroundImage: AssetsManger.onboardingMovie4,
        ),
        OnboardingModel(
          description: '',
          title: 'Start Watching Now',
          backgroundImage: AssetsManger.onboardingMovie5,
        ),
      ],
      onDone: () {
        Navigator.pushNamed(context, RouteManger.signIn);
      },
    );
  }
}
