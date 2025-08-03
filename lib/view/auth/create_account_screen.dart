import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/auth/signup_controller.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final signupController = Get.put(SignUpController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: MediaQuery.of(context).padding.top + 30),
                children: [
                  Column(
                    children: [
                      Text(
                        'create_your_account',
                        style: AppTextstyle.semiBold.copyWith(
                          fontSize: 24,
                        ),
                      ).tr(),
                      const SizedBox(height: 5),
                      Text(
                        'enter_detail_account',
                        style: AppTextstyle.regular.copyWith(
                          fontSize: 14,
                          /// TODO : 21-02-25 my add code remove
                          color: AppColors.grayColor.withOpacity(0.7),
                          // color: AppColors.grayColor.withValues(alpha: 0.7),
                        ),
                      ).tr(),
                      const SizedBox(height: 30),
                      CommonTextfield(
                        title: 'first_name',
                        hintText: tr("enter_first"),
                        controller: signupController.firstNameController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr('first_name'),
                      ),
                      const SizedBox(height: 20),
                      CommonTextfield(
                        title: 'last_name',
                        hintText: tr('enter_last'),
                        controller: signupController.lastnameController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr('last_name'),
                      ),
                      const SizedBox(height: 20),
                      CommonTextfield(
                        keyboardType: TextInputType.emailAddress,
                        title: 'email',
                        hintText: tr('enter_address'),
                        controller: signupController.emailController.value,
                        isShow: false,
                        needValidation: true,
                        isEmailValidator: true,
                        validationMessage: tr('email'),
                      ),
                      const SizedBox(height: 20),
                      CommonTextfield(
                        // isPhoneNumberValidator: true,
                        needValidation: true,
                        validationMessage: tr("phone_number"),
                        keyboardType: TextInputType.number,
                        title: 'phone_number',
                        hintText: tr("+44"),
                        controller: signupController.numberController.value,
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
                                      signupController.countryCode.value = "$v";
                                    },
                                    hideMainText: true,
                                    margin: EdgeInsets.zero,
                                    showFlag: true,
                                    initialSelection: 'SA',
                                    padding: EdgeInsets.zero,
                                    showCountryOnly: false,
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
                      const SizedBox(height: 20),
                      Obx(
                        () => CommonTextfield(
                          isPasswordValidator: true,
                          needValidation: true,
                          validationMessage: tr('password'),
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
                              color: signupController
                                      .passwordController.value.text.isNotEmpty
                                  ? AppColors.blackColor
                              /// TODO : 21-02-25 my add code remove
                                  : AppColors.blackColor.withOpacity( 0.25),
                                  // : AppColors.blackColor.withValues(alpha: 0.25),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Obx(
                        () => CommonTextfield(
                          needValidation: true,
                          validationMessage: tr('confirm_password'),
                          keyboardType: TextInputType.visiblePassword,
                          title: 'confirm_password',
                          hintText: tr('enter_password'),
                          controller:
                              signupController.confirmPasswordController.value,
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
                              color: signupController.confirmPasswordController
                                      .value.text.isNotEmpty
                                  ? AppColors.blackColor
                              /// TODO : 21-02-25 my add code remove
                                  : AppColors.blackColor.withOpacity(0.25),
                                  // : AppColors.blackColor.withValues(alpha: 0.25),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            'signing_term',
                            style: AppTextstyle.regular.copyWith(
                              // color: AppColors.blackColor.withOpacity(0.25),
                              color: AppColors.lightBlackColor,
                              fontSize: 13,
                            ),
                          ).tr(),
                          Text(
                            'privacy_policy',
                            style: AppTextstyle.regular.copyWith(
                              color: AppColors.pinkColor,
                              fontSize: 13,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.pinkColor,
                              decorationThickness: 2.0,
                            ),
                          ).tr(),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'and',
                            style: AppTextstyle.regular.copyWith(
                              // color: AppColors.blackColor.withOpacity(0.25),
                              color: AppColors.lightBlackColor,
                              fontSize: 14,
                            ),
                          ).tr(),
                          Text(
                            'cookies',
                            style: AppTextstyle.regular.copyWith(
                              color: AppColors.pinkColor,
                              fontSize: 13,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.pinkColor,
                              decorationThickness: 2.0,
                            ),
                          ).tr(),
                        ],
                      ),
                      const SizedBox(height: 50),
                    ],
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
              child: CommonButton(
                title: 'create_account',
                ontap: () async {
                  if (_formKey.currentState!.validate()) {
                    await signupController.signup();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
