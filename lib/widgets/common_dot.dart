import 'package:bolver/config/app_colors.dart';
import 'package:flutter/material.dart';

class CommonDot extends StatelessWidget {
  final bool isTrue;
  const CommonDot({super.key, required this.isTrue});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      width: isTrue ? 32 : 9,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
