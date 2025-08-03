import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/home/home_controller.dart';
import 'package:bolver/view/bottom_bar.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final homeController = Get.put(HomeController());
  @override
  void initState() {
    homeController.customInit();

    super.initState();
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
            child: Image.asset(
              AppImages.o4,
              fit: BoxFit.fill,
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
                    AppColors.blackColor.withOpacity(0.2),
                    AppColors.blackColor.withOpacity(0.8),
                    /*AppColors.blackColor.withValues(alpha: 0.0),
                    AppColors.blackColor.withValues(alpha: 0.2),
                    AppColors.blackColor.withValues(alpha: 0.8),*/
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
                Text(
                  'welcome_bolver',
                  style: AppTextstyle.bold.copyWith(
                    fontSize: 32,
                    color: AppColors.whiteColor,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
                Text(
                  'welcome_desc',
                  style: AppTextstyle.regular.copyWith(
                    fontSize: 14,
                    color: AppColors.whiteColor,
                    height: 1.5,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
                const SizedBox(height: 40),
                CommonButton(
                  title: 'get_started',
                  bgColor: AppColors.whiteColor,
                  textColor: AppColors.blackColor,
                  ontap: () {
                    Get.off(
                      const BottomBar(),
                      transition: Transition.fadeIn,
                    );
                  },
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
