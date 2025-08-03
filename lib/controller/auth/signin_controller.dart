import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/main.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:bolver/view/auth/password_reset_screen.dart';
import 'package:bolver/view/auth/signin_screen.dart';
import 'package:bolver/view/auth/verification_screen.dart';
import 'package:bolver/view/bottom_bar.dart';
import 'package:bolver/widgets/common_toast.dart';
import 'package:bolver/widgets/loading_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SigninController extends GetxController {
  final emailController = TextEditingController().obs;
  final forgotEmailController = TextEditingController().obs;
  final forgotNumberController = TextEditingController().obs;
  final otpController = TextEditingController().obs;

  final passwordController = TextEditingController().obs;
  RxBool isShow = true.obs;
  RxInt isEmail = 0.obs;
  signin() async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.login}",
        body: {
          "email_or_phone": emailController.value.text,
          "password": passwordController.value.text,
          'type': 'email'
        },
      );
      debugPrint("Response=========$data");

      hideLoadingDialog();
      if (data['errors'] == null) {
        storage!.write("token", data['token']);
        debugPrint('token====>${data['token']}');
        // showToast(
        //     message: tr("welcome_to_the_bolver"), color: AppColors.greenColor);
        Get.offAll(
          const BottomBar(),
          transition: Transition.fadeIn,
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

  sendOtp(String type) async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.forgotPassword}",
        body: {
          "email_or_phone": type == 'email'
              ? forgotEmailController.value.text
              : forgotNumberController.value.text,
          'type': type,
        },
      );
      debugPrint("Response=========$data");
      //    var response = jsonDecode(data);
      hideLoadingDialog();
      if (data['errors'] == null) {
        storage!.write("token", data['temporary_token']);

        showToast(message: "${data['message']}", color: AppColors.greenColor);
        Get.to(
          VerificationScreen(
            isForgot: true,
            isEmail: type == 'email' ? true : false,
            value: type == 'email'
                ? forgotEmailController.value.text
                : forgotNumberController.value.text,
          ),
          transition: Transition.fadeIn,
        );
      } else {
        showToast(
            message: "${data['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: "Something went wrong", color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  verifyToken(String type) async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.verifyToken}",
        body: {
          "email_or_phone": type == 'email'
              ? forgotEmailController.value.text
              : forgotNumberController.value.text,
          'reset_token': otpController.value.text,
        },
      );
      debugPrint("Data======$data");

      hideLoadingDialog();
      if (data['errors'] == null) {
        // storage!.write("token", response['temporary_token']);

        showToast(message: "${data['message']}", color: AppColors.greenColor);
        Get.to(
          PasswordResetScreen(
            isEmail: type == 'email' ? true : false,
          ),
          transition: Transition.fadeIn,
        );
      } else {
        showToast(
            message: "${data['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: "Something went wrong", color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  resetPassword(String type, password, confirmPwd) async {
    try {
      showLoadingDialog();
      String identity = type == 'email'
          ? forgotEmailController.value.text
          : forgotNumberController.value.text;
      var data = await RestServices.postFormData(
        url:
            "${AppConstants.endPoint}${AppConstants.updatePassword}identity=$identity&otp=${otpController.value.text}&password=$password&confirm_password=$confirmPwd",
        body: {
          'identity': type == 'email'
              ? forgotEmailController.value.text
              : forgotNumberController.value.text,
          'otp': otpController.value.text,
          'password': password,
        },
      );
      debugPrint("Data======$data");

      hideLoadingDialog();
      if (data['errors'] == null) {
        // storage!.write("token", response['temporary_token']);

        showToast(message: "${data['message']}", color: AppColors.greenColor);
        Get.offAll(
          const SigninScreen(),
          transition: Transition.fadeIn,
        );
      } else {
        showToast(
            message: "${data['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: "Something went wrong", color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  logout() async {
    try {
      showLoadingDialog();

      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.logout}");
      debugPrint("Logout========$data");

      storage!.remove('token');
      Get.offAll(
        const SigninScreen(),
        transition: Transition.fadeIn,
      );
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      hideLoadingDialog();
    }
  }
}
