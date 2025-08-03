import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonOrderCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String weight;
  final String shade;
  final String quantity;
  final String price;
  final String status;
  final Color statusColor;
  final String? buttonText;
  final VoidCallback onButtonTap;
  final bool showRating;
  final double? rating;
  final VoidCallback? updateReviewOnTab;

  const CommonOrderCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.weight,
    required this.shade,
    required this.quantity,
    required this.price,
    required this.status,
    required this.statusColor,
    this.buttonText,
    required this.onButtonTap,
    this.showRating = false,
    this.rating, this.updateReviewOnTab,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: AppColors.whiteColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        side: BorderSide(color: AppColors.blackColor, width: 0.05),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Container(
                padding: const EdgeInsets.only(
                    top: 4, right: 12, bottom: 4, left: 12),
                decoration: BoxDecoration(
                  /// TODO : 21-02-25 my add code remove
                  color: statusColor.withOpacity(0.2),
                  // color: statusColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  status,
                  style: AppTextstyle.regular.copyWith(
                    fontSize: 12,
                    color: AppColors.blackColor,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // SizedBox(
                //   height: 96,
                //   width: 105,
                //   child: Image.asset(
                //     imageUrl,
                //     fit: BoxFit.cover,
                //   ),
                // ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextstyle.semiBold.copyWith(
                          fontSize: 14,
                          color: AppColors.blackColor,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: 204,
                        height: 16,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              weight,
                              style: AppTextstyle.regular.copyWith(
                                fontSize: 12,
                                color: AppColors.greyColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  tr('shade_text'),
                                  style: AppTextstyle.regular.copyWith(
                                    fontSize: 12,
                                    color: AppColors.greyColor,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  shade,
                                  style: AppTextstyle.regular.copyWith(
                                    fontSize: 12,
                                    color: AppColors.greyColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Quantity: $quantity',
                        style: AppTextstyle.regular.copyWith(
                          fontSize: 12,
                          color: AppColors.greyColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(right: 3),
                                  child: CommonCurrency(),
                                ),
                                Text(
                                  price,
                                  style: AppTextstyle.semiBold.copyWith(
                                    fontSize: 14,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (buttonText != null)
                            GestureDetector(
                              onTap: onButtonTap,
                              child: Container(
                                height: 37,
                                // width: 100,
                                decoration: BoxDecoration(
                                  color: AppColors.blackColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  buttonText!,
                                  style: AppTextstyle.regular.copyWith(
                                    fontSize: 14,
                                    color: AppColors.whiteColor,
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ).tr(),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (showRating && rating != null)
              InkWell(
                onTap: updateReviewOnTab,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(Icons.star, color: AppColors.blackColor, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      rating!.toStringAsFixed(1),
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 14,
                        color: AppColors.blackColor,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
