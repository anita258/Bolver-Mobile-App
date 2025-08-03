import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/notification/notification_controller.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/auth/signin_screen.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class NotficationScreen extends StatefulWidget {
  const NotficationScreen({super.key});

  @override
  State<NotficationScreen> createState() => _NotficationScreenState();
}

class _NotficationScreenState extends State<NotficationScreen> {
  final notificationController = Get.put(NotificationController());
  @override
  void initState() {
    () async {
      await notificationController.getNotification();
    }();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        'notification',
      ),
      body: storage!.read('token') != null
          ? Obx(
              () => notificationController.isNotification.value
                  ? const Center(child: CircularProgressIndicator())
                  : notificationController.notification.isNotEmpty
                      ? ListView.builder(
                          padding: const EdgeInsets.only(top: 20),
                          physics: const BouncingScrollPhysics(),
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: const EdgeInsets.only(
                                  bottom: 20, left: 16, right: 16),
                              child: Container(
                                height: Get.height / 6.1,
                                width: Get.width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: AppColors.whiteColor,
                                  border: Border.all(
                                    /// TODO : 21-02-25 my add code remove
                                    color:
                                        AppColors.blackColor.withOpacity(0.15),
                                    // color: AppColors.blackColor.withValues(alpha: 0.15),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          width: Get.width,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                            image: const DecorationImage(
                                              image: AssetImage(
                                                AppImages.f1,
                                              ),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        flex: 2,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Big Christmas discount await",
                                              style: AppTextstyle.semiBold
                                                  .copyWith(
                                                fontSize: 14,
                                              ),
                                              textDirection: Get.locale == 'ar'
                                                  ? ui.TextDirection.rtl
                                                  : ui.TextDirection.ltr,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              "Discount of up to 30% on selected products with ...",
                                              style:
                                                  AppTextstyle.regular.copyWith(
                                                fontSize: 14,
                                              ),
                                              textDirection: Get.locale == 'ar'
                                                  ? ui.TextDirection.rtl
                                                  : ui.TextDirection.ltr,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const Spacer(),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "22/12/2024",
                                                  style: AppTextstyle.regular
                                                      .copyWith(
                                                    fontSize: 12,

                                                    /// TODO : 21-02-25 my add code remove
                                                    color: AppColors.blackColor
                                                        .withOpacity(0.4),
                                                    // color: AppColors.blackColor.withValues(alpha: 0.4),
                                                  ),
                                                  textDirection: Get.locale ==
                                                          'ar'
                                                      ? ui.TextDirection.rtl
                                                      : ui.TextDirection.ltr,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Text(
                                                  "22/12/2024",
                                                  style: AppTextstyle.regular
                                                      .copyWith(
                                                    fontSize: 12,

                                                    /// TODO : 21-02-25 my add code remove
                                                    color: AppColors.blackColor
                                                        .withOpacity(0.4),
                                                    // color: AppColors.blackColor.withValues(alpha: 0.4),
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textDirection: Get.locale ==
                                                          'ar'
                                                      ? ui.TextDirection.rtl
                                                      : ui.TextDirection.ltr,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Center(
                              child: Text(
                                tr('no_notifications'),
                                style: AppTextstyle.regular,
                                textDirection: Get.locale?.languageCode == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ),
                            ),
                          ],
                        ),
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: CommonButton(
                  title: 'login',
                  ontap: () async {
                    Get.offAll(
                      const SigninScreen(),
                      transition: Transition.fadeIn,
                    );
                  },
                ),
              ),
            ),
    );
  }
}
