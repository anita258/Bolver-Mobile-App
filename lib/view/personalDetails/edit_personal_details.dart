// ignore_for_file: library_private_types_in_public_api

import 'package:bolver/config/app_images.dart';
import 'package:bolver/controller/account/account_controller.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'dart:ui' as ui;

class EditPersonalDetailsScreen extends StatefulWidget {
  const EditPersonalDetailsScreen({super.key});

  @override
  _EditPersonalDetailsScreenState createState() =>
      _EditPersonalDetailsScreenState();
}

class _EditPersonalDetailsScreenState extends State<EditPersonalDetailsScreen> {
  final accountController = Get.put(AccountController());

  @override
  void initState() {
    super.initState();
    if (Get.arguments != null) {
      accountController.updatePersonalDetails(Get.arguments);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'person_detail',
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
              const SizedBox(height: 50),
              Row(
                children: [
                  Expanded(
                    child: CommonTextfield(
                      title: 'first_name',
                      hintText: tr('enter_first'),
                      controller: accountController.firstNameController.value,
                      isShow: false,
                      needValidation: true,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CommonTextfield(
                      title: 'last_name',
                      hintText: tr('enter_last'),
                      controller: accountController.lastNameController.value,
                      isShow: false,
                      needValidation: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CommonTextfield(
                title: 'email',
                hintText: tr('enter_address'),
                controller: accountController.emailController.value,
                isShow: false,
                needValidation: true,
                isEmailValidator: true,
              ),
              const SizedBox(height: 16),
              CommonTextfield(
                title: 'phone_number',
                hintText: tr('enter_number'),
                controller: accountController.phoneController.value,
                isShow: false,
                needValidation: true,
                isPhoneNumberValidator: true,
                prefix: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: SizedBox(
                    width: 80,
                    child: Row(
                      children: [
                        Expanded(
                          child: CountryCodePicker(
                            onChanged: (v) {},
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
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CommonTextfield(
                      title: 'dob',
                      hintText: tr("enter_date"),
                      controller: accountController.dobController.value,
                      isShow: false,
                      suffix: GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () async {
                          DateTime? selectedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );

                          String formattedDate =
                              DateFormat('dd-MM-yyyy').format(selectedDate!);

                          accountController.dobController.value.text =
                              formattedDate;
                        },
                        child: Image.asset(
                          AppImages.calendar,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CommonTextfield(
                      title: 'gender',
                      hintText: tr('enter_gender'),
                      controller: accountController.genderController.value,
                      isShow: false,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // CommonTextfield(
              //   title: 'address',
              //   hintText: tr('enter_address_text'),
              //   controller: accountController.addressController.value,
              //   isShow: false,
              //   needValidation: true,
              //   keyboardType: TextInputType.multiline,
              // ),
              const SizedBox(height: 16),
              CommonTextfield(
                title: 'House No.',
                hintText: 'Enter house number',
                controller: accountController.houseNumberController.value,
                isShow: false,
                needValidation: true,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 16),
              CommonTextfield(
                title: 'Street address',
                hintText: 'Enter street address',
                controller: accountController.streetAddressController.value,
                isShow: false,
                needValidation: true,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 16),
              CommonTextfield(
                title: 'City',
                hintText: 'Enter city',
                controller: accountController.cityController.value,
                isShow: false,
                needValidation: true,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 16),
              CommonTextfield(
                title: 'Country',
                hintText: 'Enter country',
                controller: accountController.countryController.value,
                isShow: false,
                needValidation: true,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 16),
              CommonTextfield(
                title: 'Zip Code',
                hintText: 'Enter zip code',
                controller: accountController.zipCodeController.value,
                isShow: false,
                needValidation: true,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 32),
              Center(
                child: CommonButton(
                  title: "save_change",
                  bgColor: Colors.black,
                  textColor: AppColors.whiteColor,
                  textSize: 16,
                  ontap: () {
                    debugPrint('Save Changes tapped!');
                    // Get.to((), transition: Transition.fadeIn,);
                    Get.to(
                      (accountController.updateProfile()),
                      transition: Transition.fadeIn,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
