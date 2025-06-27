import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/widgets/custom_text_button.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/widgets/movie_card.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/widgets/slider_widget.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SliderWidget(),
        Container(
          color: ColorManager.black,
          padding: REdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                "Action",
                style: GoogleFonts.roboto(
                  fontWeight: FontWeight.normal,
                  fontSize: 20,
                  color: ColorManager.white,
                ),
              ),
              Spacer(),
              CustomTextButton(
                text: "See More",
                icon: Icons.arrow_forward,
                onPressed: () {},
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: ColorManager.black),
            padding: REdgeInsets.symmetric(vertical: 12),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => MovieCard(index: index),
              itemCount: MovieCard.moviePaths.length,
            ),
          ),
        ),
      ],
    );
  }
}
