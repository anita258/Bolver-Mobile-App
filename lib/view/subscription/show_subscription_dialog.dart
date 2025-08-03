import 'dart:ui';
import 'dart:ui' as ui;
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/subscription/subscription_controller.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showSubscriptionDialog(BuildContext context) {
  final subscriptionController = Get.put(SubscriptionController());

  final formKey = GlobalKey<FormState>();
  showDialog(
    context: context,
    barrierDismissible: false, // Prevents closing on outside tap
    builder: (BuildContext context) {
      return Form(
        key: formKey,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Dialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 10),
              backgroundColor:
                  Colors.transparent, // Makes background transparent
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      // height: 418,
                      // width: MediaQuery.of(context).size.width * 0.85,
                      decoration: const BoxDecoration(
                          color: Colors.transparent, // Slight transparency
                          // borderRadius: BorderRadius.circular(12.0),
                          image: DecorationImage(
                              image: AssetImage(AppImages.subscribeImage),
                              fit: BoxFit.cover)),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 15, bottom: 20, top: 100),
                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                                3), // Optional rounded corners
                            child: BackdropFilter(
                              filter:
                                  ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                              child: Container(
                                width: 377,
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(
                                      0.2), // Adjust opacity as needed
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                                child: Obx(
                                  () {
                                    return subscriptionController
                                                .isSubscription.value ==
                                            true
                                        ? Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                Icons
                                                    .check_circle_outline_rounded,
                                                color: Colors.white,
                                                size: 70,
                                              ),
                                              const SizedBox(height: 20),
                                              Text(
                                                tr("subscription_success"),
                                                textAlign: TextAlign.center,
                                                style: AppTextstyle.medium
                                                    .copyWith(
                                                        fontSize: 16,
                                                        color: AppColors
                                                            .whiteColor),
                                                textDirection:
                                                    Get.locale == 'ar'
                                                        ? ui.TextDirection.rtl
                                                        : ui.TextDirection.ltr,
                                              ),
                                              const SizedBox(height: 10),
                                              Text(
                                                tr("subscription_message"),
                                                textAlign: TextAlign.center,
                                                style: AppTextstyle.regular
                                                    .copyWith(
                                                  fontSize: 11,
                                                  color: AppColors.lightGray,
                                                ),
                                              ),
                                              const SizedBox(height: 20),
                                              CommonButton(
                                                title: tr(
                                                    "continue_shopping_text"),
                                                bgColor: AppColors.blackColor,
                                                textColor: AppColors.whiteColor,
                                                borderColor:
                                                    AppColors.whiteColor,
                                                radius: 6,
                                                textSize: 12,
                                                ontap: () {
                                                  subscriptionController
                                                      .isSubscription
                                                      .value = false;
                                                  Get.back();
                                                },
                                              ),
                                            ],
                                          )
                                        : Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                tr("subscribe_now"),
                                                style: AppTextstyle.semiBold
                                                    .copyWith(
                                                        fontSize: 24,
                                                        color: AppColors
                                                            .whiteColor),
                                                textDirection:
                                                    Get.locale == 'ar'
                                                        ? ui.TextDirection.rtl
                                                        : ui.TextDirection.ltr,
                                              ),
                                              const SizedBox(height: 10),
                                              Text.rich(
                                                TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: tr("thank_you"),
                                                      style: AppTextstyle
                                                          .regular
                                                          .copyWith(
                                                        fontSize: 11,
                                                        color: AppColors
                                                            .whiteColor,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: tr("10_off"),
                                                      style: AppTextstyle
                                                          .regular
                                                          .copyWith(
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: AppColors
                                                            .whiteColor,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: tr(
                                                          "first_purchase_offer"),
                                                      style: AppTextstyle
                                                          .regular
                                                          .copyWith(
                                                        fontSize: 11,
                                                        color: AppColors
                                                            .whiteColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                textDirection:
                                                    Get.locale == 'ar'
                                                        ? ui.TextDirection.rtl
                                                        : ui.TextDirection.ltr,
                                                textAlign: TextAlign.center,
                                              ),
                                              const SizedBox(height: 30),
                                              CommonTextfield(
                                                title: "",
                                                hintText: tr("email_or_phone"),
                                                controller:
                                                    subscriptionController
                                                        .emailController.value,
                                                validationMessage:
                                                    tr('please_flied'),
                                                filled: true,
                                                needValidation: true,
                                                fillColor: AppColors.whiteColor,
                                                borderColor: Colors.transparent,
                                                isShow: false,
                                              ),
                                              const SizedBox(height: 10),
                                              CommonButton(
                                                title: tr('submit'),
                                                textSize: 12,
                                                bgColor: AppColors.blackColor,
                                                textColor: AppColors.whiteColor,
                                                borderColor:
                                                    AppColors.whiteColor,
                                                radius: 6,
                                                ontap: () async {
                                                  if (formKey.currentState!
                                                      .validate()) {
                                                    subscriptionController
                                                            .isSubscription
                                                            .value =
                                                        !subscriptionController
                                                            .isSubscription
                                                            .value;
                                                    await subscriptionController
                                                        .customerSubscription();
                                                  }
                                                },
                                              ),
                                              const SizedBox(height: 10),
                                              Text.rich(
                                                TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text:
                                                          tr("subscribe_text"),
                                                      style: AppTextstyle
                                                          .regular
                                                          .copyWith(
                                                        fontSize: 10,
                                                        color:
                                                            AppColors.lightGray,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: tr(
                                                          "terms_conditions"),
                                                      style: AppTextstyle
                                                          .regular
                                                          .copyWith(
                                                              fontSize: 10,
                                                              color: AppColors
                                                                  .lightGray,
                                                              decoration:
                                                                  TextDecoration
                                                                      .underline,
                                                              decorationColor:
                                                                  AppColors
                                                                      .whiteColor),
                                                    ),
                                                    TextSpan(
                                                      text: tr("and"),
                                                      style: AppTextstyle
                                                          .regular
                                                          .copyWith(
                                                        fontSize: 10,
                                                        color:
                                                            AppColors.lightGray,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text:
                                                          tr("privacy_policy"),
                                                      style: AppTextstyle
                                                          .regular
                                                          .copyWith(
                                                              fontSize: 10,
                                                              color: AppColors
                                                                  .lightGray,
                                                              decoration:
                                                                  TextDecoration
                                                                      .underline,
                                                              decorationColor:
                                                                  AppColors
                                                                      .whiteColor),
                                                    ),
                                                  ],
                                                ),
                                                textDirection:
                                                    Get.locale == 'ar'
                                                        ? ui.TextDirection.rtl
                                                        : ui.TextDirection.ltr,
                                                textAlign: TextAlign.center,
                                              ),
                                              const SizedBox(height: 10),
                                            ],
                                          );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 100,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    // color: Colors.black.withOpacity(0.5),
                    border: Border.all(color: AppColors.whiteColor),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 25,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
