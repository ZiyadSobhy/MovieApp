import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/build_elements_of_browse.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/widgets/movie_card.dart';

import '../../browse/data/model/ResponseOfMovie.dart';

class SliderWidget extends StatefulWidget {
  const SliderWidget({super.key, required this.movies});
  final List<MovieDM> movies;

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
          child: Image.network(
            widget.movies[_currentIndex].largeCoverImage,

            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Image.network( widget.movies[_currentIndex].largeCoverImage, fit: BoxFit.cover),
        ),
        Column(
          children: [
            Image.asset(AssetsManger.availableNowCard),
            CarouselSlider(
              items: List.generate(6, (index) => BuildElementOfBrowse(
                image: widget.movies[_currentIndex].largeCoverImage,
                rate: widget.movies[_currentIndex].rating.toString(),
              )),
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
