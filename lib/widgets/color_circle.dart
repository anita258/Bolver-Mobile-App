import 'package:bolver/config/app_colors.dart';
import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final Color borderColor;
  const ColorCircle({super.key, required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Container(
        height: 54,
        width: 54,
        decoration: BoxDecoration(
          border: Border.all(
            color: borderColor,
          ),
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Container(
            height: 49.09,
            width: 49.09,
            decoration: const BoxDecoration(
              color: AppColors.orangeColor,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
