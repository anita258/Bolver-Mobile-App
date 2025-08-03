import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class BolverProduct extends StatelessWidget {
  const BolverProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height / 6,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.whiteColor,
        border: Border.all(
          /// TODO : 21-02-25 my add code remove
          color: AppColors.blackColor.withOpacity(0.15),
          // color: AppColors.blackColor.withValues(alpha: 0.15),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Image.asset(
                AppImages.i1,
                fit: BoxFit.fill,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Matte Lipstick",
                    style: AppTextstyle.semiBold.copyWith(
                      fontSize: 16,
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(right: 3),
                              child: CommonCurrency(),
                            ),
                            Text(
                              "17.00",
                              style: AppTextstyle.bold.copyWith(
                                fontSize: 16,
                              ),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ),
                          ],
                        ),
                      ),
                      RatingBar(
                        filledColor: AppColors.blackColor,
                        isHalfAllowed: true,
                        halfFilledIcon: Icons.star_half,
                        halfFilledColor: AppColors.blackColor,
                        filledIcon: Icons.star,
                        emptyIcon: Icons.star_border,
                        onRatingChanged: (value) => debugPrint('$value'),
                        initialRating: 4.5,
                        maxRating: 5,
                        size: 20,
                      ),
                      Text(
                        " (524)",
                        style: AppTextstyle.extraLight.copyWith(
                          fontSize: 12,
                          color: AppColors.lightBlackColor,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: AppColors.whiteColor,
                      border: Border.all(
                        /// TODO : 21-02-25 my add code remove
                        color: AppColors.blackColor.withOpacity(0.15),
                        // color: AppColors.blackColor.withValues(alpha: 0.15),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 10, top: 6, bottom: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                '2',
                                style: AppTextstyle.extraLight.copyWith(
                                  fontSize: 14,
                                  color: AppColors.lightBlackColor,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ).tr(),
                              const SizedBox(width: 5),
                              Text(
                                'shades_available',
                                style: AppTextstyle.extraLight.copyWith(
                                  fontSize: 14,
                                  color: AppColors.lightBlackColor,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ).tr(),
                            ],
                          ),
                          Icon(
                            Icons.arrow_forward_ios,

                            /// TODO : 21-02-25 my add code remove
                            color: AppColors.lightBlackColor.withOpacity(0.5),
                            // color: AppColors.lightBlackColor.withValues(alpha: 0.5),
                            size: 18,
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
