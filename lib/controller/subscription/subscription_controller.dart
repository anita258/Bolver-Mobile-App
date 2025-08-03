import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:bolver/widgets/common_toast.dart';
import 'package:bolver/widgets/loading_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../config/app_colors.dart';

class SubscriptionController extends GetxController {
  RxBool isSubscription = false.obs;
  final emailController = TextEditingController().obs;

  customerSubscription() async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.customerSubscription}",
        body: {
          "subscription_email": emailController.value.text,
          "lang": Get.locale == 'ar' ? "ar" : "en",
          'type': 'popup',
        },
      );
      debugPrint("Response=========$data");

      hideLoadingDialog();
      if (data['errors'] == null) {
        Get.back();
      } else {
        Get.back();
        showToast(
            message: "${data['errors']['subscription_email'][0]}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }
}
