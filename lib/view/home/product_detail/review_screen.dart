import 'package:bolver/config/app_colors.dart';
import 'package:bolver/controller/review/review_controller.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_rating_summary_card.dart';
import 'package:bolver/widgets/common_review_rating.dart';
import 'package:bolver/widgets/common_review_screen.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/view/home/product_detail/write_review_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'dart:ui' as ui;

class ReviewScreen extends StatefulWidget {
  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final ReviewController reviewController = Get.put(ReviewController());

  @override
  void initState() {
    super.initState();

    debugPrint("Received arguments: ${Get.arguments}");

    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      final arguments = Get.arguments as Map<String, dynamic>;
      int? productId = int.tryParse(arguments['product_id'].toString());

      if (productId != null) {
        debugPrint("Product ID: $productId");
        reviewController.customInit(productId);
      } else {
        debugPrint("Error: product_id is null after conversion.");
      }
    } else {
      debugPrint("Error: No arguments received or invalid format.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar("reviews"),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Obx(() => RatingSummaryCard(
                averageRating: reviewController.averageRating.value,
              )),
          const SizedBox(height: 16),
          RatingDistributionCard(reviewController: reviewController),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Obx(() => Text(
                        "(${reviewController.totalRatings.value})",
                        style: AppTextstyle.semiBold.copyWith(
                          fontSize: 16,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ).tr()),
                  const SizedBox(width: 5),
                  Text(
                    "reviews",
                    style: AppTextstyle.semiBold.copyWith(
                      fontSize: 16,
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ).tr(),
                ],
              ),
              Row(
                children: [
                  Text(
                    "most_relevant",
                    style: AppTextstyle.regular.copyWith(
                      fontSize: 16,
                      color: AppColors.blackColor.withOpacity(0.7),
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ).tr(),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.blackColor.withOpacity(0.7),
                  )
                ],
              )
            ],
          ),
          const SizedBox(height: 20),
          Obx(() => Column(
                children: reviewController.reviews
                    .map((review) => ReviewItem(
                          review: Map<String, dynamic>.from(review),
                        ))
                    .toList(),
              )),
          const SizedBox(height: 100),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        width: double.infinity,
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: CommonButton(
          title: "write_a_review",
          bgColor: Colors.black,
          textColor: Colors.white,
          textSize: 16,
          ontap: () => Get.to(
            const WriteReviewScreen(),
            transition: Transition.fadeIn,
          ),
        ),
      ),
    );
  }
}
