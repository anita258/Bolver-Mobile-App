import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/faq/faq_controller.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class SearchFaqScreen extends StatelessWidget {
  final FaqController faqController = Get.find();

  SearchFaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        'search_faq',
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) => faqController.searchText.value = value,
              decoration: InputDecoration(
                hintText: tr('search_question'),
                prefixIcon:
                    const Icon(Icons.search, color: AppColors.blackColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    /// TODO : 21-02-25 my add code remove
                      color: AppColors.blackColor.withOpacity(0.3),
                      // color: AppColors.blackColor.withValues(alpha: 0.3),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              var filteredFaqs = faqController.faqs.where((faq) {
                return faq["question"]!
                    .toLowerCase()
                    .contains(faqController.searchText.value.toLowerCase());
              }).toList();

              return filteredFaqs.isEmpty
                  ? Center(
                      child: Text(
                        'result_found',
                        style: AppTextstyle.regular,
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ).tr(),
                    )
                  : ListView.builder(
                      itemCount: filteredFaqs.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, index) {
                        return Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              filteredFaqs[index]["question"]!,
                              style:
                                  AppTextstyle.regular.copyWith(fontSize: 16),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ),
                          ),
                        );
                      },
                    );
            }),
          ),
        ],
      ),
    );
  }
}
