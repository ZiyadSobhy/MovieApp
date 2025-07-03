import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/widgets/custom_text_formed_field.dart';

import '../../../../core/resources/assets_manger/assets_manger.dart';
import '../widgets/movie_card.dart';

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
     List<String> moviePaths = [
      AssetsManger.carsFightMovieCard,
      AssetsManger.war1917MovieCard,
      AssetsManger.captainAmericaMovieCard,
      AssetsManger.doctorWhoMovieCard,
      AssetsManger.blackWidowMovieCard,
      AssetsManger.theDarkNightMovieCard,
    ];
    return Scaffold(
      backgroundColor: ColorManager.black,
      body: Padding(
        padding: REdgeInsets.all(8.0),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                CustomTextFormedField(
                  hintText: 'Search for movies and series',
                  obscureText: false,
                  prefixIcon: Icons.search_outlined,
                ),
                SizedBox(height: 20.h),
                GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8.h,
                  crossAxisSpacing: 8.w,
                  childAspectRatio: 0.7,
                ),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 20, // Example item count
                  itemBuilder: (context, index) {
                    return MovieCard(
                      index: index % moviePaths.length, // Cycle through the movie paths
                       // Use the image path from the list
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
