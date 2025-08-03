import 'dart:convert';

import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:bolver/widgets/loading_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../config/app_colors.dart';
import '../../widgets/common_toast.dart';

class ContactUsController extends GetxController {
  final firstNameController = TextEditingController().obs;
  final lastnameController = TextEditingController().obs;
  final emailController = TextEditingController().obs;
  final numberController = TextEditingController().obs;
  final subjectController = TextEditingController().obs;
  final messageController = TextEditingController().obs;

  RxString countryCode = "+966".obs;
  RxBool isSignMe = false.obs;



  contactUs() async {
    try {
      showLoadingDialog();
      var data = await RestServices.postDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.contactUs}",
        body: {
          "fname": firstNameController.value.text,
          "lname": lastnameController.value.text,
          "email": emailController.value.text,
          "mobile_number": "${countryCode.value}${numberController.value.text}",
          "subject": subjectController.value.text,
          "message": messageController.value.text,
          // "subscribeEmail": false
          "subscribeEmail": isSignMe.value.toString(),
        },
      );

      debugPrint("Response=========$data");
      hideLoadingDialog();
      // Ensure `data` is a valid JSON string before decoding
      Map<String, dynamic> response = jsonDecode(data);
      if (response['errors'] == null) {
        showToast(
          message: tr("${response['message']}"),
          color: AppColors.greenColor,
        );
        clearControllers();
        Get.back();
      } else {
        showToast(
          message: "${response['errors']['message']}",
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

  void clearControllers() {
    firstNameController.value.clear();
    lastnameController.value.clear();
    emailController.value.clear();
    numberController.value.clear();
    subjectController.value.clear();
    messageController.value.clear();
    isSignMe.value = false; // Reset checkbox state
  }

}