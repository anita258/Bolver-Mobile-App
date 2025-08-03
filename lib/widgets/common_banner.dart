import 'package:flutter/material.dart';

class CommonBanner extends StatelessWidget {
  final double width;
  final double? height;
  final String image;
  const CommonBanner(
      {super.key, required this.width, required this.image, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 128,
      width: width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            image,
          ),
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}
