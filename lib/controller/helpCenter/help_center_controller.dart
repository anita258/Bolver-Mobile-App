import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bolver/config/app_images.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpCenterController extends GetxController {
  var helpOptions = [
    {
      "title": "Customer Service",
      "image": Image.asset(AppImages.customerService),
    },
    {"title": "WhatsApp", "image": Image.asset(AppImages.whatsApp)},
    {"title": "Facebook", "image": Image.asset(AppImages.facebook2)},
    {"title": "Instagram", "image": Image.asset(AppImages.instagram)},
    {"title": "Website", "image": Image.asset(AppImages.website)},
    {"title": "Platform", "image": Image.asset(AppImages.x)},
  ].obs;

  Future<void> openUrl(String url) async {
    if (!await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }
}
