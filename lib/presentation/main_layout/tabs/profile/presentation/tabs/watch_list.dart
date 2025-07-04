import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';

import '../../../../../../core/resources/assets_manger/assets_manger.dart';



class WatchList extends StatelessWidget {
  const WatchList({super.key});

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
    return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      childAspectRatio: 0.7,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
      itemCount: 20, // Example item count
      itemBuilder: (context, index) {
        return Card(
          child: Image.asset(
            moviePaths[index % moviePaths.length], // Cycle through the list
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}
