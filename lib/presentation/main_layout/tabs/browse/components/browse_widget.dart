import 'package:flutter/material.dart';
import 'package:movie_app/presentation/main_layout/tabs/widgets/movie_card.dart';
class BrowseWidget extends StatelessWidget {
  const BrowseWidget({super.key, required this.index1, required this.index2,});

  final int index1;
  final int index2;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        MovieCard(index: index1),
        SizedBox(width: 10),
        MovieCard(index: index2),
      ],
    );
  }
}
