// ignore_for_file: library_private_types_in_public_api, unrelated_type_equality_checks
import 'dart:ui' as ui;

import 'package:bolver/controller/address/edit_address_controller.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_textfield.dart';

import '../../widgets/common_dialog.dart';

class EditAddressDetailsScreen extends StatefulWidget {
  final bool editAddressBook;
  final dynamic item;

  const EditAddressDetailsScreen({
    super.key,
    this.editAddressBook = false,
    this.item,
  });

  @override
  _EditAddressDetailsScreenState createState() =>
      _EditAddressDetailsScreenState();
}

class _EditAddressDetailsScreenState extends State<EditAddressDetailsScreen> {
  final editAddressController = Get.put(EditAddressController());
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.editAddressBook) {
      editAddressData();
    } else {
      debugPrint("Add Data Mode Selected");
    }
  }

  void editAddressData() {
    editAddressController.fullNameController.value.text =
        widget.item["contact_person_name"] ?? "";
    editAddressController.emailController.value.text =
        widget.item["email"] ?? "";
    editAddressController.phoneController.value.text =
        widget.item["phone"] ?? "";
    editAddressController.streetNoController.value.text =
        widget.item["street"] ?? "";
    editAddressController.apartmentNoController.value.text =
        widget.item["house"] ?? "";
    editAddressController.addressController.value.text =
        widget.item["address"] ?? "";
    editAddressController.cityController.value.text = widget.item["city"] ?? "";
    editAddressController.countryController.value.text =
        widget.item["country"] ?? "";
    editAddressController.zipCodeController.value.text =
        widget.item["zip"] ?? "";
    editAddressController.selectedAddressType.value =
        widget.item["address_type"] ?? "";
    debugPrint("Edit Mode Selected");
    debugPrint(
        "Full Name===>${editAddressController.fullNameController.value.text}");
    debugPrint(
        "selected Address Type===>${editAddressController.selectedAddressType.value}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.editAddressBook ? 'edit_addresss' : 'new_address',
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
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          widget.editAddressBook ? 'edit_desc' : 'add_desc',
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
                      const SizedBox(height: 20),
                      CommonTextfield(
                        title: 'full_name',
                        hintText: tr('full_name'),
                        controller:
                            editAddressController.fullNameController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr('full_name'),
                      ),
                      const SizedBox(height: 16),
                      CommonTextfield(
                        title: 'email',
                        hintText: tr('enter_email'),
                        controller: editAddressController.emailController.value,
                        isShow: false,
                        needValidation: true,
                        isEmailValidator: true,
                        validationMessage: tr('email'),
                      ),
                      const SizedBox(height: 16),
                      CommonTextfield(
                        title: 'phone_number',
                        hintText: tr('enter_number'),
                        controller: editAddressController.phoneController.value,
                        isShow: false,
                        needValidation: true,
                        isPhoneNumberValidator: true,
                        validationMessage: tr("phone_number"),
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
                              title: 'street_number',
                              hintText: tr('street_number'),
                              controller:
                                  editAddressController.streetNoController.value,
                              isShow: false,
                              needValidation: true,
                              validationMessage: tr('street_number'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: CommonTextfield(
                              title: 'apartment_number',
                              hintText: tr('apartment_number'),
                              controller: editAddressController
                                  .apartmentNoController.value,
                              isShow: false,
                              needValidation: true,
                              validationMessage: tr('apartment_number'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      CommonTextfield(
                        title: 'full_address',
                        hintText: tr('enter_address'),
                        controller: editAddressController.addressController.value,
                        isShow: false,
                        needValidation: true,
                        keyboardType: TextInputType.multiline,
                        validationMessage: tr("address"),
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 5),
                            child: Text(
                              'address_type',
                              style: AppTextstyle.bold.copyWith(fontSize: 16),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ).tr(),
                          ),
                          Obx(
                            () => DropdownButtonFormField<String>(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: AppColors.lightBlackColor,
                                  ),
                                ),
                              ),
                              hint: Text(
                                "Select Address Type",
                                style: AppTextstyle.regular.copyWith(
                                  fontSize: 14,

                                  /// TODO : 21-02-25 my add code remove
                                  color: AppColors.blackColor.withOpacity(0.25),
                                  // color: AppColors.blackColor.withValues(alpha: 0.25),
                                ),
                              ),
                              value: (['home', 'office', 'apartment', 'other']
                                      .contains(editAddressController
                                          .selectedAddressType.value))
                                  ? editAddressController
                                      .selectedAddressType.value
                                  : null, // Ensure only valid values are used
                              items: ['home', 'office', 'apartment', 'other']
                                  .map((type) => DropdownMenuItem(
                                        value: type,
                                        child: Text(
                                            tr(type)), // Translate for display
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  editAddressController
                                      .selectedAddressType.value = value;
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CommonTextfield(
                        title: 'city',
                        hintText: tr('enter_your_city_name'),
                        controller: editAddressController.cityController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr("city"),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CommonTextfield(
                        title: 'country',
                        hintText: tr('enter_your_country_name'),
                        controller: editAddressController.countryController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr("country"),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CommonTextfield(
                        title: 'zip_code',
                        hintText: tr('enter_zip'),
                        controller: editAddressController.zipCodeController.value,
                        isShow: false,
                        needValidation: true,
                        validationMessage: tr("zip_code"),
                      ),
                      const SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
              CommonButton(
                title: "save_change",
                bgColor: Colors.black,
                textColor: AppColors.whiteColor,
                textSize: 16,
                ontap: () {
                  debugPrint('Save Changes tapped!');
                  if (_formKey.currentState!.validate()) {
                  if (widget.editAddressBook) {
                    debugPrint('Editing Existing Address'); // Edit Mode
                    editAddressController.upDateBillingAddress();
                  } else {
                    Get.dialog(
                      AlertDialog(
                        contentPadding: EdgeInsets.zero,
                        content: CommonDialog(
                          titleText: 'congratulations',
                          descriptionText: 'address_added_success',
                          onTap: () {
                            Get.back();
                            debugPrint('Adding New Address');
                            editAddressController.addBillingAddress();
                          },
                        ),
                      ),
                    );
                  }
                }},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
