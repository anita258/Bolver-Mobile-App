// ignore_for_file: library_private_types_in_public_api

import 'package:bolver/config/app_images.dart';
import 'package:bolver/controller/paymentMethods/edit_card_controller.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_payment_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'dart:ui' as ui;

class EditCardScreen extends StatefulWidget {
  const EditCardScreen({super.key});

  @override
  _EditCardScreenState createState() => _EditCardScreenState();
}

class _EditCardScreenState extends State<EditCardScreen> {
  final editCardController = Get.put(CardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'edit_card',
          style: AppTextstyle.semiBold.copyWith(
            fontSize: 24,
          ),
          textDirection:
              Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        ).tr(),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.blackColor,
            size: 24,
          ),
        ),
        backgroundColor: AppColors.whiteColor,
      ),
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: 30,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'edit_detail',
                  style: AppTextstyle.regular.copyWith(
                    /// TODO : 21-02-25 my add code remove
                    color: AppColors.grayColor.withOpacity(0.7),
                    // color: AppColors.grayColor.withValues(alpha: 0.7),
                    fontSize: 14,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                  textAlign: TextAlign.center,
                ).tr(),
              ),
              const SizedBox(height: 40),
              Center(
                child: Obx(() => CommonPaymentCard(
                      cardNumber: editCardController.cardNumber.value,
                      cardHolderName: editCardController.cardHolderName.value,
                      expiryDate: editCardController.expiryDate.value,
                    )),
              ),
              const SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0),
                child: Row(
                  children: [
                    Image.asset(
                      AppImages.scanCard,
                      width: 24,
                      height: 24,
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Text(
                      'scan_card',
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ],
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              CommonTextfield(
                title: 'card_number',
                hintText: 'Enter Your Card Number',
                controller: editCardController.cardNumberController.value,
                isShow: false,
                needValidation: true,
              ),
              const SizedBox(height: 16),
              CommonTextfield(
                title: 'card_holder_name',
                hintText: 'Enter Name',
                controller: editCardController.cardHolderNameController.value,
                isShow: false,
                needValidation: true,
                isEmailValidator: true,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CommonTextfield(
                      title: 'expiry_date',
                      hintText: 'Enter Expiry Date',
                      controller: editCardController.expiryDateController.value,
                      isShow: false,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CommonTextfield(
                      title: 'security_code',
                      hintText: 'Enter security code',
                      controller:
                          editCardController.securityCodeController.value,
                      isShow: false,
                      suffix: Image.asset(
                        AppImages.question,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Center(
                child: GestureDetector(
                  onTap: () {
                    debugPrint('Save Changes tapped!');
                  },
                  child: CommonButton(
                    title: "save_change",
                    bgColor: Colors.black,
                    textColor: AppColors.whiteColor,
                    textSize: 16,
                    ontap: () {
                      Get.to(
                        (),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
