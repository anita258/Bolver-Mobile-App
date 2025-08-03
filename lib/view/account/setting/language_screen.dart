// ignore_for_file: unrelated_type_equality_checks

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/account/language/language_controller.dart';
import 'package:bolver/controller/home/home_controller.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final langageController = Get.put(LanguageController());
  final homeController = Get.put(HomeController());

  @override
  void initState() {
    super.initState();
    langageController.customInit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar("language"),
      body: ListView.builder(
        itemCount: langageController.languageList.length,
        padding:
            const EdgeInsets.only(left: 16, right: 16, top: 20, bottom: 20),
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Obx(
              () => GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  /* langageController.languageIndex.value = index;
                  if (index == 0) {
                    EasyLocalization.of(Get.context!)?.setLocale(const Locale('en'));
                    Get.updateLocale(const Locale('en'));
                  } else if (index == 1) {
                    EasyLocalization.of(Get.context!)?.setLocale(const Locale('ar'));
                    Get.updateLocale(const Locale('ar'));
                  }*/
                  langageController.changeLanguage(index);

                  EasyLocalization.of(Get.context!)?.setLocale(
                    index == 0 ? const Locale('en') : const Locale('ar'),
                  );
                  homeController.customInit();
                  setState(() {}); // Optional, but shouldn't be needed
                },
                child: Container(
                  height: 64,
                  width: Get.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.whiteColor,
                    boxShadow: [
                      BoxShadow(
                        /// TODO : 21-02-25 my add code remove
                        color: AppColors.blackColor.withOpacity(0.08),
                        // color: AppColors.blackColor.withValues(alpha: 0.08),
                        blurRadius: 2,
                        offset: const Offset(0.4, 0.2),
                      )
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    child: Row(
                      children: [
                        Container(
                          height: 24,
                          width: 24,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: langageController.languageIndex.value ==
                                        index
                                    ? AppColors.blackColor

                                    /// TODO : 21-02-25 my add code remove
                                    : AppColors.blackColor.withOpacity(0.1),
                                // : AppColors.blackColor.withValues(alpha: 0.1),
                              )),
                          child: Padding(
                            padding: const EdgeInsets.all(2),
                            child: CircleAvatar(
                              backgroundColor:
                                  langageController.languageIndex.value == index
                                      ? AppColors.blackColor
                                      : Colors.transparent,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            langageController.languageList[index],
                            style: AppTextstyle.medium.copyWith(
                              fontSize: 16,
                            ),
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
          );
        },
      ),
    );
  }
}
