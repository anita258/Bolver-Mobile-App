// ignore_for_file: unrelated_type_equality_checks

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/controller/auth/signin_controller.dart';
import 'package:bolver/controller/setting/setting_controller.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/logout_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';

class AboutScreen extends StatefulWidget {
  final int flag;
  const AboutScreen({super.key, required this.flag});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final signinController = Get.put(SigninController());
  final settingController = Get.put(SettingController());
  @override
  void initState() {
    settingController.getPrivacyDetail(widget.flag);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        widget.flag == 0
            ? "help_center"
            : widget.flag == 1
                ? "about_bolver"
                : widget.flag == 2
                    ? "privacy_policy"
                    : widget.flag == 3
                        ? "return_policy"
                        : widget.flag == 4
                            ? "refund_policy"
                            : widget.flag == 5
                                ? "shipping_policy"
                                : widget.flag == 6
                                    ? "cancellation_policy"
                                    : widget.flag == 7
                                        ? "terms_conditions"
                                        : "delete_account",
      ),
      body: Stack(
        children: [
          Obx(
            () => settingController.data.value != ""
                ? Padding(
                    padding: const EdgeInsets.only(
                        left: 16, right: 16, top: 20, bottom: 20),
                    child: HtmlWidget(settingController.data.value),
                  )
                : const SizedBox(),
          ),
          // Expanded(
          //   child: ListView(
          //     physics: const BouncingScrollPhysics(),
          //     padding: const EdgeInsets.all(16),
          //     children: [
          //       Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Padding(
          //             padding: const EdgeInsets.only(bottom: 15),
          //             child: Text(
          //               "Bolver SHINE LIP COLOUR N54 YOUTH-1 is enriched with a blend of high-quality ingredients that nourish and protect your lips.",
          //               style: AppTextstyle.extraLight.copyWith(
          //                 fontSize: 14,
          //                 color: AppColors.lightBlackColor,
          //                 height: 1.5,
          //               ),
          //               textDirection: Get.locale == 'ar'
          //                   ? ui.TextDirection.rtl
          //                   : ui.TextDirection.ltr,
          //             ),
          //           ),
          //           Text(
          //             "For best results, follow these simple steps to apply Bolver SHINE LIP COLOUR N54 YOUTH-1: ",
          //             style: AppTextstyle.medium.copyWith(
          //               fontSize: 14,
          //               color: AppColors.lightBlackColor,
          //               height: 1.5,
          //             ),
          //             textDirection: Get.locale == 'ar'
          //                 ? ui.TextDirection.rtl
          //                 : ui.TextDirection.ltr,
          //           ),
          //           const SizedBox(height: 10),
          //           Row(
          //             children: [
          //               Padding(
          //                 padding: const EdgeInsets.only(bottom: 18),
          //                 child: Text(
          //                   "•",
          //                   style: AppTextstyle.extraLight.copyWith(
          //                     fontSize: 14,
          //                     color: AppColors.lightBlackColor,
          //                     height: 1.5,
          //                   ),
          //                   textDirection: Get.locale == 'ar'
          //                       ? ui.TextDirection.rtl
          //                       : ui.TextDirection.ltr,
          //                 ),
          //               ),
          //               const SizedBox(width: 10),
          //               Flexible(
          //                 child: Text(
          //                   "Intense Pigmentation: Delivers rich, vibrant color with every swipe.",
          //                   style: AppTextstyle.extraLight.copyWith(
          //                     fontSize: 14,
          //                     color: AppColors.lightBlackColor,
          //                     height: 1.5,
          //                   ),
          //                   textDirection: Get.locale == 'ar'
          //                       ? ui.TextDirection.rtl
          //                       : ui.TextDirection.ltr,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ],
          //       )
          //     ],
          //   ),
          // ),
          widget.flag == 4
              ? Padding(
                  padding:
                      const EdgeInsets.only(left: 16, right: 16, bottom: 20),
                  child: CommonButton(
                    title: "delete_account",
                    ontap: () {
                      Get.dialog(
                        AlertDialog(
                          contentPadding: EdgeInsets.zero,
                          content: LogoutDialog(
                            titleText: "delete_account",
                            descriptionText:
                                "dear_user",
                            onTap: () async {},
                            buttonText: "yes_delete",
                            image: AppImages.alert,
                          ),
                        ),
                      );
                    },
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
