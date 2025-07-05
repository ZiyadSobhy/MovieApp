import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/resources/assets_manger/assets_manger.dart';
import '../../core/routes/route_manger.dart';
import '../../provider/config_provider.dart';
import 'onboarding_screen.dart';
import 'onbording_model.dart';

class PagesOnboarding extends StatelessWidget {
  const PagesOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return OnboardingScreen(
      pages: [
        OnboardingModel(
          title: loc.onboardExploreGenres,
          description: loc.onboardExploreGenresDesc,
          backgroundImage: AssetsManger.onboardingMovie1,
        ),
        OnboardingModel(
          title: loc.onboardExploreGenres,
          description: loc.onboardExploreGenresDesc,
          backgroundImage: AssetsManger.onboardingMovie2,
        ),
        OnboardingModel(
          title: loc.onboardCreateWatchlist,
          description: loc.onboardCreateWatchlistDesc,
          backgroundImage: AssetsManger.onboardingMovie3,
        ),
        OnboardingModel(
          title: loc.onboardRateReview,
          description: loc.onboardRateReviewDesc,
          backgroundImage: AssetsManger.onboardingMovie4,
        ),
        OnboardingModel(
          title: loc.onboardStartWatching,
          description: '',
          backgroundImage: AssetsManger.onboardingMovie5,
        ),
      ],
      onDone: () async {
        final configProvider = Provider.of<ConfigProvider>(context, listen: false);
        await configProvider.saveBoardingToPrefs(false);

        Navigator.pushReplacementNamed(context, RouteManger.signIn);
      },
    );
  }
}
