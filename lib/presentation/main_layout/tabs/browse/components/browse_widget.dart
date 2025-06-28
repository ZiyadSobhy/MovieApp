import 'package:flutter/material.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/build_elements_of_browse.dart';

class BrowseWidget extends StatelessWidget {
  const BrowseWidget({super.key, required this.imageOne, required this.imageTwo});
  final String imageOne;
  final String imageTwo;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BuildElementOfBrowse(image: imageOne),
        SizedBox(width: 10),
        BuildElementOfBrowse(image: imageTwo),
      ],
    );
  }
}
