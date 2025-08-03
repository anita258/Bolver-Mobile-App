import 'package:bolver/widgets/common_textfield.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../config/app_colors.dart';
import '../config/app_textstyle.dart';
import 'dart:ui' as ui;

import '../controller/order/order_controller.dart';
import 'common_button.dart';
import 'common_toast.dart';

void showReviewDialog(
  BuildContext context,
  String? productId,
  String? orderId,
  String? id,
  bool isReviewCheck,
  double? reviewValue,
) {
  final orderController = Get.put(OrderController());
  // orderController.rating.value = reviewValue ?? 0.0;
  if (isReviewCheck && reviewValue != null) {
    orderController.rating.value = reviewValue;
  }

  debugPrint("reviewValue===>$reviewValue");
  debugPrint("1===>${orderController.rating.value}");
  showDialog(
    context: context,
    builder: (context) {
      final _formKey = GlobalKey<FormState>();
      debugPrint("productId===>$productId");
      debugPrint("orderId===>$orderId");
      if (isReviewCheck == true) {
        debugPrint(
            "Updating Review for Product ID: $productId, Order ID: $orderId");
      } else {
        debugPrint("New Review for Product ID: $productId, Order ID: $orderId");
      }

      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              Text(
                tr("leave_a_review"),
                textAlign: TextAlign.center,
                style: AppTextstyle.semiBold.copyWith(
                  fontSize: 24,
                  color: AppColors.blackColor,
                ),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ),
              const SizedBox(height: 8),
              Text(
                tr("how_was_your_order"),
                textAlign: TextAlign.center,
                style: AppTextstyle.regular
                    .copyWith(fontSize: 15, color: AppColors.lightBlackColor),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ),
              const SizedBox(height: 4),
              Text(
                tr('give_rating_review'), // Use the translation key
                textAlign: TextAlign.center,
                style: AppTextstyle.regular.copyWith(
                  color: Colors.grey,
                ),
                textDirection: Get.locale?.languageCode == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ),
              const SizedBox(height: 12),
              RatingBar(
                alignment: Alignment.center,
                filledColor: Colors.black,
                isHalfAllowed: true,
                halfFilledIcon: Icons.star_half,
                halfFilledColor: Colors.black,
                filledIcon: Icons.star,
                emptyIcon: Icons.star_border,
                onRatingChanged: (value) {
                  orderController.rating.value = value;
                },
                initialRating: orderController.rating.value,
                maxRating: 5,
                size: 32,
              ),
              const SizedBox(height: 24),
              Form(
                key: _formKey,
                child: CommonTextfield(
                  title: '',
                  hintText: tr("write_your_review"),
                  controller: orderController.reviewController,
                  maxLines: 4,
                  filled: true,
                  fillColor: AppColors.lightGray1,
                  borderColor: Colors.transparent,
                  isShow: false,
                  validationMessage: tr("please_enter_review"),
                  needValidation: true,
                ),
              ),
              const SizedBox(height: 30),
              // CommonButton(
              //   title: tr('submit_review'),
              //   bgColor: AppColors.blackColor,
              //   textColor: AppColors.whiteColor,
              //   borderColor:
              //   AppColors.whiteColor,
              //   radius: 6,
              //   // ontap: ()  {
              //   //   if (_formKey.currentState!.validate()) {
              //   //     orderController.writeReview(
              //   //       productId,
              //   //       orderId,
              //   //       orderController.reviewController.text,
              //   //       orderController.rating.value.toString(),
              //   //     );
              //   //     debugPrint("Rating: ${orderController.rating.value}");
              //   //     debugPrint("Review: ${orderController.reviewController.text}");
              //   //     Get.back();
              //   //   }
              //   // },
              //   ontap: () {
              //     if (_formKey.currentState!.validate()) {
              //       if (orderController.rating.value == 0) {
              //         showToast(
              //           message: tr("rating_required"), // Add a translation key for the message
              //           color: AppColors.redColor,
              //         );
              //         return; // Stop execution if rating is 0
              //       }
              //       orderController.writeReview(
              //         productId,
              //         orderId,
              //         orderController.reviewController.text,
              //         orderController.rating.value.toString(),
              //       );
              //       // orderController.updateReview(
              //       //   productId,
              //       //   orderId,
              //       //   orderController.reviewController.text,
              //       //   orderController.rating.value.toString(),
              //       //   id,
              //       //
              //       // );
              //       debugPrint("Rating: ${orderController.rating.value}");
              //       debugPrint("Review: ${orderController.reviewController.text}");
              //     } else {
              //       debugPrint("Form key is null or validation failed");
              //     }
              //   },
              //
              // ),
              CommonButton(
                title: tr('submit_review'),
                bgColor: AppColors.blackColor,
                textColor: AppColors.whiteColor,
                borderColor: AppColors.whiteColor,
                radius: 6,
                ontap: () {
                  if (_formKey.currentState!.validate()) {
                    if (orderController.rating.value == 0) {
                      showToast(
                        message: tr("rating_required"),
                        color: AppColors.redColor,
                      );
                      return; // Stop execution if rating is 0
                    }
                    if (isReviewCheck) {
                      // If review exists, update it
                      orderController.updateReview(
                        productId,
                        orderId,
                        orderController.reviewController.text,
                        orderController.rating.value.toString(),
                        id,
                      );
                      debugPrint(
                          "Updating Review for Product ID: $productId, Order ID: $orderId, ID: $id");
                    } else {
                      // If no review exists, create a new one
                      orderController.writeReview(
                        productId,
                        orderId,
                        orderController.reviewController.text,
                        orderController.rating.value.toString(),
                      );
                      debugPrint(
                          "New Review for Product ID: $productId, Order ID: $orderId");
                    }
                  } else {
                    debugPrint("Form validation failed");
                  }
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
