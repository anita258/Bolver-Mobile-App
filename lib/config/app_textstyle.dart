import 'package:bolver/config/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextstyle {
  static const TextStyle bold = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.lightBlackColor,
  );

  static const TextStyle semiBold = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.lightBlackColor,
  );
  static const TextStyle medium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.lightBlackColor,
  );

  static const TextStyle regular = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.blackColor,
  );

  static const TextStyle extraLight = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    color: AppColors.blackColor,
  );
}
