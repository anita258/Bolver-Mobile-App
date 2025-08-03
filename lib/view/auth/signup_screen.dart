import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/view/auth/create_account_screen.dart';
import 'package:bolver/view/auth/signin_screen.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.only(
            left: 16, right: 16, top: MediaQuery.of(context).padding.top + 30),
        child: Column(
          children: [
            Text(
              'signup_bolver',
              style: AppTextstyle.semiBold.copyWith(
                fontSize: 24,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ).tr(),
            const SizedBox(height: 5),
            Text(
              'signup_experience',
              style: AppTextstyle.regular.copyWith(
                /// TODO : 21-02-25 my add code remove
                color: AppColors.grayColor.withOpacity(.7),
                // color: AppColors.grayColor.withValues(alpha: .7),
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ).tr(),
            const SizedBox(height: 50),
            // CommonButton(
            //   title: 'login_google',
            //   bgColor: Colors.transparent,
            //   textColor: AppColors.grayColor,
            //   borderColor: AppColors.blackColor,
            //   icon: AppImages.google,
            //   ontap: () {},
            // ),
            // const SizedBox(height: 15),
            // SocialButton(
            //   title: 'login_apple',
            //   bgColor: Colors.transparent,
            //   textColor: AppColors.grayColor,
            //   borderColor: AppColors.blackColor,
            //   icon: AppImages.apple,
            //   ontap: () {},
            // ),
            // const SizedBox(height: 15),
            // SocialButton(
            //   title: 'login_facebook',
            //   bgColor: Colors.transparent,
            //   textColor: AppColors.grayColor,
            //   borderColor: AppColors.blackColor,
            //   icon: AppImages.facebook,
            //   ontap: () {},
            // ),
            // const CommonOr(),
            CommonButton(
              title: "Create an Account",
              ontap: () {
                Get.off(
                  const CreateAccountScreen(),
                  transition: Transition.fadeIn,
                );
              },
            ),
            const Spacer(),
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                Get.off(
                  const SigninScreen(),
                  transition: Transition.fadeIn,
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: AppTextstyle.regular.copyWith(
                      /// TODO : 21-02-25 my add code remove
                      color: AppColors.grayColor.withOpacity(0.7),
                      // color: AppColors.grayColor.withValues(alpha: .7),
                      fontSize: 14,
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ),
                  Text(
                    "Log In",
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
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
