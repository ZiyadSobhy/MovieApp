import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/build_elements_of_browse.dart';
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
    final currentMovie = widget.movies[_currentIndex];

    return Stack(
      children: [
        // خلفية متغيرة مع الفيلم
        Positioned.fill(
          child: Image.network(
            currentMovie.largeCoverImage,
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Container(
            color: Colors.black.withOpacity(0.6),
          ),
        ),

        Column(
          children: [
            Image.asset(AssetsManger.availableNowCard),

            CarouselSlider.builder(
              itemCount: widget.movies.length,
              itemBuilder: (context, index, realIndex) {
                final movie = widget.movies[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      RouteManger.movieDetail,
                      arguments: movie.id,
                    );
                  },
                  child: BuildElementOfBrowse(
                    image: movie.largeCoverImage,
                    rate: movie.rating.toString(),
                  ),
                );
              },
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
