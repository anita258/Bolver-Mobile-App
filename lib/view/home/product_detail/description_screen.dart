import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class DescriptionScreen extends StatefulWidget {
  final int descType;
  final String description;

  const DescriptionScreen(
      {super.key, required this.descType, required this.description});
  @override
  State<DescriptionScreen> createState() => _DescriptionScreenState();
}

class _DescriptionScreenState extends State<DescriptionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        widget.descType == 0
            ? 'description'
            : widget.descType == 1
                ? 'ingredients'
                : 'advices',
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              widget.descType == 2
                  ? const SizedBox()
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Text(
                        widget.descType == 0
                            ? widget.description
                                .replaceAll('<p>', '')
                                .replaceAll('</p>', '')
                            : "No description available",
                        style: AppTextstyle.extraLight.copyWith(
                          fontSize: 14,
                          color: AppColors.lightBlackColor,
                          height: 1.5,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                    ),
            ],
          )
        ],
      ),
    );
  }
}
