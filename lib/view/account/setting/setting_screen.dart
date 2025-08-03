import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/controller/setting/setting_controller.dart';
import 'package:bolver/view/account/setting/about_screen.dart';
import 'package:bolver/view/account/setting/language_screen.dart';
import 'package:bolver/view/account/setting/manage_notification_screen.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_row.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final settingController = Get.put(SettingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar("settings"),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          Column(
            children: [
              CommonRow(
                title: 'manage_notification',
                image: AppImages.notification,
                onTap: () {
                  Get.to(
                    const ManageNotificationScreen(),
                    transition: Transition.fadeIn,
                  );
                },
              ),
              CommonRow(
                title: 'language',
                image: AppImages.language,
                onTap: () {
                  Get.to(
                    const LanguageScreen(),
                    transition: Transition.fadeIn,
                  );
                },
              ),
              CommonRow(
                title: 'help_center',
                image: AppImages.helpCenter,
                onTap: () {
                  Get.to(
                    const AboutScreen(flag: 0),
                    transition: Transition.fadeIn,
                  );
                },
              ),
              Container(
                height: 5,
                width: Get.width,

                /// TODO : 21-02-25 my add code remove
                color: AppColors.lightPinkColor.withOpacity(0.3),
                // color: AppColors.lightPinkColor.withValues(alpha: 0.3),
              ),
              CommonRow(
                title: 'about_bolver',
                image: AppImages.error,
                onTap: () {
                  Get.to(
                    const AboutScreen(flag: 1),
                    transition: Transition.fadeIn,
                  );
                },
              ),
              CommonRow(
                title: 'privacy_policy',
                image: AppImages.lock,
                onTap: () {
                  Get.to(
                    const AboutScreen(flag: 2),
                    transition: Transition.fadeIn,
                  );
                },
              ),
              // CommonRow(
              //   title: 'return_policy',
              //   image: AppImages.lock,
              //   onTap: () {
              //     Get.to(
              //       const AboutScreen(flag: 3),
              //       transition: Transition.fadeIn,
              //     );
              //   },
              // ),
              // Container(
              //   height: 5,
              //   width: Get.width,
              //   /// TODO : 21-02-25 my add code remove
              //   color: AppColors.lightPinkColor.withOpacity(0.3),
              //   // color: AppColors.lightPinkColor.withValues(alpha: 0.3),
              // ),
              // CommonRow(
              //   title: 'refund_policy',
              //   image: AppImages.lock,
              //   onTap: () {
              //     Get.to(
              //       const AboutScreen(flag: 4),
              //       transition: Transition.fadeIn,
              //     );
              //   },
              // ),
              // CommonRow(
              //   title: 'shipping_policy',
              //   image: AppImages.lock,
              //   onTap: () {
              //     Get.to(
              //       const AboutScreen(flag: 5),
              //       transition: Transition.fadeIn,
              //     );
              //   },
              // ),
              // CommonRow(
              //   title: 'cancellation_policy',
              //   image: AppImages.lock,
              //   onTap: () {
              //     Get.to(
              //       const AboutScreen(flag: 6),
              //       transition: Transition.fadeIn,
              //     );
              //   },
              // ),
              CommonRow(
                title: 'terms_conditions',
                image: AppImages.terms,
                onTap: () {
                  Get.to(
                    const AboutScreen(flag: 7),
                    transition: Transition.fadeIn,
                  );
                },
              ),
              Container(
                height: 5,
                width: Get.width,

                /// TODO : 21-02-25 my add code remove
                color: AppColors.lightPinkColor.withOpacity(0.3),
                // color: AppColors.lightPinkColor.withValues(alpha: 0.3),
              ),
              CommonRow(
                title: 'delete_account',
                image: AppImages.alert,
                onTap: () {
                  Get.to(
                    const AboutScreen(flag: 8),
                    transition: Transition.fadeIn,
                  );
                },
                textColor: AppColors.redColor,
              ),
            ],
          )
        ],
      ),
    );
  }
}
