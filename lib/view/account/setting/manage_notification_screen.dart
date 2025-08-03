import 'package:bolver/config/app_colors.dart';
import 'package:bolver/controller/setting/setting_controller.dart';
import 'package:bolver/view/account/setting/notification_view.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ManageNotificationScreen extends StatefulWidget {
  const ManageNotificationScreen({super.key});

  @override
  State<ManageNotificationScreen> createState() =>
      _ManageNotificationScreenState();
}

class _ManageNotificationScreenState extends State<ManageNotificationScreen> {
  final settingController = Get.put(SettingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar("manage_notification"),
      body: Obx(
        () => ListView(
          padding: const EdgeInsets.only(top: 20),
          physics: const BouncingScrollPhysics(),
          children: [
            NotificationView(
              title: "general_notifications",
              value: settingController.isGeneral.value,
              ontap: (v) {
                settingController.isGeneral.value = v;
              },
            ),
            NotificationView(
              title: "sound",
              value: settingController.isSound.value,
              ontap: (v) {
                settingController.isSound.value = v;
              },
            ),
            NotificationView(
              title: "vibrate",
              value: settingController.isVibrate.value,
              ontap: (v) {
                settingController.isVibrate.value = v;
              },
            ),
            NotificationView(
              title: "special_offers",
              value: settingController.isOffer.value,
              ontap: (v) {
                settingController.isOffer.value = v;
              },
            ),
            NotificationView(
              title: "promo_discounts",
              value: settingController.isPromo.value,
              ontap: (v) {
                settingController.isPromo.value = v;
              },
            ),
            NotificationView(
              title: "new_trends",
              value: settingController.isNew.value,
              ontap: (v) {
                settingController.isNew.value = v;
              },
            ),
            NotificationView(
              title: "new_service_available",
              value: settingController.isService.value,
              ontap: (v) {
                settingController.isService.value = v;
              },
            ),
            NotificationView(
              title: "payments",
              value: settingController.isPayment.value,
              ontap: (v) {
                settingController.isPayment.value = v;
              },
            ),
            NotificationView(
              title: "app_update",
              value: settingController.isUpdate.value,
              ontap: (v) {
                settingController.isUpdate.value = v;
              },
            ),
          ],
        ),
      ),
    );
  }
}
