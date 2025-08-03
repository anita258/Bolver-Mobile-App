import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/main.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:bolver/view/auth/verification_screen.dart';
import 'package:bolver/view/bottom_bar.dart';
import 'package:bolver/widgets/common_dialog.dart';
import 'package:bolver/widgets/common_toast.dart';
import 'package:bolver/widgets/loading_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  final confirmPasswordController = TextEditingController().obs;
  final numberController = TextEditingController().obs;
  final firstNameController = TextEditingController().obs;
  final lastnameController = TextEditingController().obs;

  RxString countryCode = "+966".obs;

  RxBool isShow = true.obs;
  RxBool isShowConfirm = true.obs;

  signup() async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.register}",
        body: {
          'f_name': firstNameController.value.text,
          'l_name': lastnameController.value.text,
          'email': emailController.value.text,
          'phone': "${countryCode.value}${numberController.value.text}",
          'password': passwordController.value.text,
        },
      );
      debugPrint("Response=========$data");
      hideLoadingDialog();

      // debugPrint("test???${response}");
      if (data['errors'] == null) {
        storage!.write("token", data['temporary_token']);

        // showToast(message: tr("account_created"), color: AppColors.greenColor);
        await checkPhone(false);
      } else {
        showToast(
            message: "${data['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  checkPhone(bool isResend) async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.checkPhone}",
        body: {
          'phone': "${countryCode.value}${numberController.value.text}",
        },
      );
      debugPrint("Response=========$data");
      hideLoadingDialog();

      if (data['errors'] == null) {
        debugPrint("date======$data");
        // storage!.write("token", response['token']);

        // showToast(message: tr("account_created"), color: AppColors.greenColor);
        if (!isResend && data['token'] != 'inactive') {
          Get.to(
            VerificationScreen(
              isForgot: false,
              isEmail: false,
              value: "${countryCode.value}${numberController.value.text}",
            ),
            transition: Transition.fadeIn,
          );
        } else {
          showToast(message: "${data['message']}", color: AppColors.redColor);
        }
      } else {
        showToast(
            message: "${data['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  verifyOtp(String otp) async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.verifyOtp}",
        body: {
          'phone_or_email':
              "${countryCode.value}${numberController.value.text}",
          "token": otp,
        },
      );
      debugPrint("Response=========$data");
      hideLoadingDialog();

      if (data['errors'] == null) {
        storage!.write("token", data['token']);

        // showToast(message: tr("account_created"), color: AppColors.greenColor);
        Get.dialog(
          AlertDialog(
            contentPadding: EdgeInsets.zero,
            content: CommonDialog(
              titleText: 'sucess',
              descriptionText: 'congratulation_sucess',
              onTap: () {
                Get.back();
                Get.offAll(
                  const BottomBar(),
                  transition: Transition.fadeIn,
                );
              },
            ),
          ),
        );
      } else {
        showToast(
            message: "${data['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }
}
