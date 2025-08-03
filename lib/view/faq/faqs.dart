import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/faq/faq_controller.dart';
import 'package:bolver/view/faq/faq_search.dart';
import 'dart:ui' as ui;
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_faq.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen> {
  final faqController = Get.put(FaqController());
  @override
  void initState() {
    faqController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        "faq",
      ),
      body: Column(
        children: [
          SizedBox(
            height: 70,
            width: Get.width,
            child: ListView.builder(
              itemCount: 6,
              padding:
                  const EdgeInsets.only(left: 16, right: 2, top: 22, bottom: 2),
              scrollDirection: Axis.horizontal,
              itemBuilder: (BuildContext context, int index) {
                return Obx(
                  () => GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      faqController.index.value = index;
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Container(
                        width: 104,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.grayColor,
                          ),
                          color: faqController.index.value == index
                              ? AppColors.blackColor
                              : AppColors.lightGreyColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 14, right: 14),
                            child: Text(
                              index == 0
                                  ? 'general'
                                  : index == 1
                                      ? 'about'
                                      : 'services',
                              style: AppTextstyle.regular.copyWith(
                                fontSize: 14,
                                color: faqController.index.value == index
                                    ? AppColors.whiteColor
                                    : AppColors.darkGreyColor,
                              ),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ).tr(),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
            child: Row(
              children: [
                Expanded(
                  child: CommonTextfield(
                    onTap: () {
                      Get.to(
                        SearchFaqScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                    title: "",
                    hintText: tr('search_question'),
                    controller: TextEditingController(),
                    /// TODO : 21-02-25 my add code remove
                    borderColor: AppColors.blackColor.withOpacity(0.2),
                    // borderColor: AppColors.blackColor.withValues(alpha: 0.2),
                    isShow: false,
                    prefix: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: CommonIcon(
                        icon: AppImages.search,
                        onTap: () {},
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    border: Border.all(
                      /// TODO : 21-02-25 my add code remove
                      color: AppColors.blackColor.withOpacity(0.2),
                      // color: AppColors.blackColor.withValues(alpha: 0.2),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Image.asset(
                      AppImages.mike,
                      height: 24,
                      width: 24,
                    ),
                  ),
                )
              ],
            ),
          ),
          //Expanded(
          //  child: Obx(
          //    () => ListView.builder(
          //      itemCount: faqController.faqsList.length,
          //      padding: const EdgeInsets.symmetric(horizontal: 16),
          //      itemBuilder: (context, index) {
          //        return CommonFaq(
          //          question: faqController.faqsList[index]['question'],
          //          answer: faqController.faqsList[index]['answer'],
          //          index: index,
          //          faqController: faqController,
          //        );
          //      },
          //    ),
          //  ),
          //),
          Expanded(
            child: Obx(
                  () => faqController.isFaqs.value
                  ? ListView.builder(
                    itemCount: 5, // Shimmer ke liye placeholder items
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context, index) {
                      return commonShimmer(context);
                    },
                  )
                      : ListView.builder(
                itemCount: faqController.faqsList.length,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  return CommonFaq(
                    question: faqController.faqsList[index]['question'],
                    answer: faqController.faqsList[index]['answer'],
                    index: index,
                    faqController: faqController,
                  );
                },
              )

            ),
          )

        ],
      ),
    );
  }

  Widget commonShimmer(BuildContext context){
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
