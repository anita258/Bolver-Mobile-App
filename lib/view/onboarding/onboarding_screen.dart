import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/splash/splash_controller.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/onboarding/welcome_screen.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_dot.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

import '../../controller/account/language/language_controller.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final splashController = Get.put(SplashController());
  final languageController = Get.put(LanguageController());
  @override
  void initState() {
    storage!.write("isFirst", false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showLanguageBottomSheet();
    });
    super.initState();
  }
  void _showLanguageBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      backgroundColor: AppColors.whiteColor,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              languageController.languageList.length,
                  (index) => GestureDetector(
                onTap: () {
                  languageController.changeLanguage(index);
                  EasyLocalization.of(Get.context!)?.setLocale(
                    index == 0 ? const Locale('en') : const Locale('ar'),
                  );
                  Navigator.pop(context);
                },
                child: Container(
                  height: 64,
                  width: Get.width,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.whiteColor,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.blackColor.withOpacity(0.08),
                        blurRadius: 2,
                        offset: const Offset(0.4, 0.2),
                      )
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Container(
                          height: 24,
                          width: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: languageController.languageIndex.value == index
                                  ? AppColors.blackColor
                                  : AppColors.blackColor.withOpacity(0.1),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(2),
                            child: CircleAvatar(
                              backgroundColor: languageController.languageIndex.value == index
                                  ? AppColors.blackColor
                                  : Colors.transparent,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            languageController.languageList[index],
                            style: AppTextstyle.medium.copyWith(fontSize: 16),
                            textDirection: Get.locale == 'ar'
                                ? ui.TextDirection.rtl
                                : ui.TextDirection.ltr,
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          height: 24,
                          width: 36,
                          child: Image.asset(
                            index == 0 ? AppImages.english : AppImages.arabia,
                            fit: BoxFit.fill,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          SizedBox(
            height: Get.height,
            width: Get.width,
            child: Obx(
              () => Image.asset(
                splashController.tapIndex.value == 0
                    ? AppImages.o1
                    : splashController.tapIndex.value == 1
                        ? AppImages.o2
                        : AppImages.o3,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: Get.height / 3),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.blackColor.withOpacity(0.0),
                    AppColors.blackColor.withOpacity( 0.2),
                    AppColors.blackColor.withOpacity(0.8),
                    // AppColors.blackColor.withValues(alpha: 0.0),
                    // AppColors.blackColor.withValues(alpha: 0.2),
                    // AppColors.blackColor.withValues(alpha: 0.8),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 20,
                left: 16,
                right: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => Text(
                    splashController.tapIndex.value == 0
                        ? 'beauty_brand'
                        : splashController.tapIndex.value == 1
                            ? 'exclusive_offer'
                            : 'virtual_try',
                    style: AppTextstyle.bold.copyWith(
                      fontSize: 32,
                      color: AppColors.whiteColor,
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ).tr(),
                ),
                Obx(
                  () => Text(
                    splashController.tapIndex.value == 0
                        ? 'beauty_desc'
                        : splashController.tapIndex.value == 1
                            ? 'exclusive_desc'
                            : 'exclusive_desc',
                    style: AppTextstyle.regular.copyWith(
                      fontSize: 14,
                      color: AppColors.whiteColor,
                      height: 1.5,
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ).tr(),
                ),
                const SizedBox(height: 30),
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CommonDot(
                        isTrue:
                            splashController.tapIndex.value == 0 ? true : false,
                      ),
                      const SizedBox(width: 5),
                      CommonDot(
                        isTrue:
                            splashController.tapIndex.value == 1 ? true : false,
                      ),
                      const SizedBox(width: 5),
                      CommonDot(
                        isTrue:
                            splashController.tapIndex.value == 2 ? true : false,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                CommonButton(
                  title: 'next',
                  bgColor: AppColors.whiteColor,
                  textColor: AppColors.blackColor,
                  ontap: () {
                    if (splashController.tapIndex.value == 2) {
                      Get.off(
                        const WelcomeScreen(),
                        transition: Transition.fadeIn,
                      );
                    } else {
                      splashController.tapIndex.value =
                          splashController.tapIndex.value + 1;
                    }
                  },
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    Get.off(
                      const WelcomeScreen(),
                      transition: Transition.fadeIn,
                    );
                  },
                  child: Center(
                    child: Text(
                      'skip',
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 16,
                        color: AppColors.whiteColor,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
