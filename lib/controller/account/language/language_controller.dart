import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LanguageController extends GetxController {
  final box = GetStorage();
  RxList<String> languageList = ["English", "Arabic"].obs;
  RxInt languageIndex = 0.obs;
  Rx<Locale> currentLocale = const Locale('en').obs;

  @override
  void onInit() {
    super.onInit();
    customInit();
  }

  void customInit() {
    if (box.hasData('languageIndex')) {
      languageIndex.value = box.read('languageIndex');
    } else {
      languageIndex.value = 1; // Default to Arabic
      box.write('languageIndex', 1);
    }
    currentLocale.value = languageIndex.value == 0 ? const Locale('en') : const Locale('ar');
    Get.updateLocale(currentLocale.value);
  }

  void changeLanguage(int index) {
    languageIndex.value = index;

    box.write('languageIndex', index);

    currentLocale.value = index == 0 ? const Locale('en') : const Locale('ar');
    Get.updateLocale(currentLocale.value);
  }
}
