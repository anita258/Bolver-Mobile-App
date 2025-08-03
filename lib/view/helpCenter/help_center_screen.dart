import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/controller/helpCenter/help_center_controller.dart';
import 'package:bolver/view/helpCenter/customer_service.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_help_center.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final helpCenterController = Get.put(HelpCenterController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar("help_center"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CommonHelpCenter(
              title: "customer_service",
              imagePath: AppImages.customerService,
              onTap: () {
                Get.to(
                  const CustomerServiceScreen(),
                  transition: Transition.fadeIn,
                );
              },
            ),
            CommonHelpCenter(
              title: "whatsapp",
              imagePath: AppImages.whatsApp,
              onTap: () {
                // helpCenterController.openUrl(AppConstants);
              },
            ),
            CommonHelpCenter(
              title: "facebook",
              imagePath: AppImages.facebook2,
              onTap: () async {
                await helpCenterController.openUrl(AppConstants.faceboolUrl);
              },
            ),
            CommonHelpCenter(
              title: "instagram",
              imagePath: AppImages.instagram,
              onTap: () async {
                await helpCenterController.openUrl(AppConstants.intsgramUrl);
              },
            ),
            CommonHelpCenter(
              title: "TikTok",
              imagePath: AppImages.instagram,
              onTap: () async {
                await helpCenterController.openUrl(AppConstants.tiktokUrl);
              },
            ),
            CommonHelpCenter(
              title: "Twitter",
              imagePath: AppImages.x,
              onTap: () async {
                await helpCenterController.openUrl(AppConstants.twitterUrl);
              },
            ),
            CommonHelpCenter(
              title: "website",
              imagePath: AppImages.website,
              onTap: () async {
                await helpCenterController.openUrl(AppConstants.websiteUrl);
              },
            ),
          ],
        ),
      ),
    );
  }
}
