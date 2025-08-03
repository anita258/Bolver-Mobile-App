import 'package:bolver/config/app_images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;
import '../../widgets/common_icon.dart';

class SuggestionView extends StatelessWidget {
  final String suggestion;
  const SuggestionView({super.key, required this.suggestion});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            suggestion,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          ),
          const SizedBox(width: 8),
          CommonIcon(
            icon: AppImages.forward,
            onTap: () {},
            height: 15,
            width: 15,
          )
        ],
      ),
    );
  }
}
