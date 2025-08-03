import 'dart:async';

import 'package:bolver/main.dart';
import 'package:bolver/view/bottom_bar.dart';
import 'package:bolver/view/onboarding/onboarding_screen.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  RxInt tapIndex = 0.obs;
  customInit() {
    Timer(const Duration(seconds: 2), () {
      tapIndex.value = 0;
      // if (storage!.read('token') != null) {
      //   Get.off(
      //     const BottomBar(),
      //     transition: Transition.fadeIn,
      //   );
      // } else {
      if (storage!.read('isFirst') != null) {
        Get.off(
          const BottomBar(),
          transition: Transition.fadeIn,
        );
      } else {
        Get.off(
          const OnboardingScreen(),
          transition: Transition.fadeIn,
        );
      }
      //   }
    });
  }
}
