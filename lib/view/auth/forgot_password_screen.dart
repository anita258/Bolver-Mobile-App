// ignore_for_file: unrelated_type_equality_checks

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/auth/signin_controller.dart';
import 'package:bolver/view/auth/password_recovery_screen.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final signinController = Get.put(SigninController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          behavior: HitTestBehavior.translucent,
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
        title: Text(
          'password_recovery',
          style: AppTextstyle.semiBold.copyWith(
            fontSize: 24,
          ),
          textDirection:
              Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        ).tr(),
      ),
      body: Padding(
        padding:
            const EdgeInsets.only(left: 16, right: 16, bottom: 30, top: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Text(
                'restore_password',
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
            const SizedBox(height: 50),
            Obx(
              () => CommonButton(
                title: 'email',
                ontap: () {
                  signinController.isEmail.value = 1;
                  Get.to(
                    const PasswordRecoveryScreen(
                      isEmail: true,
                    ),
                    transition: Transition.fadeIn,
                  );
                },
                bgColor: signinController.isEmail.value == 1
                    ? AppColors.blackColor
                    : Colors.transparent,
                textColor: signinController.isEmail.value == 1
                    ? AppColors.whiteColor
                    : AppColors.blackColor,
              ),
            ),
            const SizedBox(height: 20),
            CommonButton(
              title: 'sms',
              ontap: () {
                signinController.isEmail.value = 2;
                Get.to(
                  const PasswordRecoveryScreen(
                    isEmail: false,
                  ),
                  transition: Transition.fadeIn,
                );
              },
              bgColor: signinController.isEmail.value == 2
                  ? AppColors.blackColor
                  : Colors.transparent,
              textColor: signinController.isEmail.value == 2
                  ? AppColors.whiteColor
                  : AppColors.blackColor,
            )
          ],
        ),
      ),
    );
  }
}
