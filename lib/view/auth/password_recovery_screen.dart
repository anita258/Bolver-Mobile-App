// ignore_for_file: unrelated_type_equality_checks

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/auth/signin_controller.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import 'package:get/get.dart';

class PasswordRecoveryScreen extends StatefulWidget {
  final bool isEmail;
  const PasswordRecoveryScreen({super.key, required this.isEmail});

  @override
  State<PasswordRecoveryScreen> createState() => _PasswordRecoveryScreenState();
}

class _PasswordRecoveryScreenState extends State<PasswordRecoveryScreen> {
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
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  widget.isEmail == true
                      ? 'email_verification'
                      : 'number_verification',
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
              widget.isEmail == true
                  ? CommonTextfield(
                      keyboardType: TextInputType.emailAddress,
                      title: 'email',
                      hintText: 'enter_address',
                      controller: signinController.forgotEmailController.value,
                      isShow: false,
                      needValidation: true,
                      isEmailValidator: true,
                      validationMessage: "Email",
                    )
                  : CommonTextfield(
                      isPhoneNumberValidator: true,
                      needValidation: true,
                      validationMessage: 'phone_number',
                      keyboardType: TextInputType.number,
                      title: 'phone_number',
                      hintText: "+44",
                      controller: signinController.forgotNumberController.value,
                      isShow: false,
                      prefix: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: SizedBox(
                          width: 80,
                          child: Row(
                            children: [
                              Expanded(
                                child: CountryCodePicker(
                                  onChanged: (v) {
                                    debugPrint("v==========$v");
                                  },
                                  hideMainText: true,
                                  margin: EdgeInsets.zero,
                                  showFlag: true,
                                  initialSelection: 'AR',
                                  padding: EdgeInsets.zero,
                                  showCountryOnly: true,
                                  showOnlyCountryWhenClosed: false,
                                ),
                              ),
                              Container(
                                height: 50,
                                width: 1,
                                color: AppColors.blackColor,
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
              const SizedBox(height: 40),
              CommonButton(
                title: widget.isEmail ? 'send_code' : 'send_sms',
                ontap: () async {
                  if (_formKey.currentState!.validate()) {
                    await signinController
                        .sendOtp(widget.isEmail ? 'email' : 'phone');
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
