import 'package:bolver/config/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

void showLoadingDialog() {
  showCupertinoDialog(
    context: Get.context!,
    builder: (context) => const CupertinoAlertDialog(
      content: CupertinoActivityIndicator(
        color: AppColors.pinkColor,
      ),
    ),
  );
}

void hideLoadingDialog() {
  Get.back();
}
