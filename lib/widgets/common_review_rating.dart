import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'dart:ui' as ui;

class RatingDistributionCard extends StatelessWidget {
  final reviewController;

  const RatingDistributionCard({Key? key, required this.reviewController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 16, bottom: 16, right: 32, left: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
          ),
        ],
      ),
      child: Obx(() {
        if (reviewController.ratingsDistribution.isEmpty ||
            reviewController.ratingsDistribution.length < 5) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          children: List.generate(5, (index) {
            int starCount = 5 - index;
            return Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Text(
                    "$starCount ★",
                    style: AppTextstyle.extraLight.copyWith(fontSize: 14),
                    textDirection: Get.locale?.languageCode == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: LinearProgressIndicator(
                    value: reviewController.totalRatings.value > 0
                        ? reviewController.ratingsDistribution[index] /
                            reviewController.totalRatings.value
                        : 0.0,
                    backgroundColor: Colors.grey[300],
                    color: Colors.black,
                  ),
                ),
                Expanded(
                  child: LinearProgressIndicator(
                    value: reviewController.totalRatings.value > 0
                        ? reviewController.ratingsDistribution[index] /
                            reviewController.totalRatings.value
                        : 0.0,
                    backgroundColor: Colors.grey[300],
                    color: Colors.black,
                  ),
                ),
                
                const SizedBox(width: 10),
                Text(
                  "${reviewController.ratingsDistribution[index]}",
                  style: AppTextstyle.extraLight,
                  textDirection: Get.locale?.languageCode == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ),
              ],
            );
          }),
        );
      }),
    );
  }
}
