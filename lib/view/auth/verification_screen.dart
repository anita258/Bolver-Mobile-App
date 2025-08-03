// ignore_for_file: body_might_complete_normally_nullable

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/auth/signin_controller.dart';
import 'package:bolver/controller/auth/signup_controller.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_toast.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

import 'package:pinput/pinput.dart';

class VerificationScreen extends StatefulWidget {
  final bool isForgot;
  final bool isEmail;
  final String value;
  const VerificationScreen(
      {super.key,
      required this.isForgot,
      required this.isEmail,
      required this.value});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final signinController = Get.put(SigninController());
  final signupController = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 60,
      height: 60,
      textStyle: AppTextstyle.bold.copyWith(
        fontSize: 24,
        color: AppColors.whiteColor,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.otpGrayColor.withOpacity(0.5),
        ),
        shape: BoxShape.circle,
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      shape: BoxShape.circle,
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.otpGrayColor,
          AppColors.grayColor,
        ],
      ),
    );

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
          widget.isForgot ? 'enter_code' : 'otp_verification',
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
          children: [
            Text(
              'enter_verification',
              style: AppTextstyle.regular.copyWith(
                /// TODO : 21-02-25 my add code remove
                color: AppColors.grayColor.withOpacity(0.7),
                // color: AppColors.grayColor.withValues(alpha: 0.7),
                fontSize: 14,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ).tr(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.isEmail ? "on your email " : 'on_number',
                  style: AppTextstyle.regular.copyWith(
                    /// TODO : 21-02-25 my add code remove
                    color: AppColors.grayColor.withOpacity(0.7),
                    // color: AppColors.grayColor.withValues(alpha: 0.7),
                    fontSize: 14,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
                Text(
                  widget.value,
                  style: AppTextstyle.regular.copyWith(
                    color: AppColors.blackColor,
                    fontSize: 14,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 50, bottom: 30),
              child: Pinput(
                controller: signinController.otpController.value,
                length: 6,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                submittedPinTheme: focusedPinTheme,
                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                showCursor: true,
                onCompleted: (pin) => debugPrint(pin),
                validator: (v) {
                  if (signinController.otpController.value.text.length < 6) {
                    showToast(
                      message: "Please enter OTP",
                      color: AppColors.redColor,
                    );
                  }
                },
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () async {
                if (widget.isForgot) {
                  await signinController
                      .sendOtp(widget.isEmail ? "email" : "phone");
                } else {
                  await signupController.checkPhone(true);
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'email_received',
                    style: AppTextstyle.regular.copyWith(
                      /// TODO : 21-02-25 my add code remove
                      color: AppColors.grayColor.withOpacity(0.7),
                      // color: AppColors.grayColor.withValues(alpha: 0.7),
                      fontSize: 14,
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ).tr(),
                  Text(
                    'resend_code',
                    style: AppTextstyle.semiBold.copyWith(
                      color: AppColors.pinkColor,
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.pinkColor,
                      decorationThickness: 2.0,
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ).tr(),
                ],
              ),
            ),
            const SizedBox(height: 50),
            CommonButton(
              title: 'continue',
              ontap: () async {
                if (widget.isForgot) {
                  await signinController
                      .verifyToken(widget.isEmail ? "email" : "phone");
                } else {
                  await signupController
                      .verifyOtp(signinController.otpController.value.text);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
