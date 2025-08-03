import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/app_colors.dart';
import '../../config/app_constants.dart';
import '../../utils/rest_service.dart';
import '../../widgets/common_toast.dart';
import '../../widgets/loading_dialog.dart';

class EditAddressController extends GetxController {
  // final fullNameController1 = TextEditingController(text: 'Anamda' ' ' 'Victor').obs;
  // final emailController1 = TextEditingController(text: 'amandavistor@bolver.com').obs;
  // final phoneController1 = TextEditingController(text: '+44 662 6536 625').obs;
  // final streetNoController1 = TextEditingController(text: '101').obs;
  // final apartmentNoController1 = TextEditingController(text: '221B').obs;
  // final addressController1 = TextEditingController(text: 'Marlin Street 101/221B, Middlesbrough TS1-TS9, United Kingdom.').obs;
  // final cityController1 = TextEditingController(text: 'YorkShire').obs;
  // final countryController1 = TextEditingController(text: 'United Kingdom').obs;
  // final zipCodeController1 = TextEditingController(text: '00000').obs;
  // var selectedAddressType1 = ''.obs;

  final fullNameController = TextEditingController().obs;
  final emailController = TextEditingController().obs;
  final phoneController = TextEditingController().obs;
  final streetNoController = TextEditingController().obs;
  final apartmentNoController = TextEditingController().obs;
  final addressController = TextEditingController().obs;
  final cityController = TextEditingController().obs;
  final countryController = TextEditingController().obs;
  final zipCodeController = TextEditingController().obs;
  var selectedAddressType = 'home'.obs;

  addBillingAddress() async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.addBillingAddress}",
        body: {
          'contact_person_name': fullNameController.value.text,
          'email': emailController.value.text,
          'address_type': selectedAddressType.value,
          'address': addressController.value.text,
          'street': streetNoController.value.text,
          'house': apartmentNoController.value.text,
          "city": cityController.value.text,
          "zip": zipCodeController.value.text,
          "country": countryController.value.text,
          "phone": phoneController.value.text,
          "is_billing": "1"
        },
      );
      debugPrint("Response=========$data");
      hideLoadingDialog();
      // var response = jsonDecode(data);
      // if (response['errors'] == null) {
      //   showToast(message: tr("${response['message']}"), color: AppColors.greenColor);
      //   Get.back();
      // } else {
      //   showToast(
      //       message: "${response['errors']['message']}",
      //       color: AppColors.redColor);
      // }
      if (data is Map<String, dynamic>) {
        if (data['errors'] == null) {
          showToast(
            message: tr("${data['message']}"),
            color: AppColors.greenColor,
          );
          Get.back();
        } else {
          showToast(
            message: "${data['errors']['message']}",
            color: AppColors.redColor,
          );
        }
      } else {
        showToast(
          message: tr("Invalid response format"),
          color: AppColors.redColor,
        );
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  upDateBillingAddress() async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.upDateBillingAddress}",
        body: {
          'contact_person_name': fullNameController.value.text,
          'email': emailController.value.text,
          'address_type': selectedAddressType.value,
          'address': addressController.value.text,
          "city": cityController.value.text,
          "zip": zipCodeController.value.text,
          "country": countryController.value.text,
          "phone": phoneController.value.text,
        },
      );

      debugPrint("Response=========$data");
      hideLoadingDialog();
      // Ensure `data` is a Map before using it
      if (data is Map<String, dynamic>) {
        if (data['errors'] == null) {
          showToast(
            message: tr("${data['message']}"),
            color: AppColors.greenColor,
          );
          Get.back();
        } else {
          showToast(
            message: "${data['errors']['message']}",
            color: AppColors.redColor,
          );
        }
      } else {
        showToast(
          message: tr("Invalid response format"),
          color: AppColors.redColor,
        );
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(
        message: tr("something_went_wrong"),
        color: AppColors.redColor,
      );
      debugPrint("Exception is=======$e");
    }
  }
}
