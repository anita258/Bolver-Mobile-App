// ignore_for_file: deprecated_member_use, unrelated_type_equality_checks

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/auth/signin_controller.dart';
import 'package:bolver/controller/auth/signup_controller.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_dialog.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:bolver/widgets/common_toast.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class PasswordResetScreen extends StatefulWidget {
  final bool isEmail;
  const PasswordResetScreen({super.key, required this.isEmail});

  @override
  State<PasswordResetScreen> createState() => _PasswordResetScreenState();
}

class _PasswordResetScreenState extends State<PasswordResetScreen> {
  final signupController = Get.put(SignUpController());
  final signinController = Get.put(SigninController());
  final _formKey = GlobalKey<FormState>();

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
          'reset_password',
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
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  'set_account',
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
                () => CommonTextfield(
                  isPasswordValidator: true,
                  needValidation: true,
                  validationMessage: 'password',
                  keyboardType: TextInputType.visiblePassword,
                  title: 'password',
                  hintText: tr('enter_password'),
                  controller: signupController.passwordController.value,
                  isShow: signupController.isShow.value,
                  onChange: (v) {},
                  suffix: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      signupController.isShow.value =
                          !signupController.isShow.value;
                    },
                    child: Icon(
                      signupController.isShow.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: signupController.passwordController.value.text.isNotEmpty
                          ? AppColors.blackColor
                      /// TODO : 21-02-25 my add code remove
                          : AppColors.blackColor.withOpacity(0.25),
                          // : AppColors.blackColor.withValues(alpha: 0.25),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Obx(
                () => CommonTextfield(
                  needValidation: true,
                  validationMessage: 'confirm_password',
                  keyboardType: TextInputType.visiblePassword,
                  title: 'confirm_password',
                  hintText: tr('enter_password'),
                  controller: signupController.confirmPasswordController.value,
                  isShow: signupController.isShowConfirm.value,
                  onChange: (v) {},
                  suffix: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      signupController.isShowConfirm.value =
                          !signupController.isShowConfirm.value;
                    },
                    child: Icon(
                      signupController.isShowConfirm.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: signupController
                              .confirmPasswordController.value.text.isNotEmpty
                          ? AppColors.blackColor
                      /// TODO : 21-02-25 my add code remove
                          : AppColors.blackColor.withOpacity(0.25),
                          // : AppColors.blackColor.withValues(alpha: 0.25),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              CommonButton(
                title: 'continue',
                ontap: () {
                  Get.dialog(
                    AlertDialog(
                      contentPadding: EdgeInsets.zero,
                      content: CommonDialog(
                        titleText: 'changes_save',
                        descriptionText: 'use_password',
                        onTap: () async {
                          Get.back();
                          if (_formKey.currentState!.validate()) {
                            if (signupController
                                    .passwordController.value.text !=
                                signupController
                                    .confirmPasswordController.value.text) {
                              showToast(
                                message: "Password & cofirm password ot match",
                                color: AppColors.redColor,
                              );
                            } else {
                              await signinController.resetPassword(
                                widget.isEmail ? 'email' : 'phone',
                                signupController.passwordController.value.text,
                                signupController
                                    .confirmPasswordController.value.text,
                              );
                            }
                          }
                        },
                      ),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
