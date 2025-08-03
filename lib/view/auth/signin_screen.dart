// ignore_for_file: unrelated_type_equality_checks

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/auth/signin_controller.dart';
import 'package:bolver/view/auth/forgot_password_screen.dart';
import 'package:bolver/view/auth/signup_screen.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final signinController = Get.put(SigninController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
            left: 16, right: 16, top: MediaQuery.of(context).padding.top + 30),
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                Text(
                  'login_bolver',
                  style: AppTextstyle.semiBold.copyWith(
                    fontSize: 24,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
                const SizedBox(height: 5),
                Text(
                  'login_feature',
                  style: AppTextstyle.regular.copyWith(
                    /// TODO : 21-02-25 my add code remove
                    color: AppColors.grayColor.withOpacity(.7),
                    // color: AppColors.grayColor.withValues(alpha: .7),
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
                Padding(
                  padding: const EdgeInsets.only(top: 30, bottom: 20),
                  child: CommonTextfield(
                    keyboardType: TextInputType.emailAddress,
                    validationMessage: tr('email_number'),
                    needValidation: true,
                    isEmailValidator: true,
                    title: 'email_number',
                    hintText: tr('enter_email_number'),
                    controller: signinController.emailController.value,
                    isShow: false,
                  ),
                ),
                Obx(
                  () => CommonTextfield(
                    keyboardType: TextInputType.visiblePassword,
                    title: 'password',
                    hintText: tr('enter_password'),
                    needValidation: false,
                    isPasswordValidator: true,
                    validationMessage: 'Password',
                    controller: signinController.passwordController.value,
                    isShow: signinController.isShow.value,
                    onChange: (v) {},
                    suffix: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        signinController.isShow.value =
                            !signinController.isShow.value;
                      },
                      child: Icon(
                        signinController.isShow.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: signinController
                                .passwordController.value.text.isNotEmpty
                            ? AppColors.blackColor

                            /// TODO : 21-02-25 my add code remove
                            : AppColors.blackColor.withOpacity(.25),
                        // : AppColors.blackColor.withValues(alpha: .25),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    Get.to(
                      const ForgotPasswordScreen(),
                      transition: Transition.fadeIn,
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'forgot_password',
                          style: AppTextstyle.regular.copyWith(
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
                ),
                CommonButton(
                  title: 'login',
                  ontap: () async {
                    if (_formKey.currentState!.validate()) {
                      await signinController.signin();
                    }
                  },
                ),
                // const CommonOr(),
                // SocialButton(
                //   title: 'login_google',
                //   bgColor: Colors.transparent,
                //   textColor: AppColors.grayColor,
                //   borderColor: AppColors.blackColor,
                //   icon: AppImages.google,
                //   ontap: () {},
                // ),
                // const SizedBox(height: 15),
                // SocialButton(
                //   title: "login_apple",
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
                const SizedBox(height: 30),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    Get.off(
                      const SignUpScreen(),
                      transition: Transition.fadeIn,
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'dont_account',
                        style: AppTextstyle.regular.copyWith(
                          /// TODO : 21-02-25 my add code remove
                          color: AppColors.grayColor.withOpacity(.7),
                          // color: AppColors.grayColor.withValues(alpha: .7),
                          fontSize: 14,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ).tr(),
                      Text(
                        'signup',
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
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
