import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'dart:ui' as ui;

class ReviewItem extends StatelessWidget {
  final Map<String, dynamic> review;

  const ReviewItem({super.key, required this.review});
  String formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'N/A';
    try {
      DateTime parsedDate = DateTime.parse(dateString);
      return DateFormat('dd/MM/yyyy').format(parsedDate);
    } catch (e) {
      return 'Invalid Date';
    }
  }

  @override
  Widget build(BuildContext context) {
    String reviewerName = review['customer']?['name'] ?? 'Anonymous';
    String reviewDate = formatDate(review['created_at']);
    String reviewText = review['comment'] ?? 'No review text available';
    int rating = review['rating'] ?? 0;

    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey[300],
                child: Text(
                  reviewerName.isNotEmpty ? reviewerName[0] : '?',
                  style: AppTextstyle.bold,
                  textDirection: Get.locale?.languageCode == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reviewerName,
                    style: AppTextstyle.bold.copyWith(fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    index < rating ? Icons.star : Icons.star_border,
                    color: index < rating
                        ? AppColors.blackColor
                        : AppColors.greyColor,
                    size: 16,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                reviewDate,
                style: AppTextstyle.extraLight.copyWith(fontSize: 1232),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            reviewText,
            style: AppTextstyle.extraLight.copyWith(fontSize: 14),
          ),
          const SizedBox(height: 10),
          Text(
            "people_found",
            style: AppTextstyle.extraLight.copyWith(fontSize: 12),
          ).tr(),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "review_question",
                style: AppTextstyle.semiBold.copyWith(fontSize: 12),
              ).tr(),
              Row(
                children: [
                  _buildOption("yes"),
                  const SizedBox(width: 8),
                  _buildOption("no"),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOption(String text) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.blackColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Text(
          text,
          textDirection: Get.locale?.languageCode == 'ar'
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
        ).tr(),
      ),
    );
  }
}
