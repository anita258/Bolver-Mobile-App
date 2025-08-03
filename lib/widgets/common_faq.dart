import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/faq/faq_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonFaq extends StatelessWidget {
  final String question;
  final String answer;
  final int index;
  final FaqController faqController;

  const CommonFaq({
    super.key,
    required this.question,
    required this.answer,
    required this.index,
    required this.faqController,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isExpanded = faqController.expandedIndex.value == index;
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          border: Border.all(
            color: isExpanded ? Colors.black : Colors.grey,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          childrenPadding: const EdgeInsets.all(12),
          title: Text(
            question,
            style: AppTextstyle.regular.copyWith(
              fontSize: 16,
              color: isExpanded
                  ? AppColors.blackColor
                  : AppColors.lightBlackColor1,
            ),
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          ),
          onExpansionChanged: (expanded) {
            faqController.expandedIndex.value = expanded ? index : -1;
          },
          children: [
            Text(
              answer,
              style: AppTextstyle.regular.copyWith(
                fontSize: 16,
                color: AppColors.lightBlackColor1,
                fontWeight: FontWeight.w400,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ),
          ],
        ),
      );
    });
  }
}
