import 'package:flutter/material.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({super.key, required this.index});

  final int index;
  static List<String> moviePaths = [
    AssetsManger.carsFightMovieCard,
    AssetsManger.war1917MovieCard,
    AssetsManger.captainAmericaMovieCard,
    AssetsManger.doctorWhoMovieCard,
    AssetsManger.blackWidowMovieCard,
    AssetsManger.theDarkNightMovieCard,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Image.asset(moviePaths[index], fit: BoxFit.cover),
    );
  }
}
