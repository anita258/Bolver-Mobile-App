import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/contactUs/contact_us_controller.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;
import '../../widgets/common_button.dart';
import '../../widgets/common_textfield.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final contactUsController = Get.put(ContactUsController());
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar("contact_us"),
      body: Form(
        key: _formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          // padding: EdgeInsets.only(left: 16, right: 16, top: MediaQuery.of(context).padding.top + 5),
          children: [
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: MediaQuery.of(context).padding.top + 5),
                  child: Column(
                    children: [
                      CommonTextfield(
                        title: 'first_name',
                        hintText: tr("enter_first"),
                        controller:
                            contactUsController.firstNameController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr('first_name'),
                      ),
                      const SizedBox(height: 20),
                      CommonTextfield(
                        title: 'last_name',
                        hintText: tr('enter_last'),
                        controller:
                            contactUsController.lastnameController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr('last_name'),
                      ),
                      const SizedBox(height: 20),
                      CommonTextfield(
                        keyboardType: TextInputType.emailAddress,
                        title: 'email_address',
                        hintText: tr('enter_address'),
                        controller: contactUsController.emailController.value,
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
                        controller: contactUsController.numberController.value,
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
                                      contactUsController.countryCode.value =
                                          "$v";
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
                      CommonTextfield(
                        title: 'subject',
                        hintText: tr('subject'),
                        controller: contactUsController.subjectController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr('field_required'),
                      ),
                      const SizedBox(height: 20),
                      CommonTextfield(
                        title: 'your_message',
                        hintText: tr('write_your_message'),
                        controller: contactUsController.messageController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr('field_required'),
                        keyboardType: TextInputType.multiline,
                        maxLines: 4,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.only(left: 5, right: 16),
                  child: Row(
                    children: [
                      Checkbox(
                        value: contactUsController.isSignMe.value,
                        activeColor: Colors.blueAccent,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        onChanged: (bool? value) {
                          setState(() {
                            contactUsController.isSignMe.value =
                                !contactUsController.isSignMe.value;
                          });
                        },
                      ),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(color: Colors.black, fontSize: 16),
                          children: [
                            TextSpan(
                              text: tr("yes_sign_me_up_for"),
                              style: AppTextstyle.regular.copyWith(
                                fontSize: 16,
                                color: AppColors.lightBlackColor
                              ),
                            ),
                            TextSpan(
                              text: tr("emails"),
                                style: AppTextstyle.semiBold.copyWith(
                                    fontSize: 16,
                                    color: AppColors.lightBlackColor
                                ),
                            ),
                          ],
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
                  child: CommonButton(
                    title: 'send',
                    ontap: () async {
                      if (_formKey.currentState!.validate()) {
                        await contactUsController.contactUs();
                        debugPrint("isSignMe====>${contactUsController.isSignMe.value}");
                      }
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
