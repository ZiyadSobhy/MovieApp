import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';

import '../../widgets/movie_card.dart';

class SliderWidget extends StatefulWidget {
  const SliderWidget({super.key});

  @override
  State<SliderWidget> createState() => _SliderWidgetState();
}

class _SliderWidgetState extends State<SliderWidget> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            MovieCard.moviePaths[_currentIndex],
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Image.asset(AssetsManger.gradiant, fit: BoxFit.cover),
        ),
        Column(
          children: [
            Image.asset(AssetsManger.availableNowCard),
            CarouselSlider(
              items: List.generate(
                6,
                (index) => MovieCard(index: index, isCarousel: true),
              ),
              options: CarouselOptions(
                height: 348.h,
                enlargeCenterPage: true,
                viewportFraction: 0.6,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
            ),
            Image.asset(AssetsManger.watchNowCard),
          ],
        ),
      ],
    );
  }
}
