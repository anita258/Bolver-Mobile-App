import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/search/search_controller.dart';
import 'package:bolver/view/search/bolver_product.dart';
import 'package:bolver/view/search/search_detail_screen.dart';
import 'package:bolver/view/search/search_result.dart';
import 'package:bolver/view/search/suggestion_view.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

import 'package:shimmer/shimmer.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = Get.put(SearchBolverController());

  @override
  void initState() {
    controller.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Stack(
        children: [
          Column(
            children: [
              Container(
                // height: 140,
                width: Get.width,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  boxShadow: [
                    BoxShadow(
                      /// TODO : 21-02-25 my add code remove
                      color: AppColors.blackColor.withOpacity(0.08),
                      // color: AppColors.blackColor.withValues(alpha: 0.08),
                      blurRadius: 2,
                      offset: const Offset(0, 2),
                    )
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 16, right: 16, top: 15, bottom: 17),
                  child: Column(
                    children: [
                      Center(
                        child: Text(
                          tr("search_on_bolver"),
                          style: AppTextstyle.bold.copyWith(
                            fontSize: 24,
                          ),
                          textDirection: Get.locale == 'ar'
                              ? ui.TextDirection.rtl
                              : ui.TextDirection.ltr,
                        ).tr(),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Obx(
                              () => CommonTextfield(
                                onTap: () {},
                                onChange: (v) async {
                                  controller.searchText.value = v;
                                  if (v.isNotEmpty) {
                                    await controller
                                        .getSearchByText(v); // Call search API
                                    await controller.getSuggestion(
                                        v); // Call suggestion API after search
                                  } else {
                                    controller.searchList.clear();
                                  }
                                },
                                onSubmitted: (v) async {
                                  controller.searchText.value = v;
                                  if (v.isNotEmpty) {
                                    await controller
                                        .getSearchByText(v); // Call search API
                                    await controller.getSuggestion(
                                        v); // Call suggestion API after search
                                  } else {
                                    controller.searchList.clear();
                                  }
                                },
                                title: "",
                                hintText: tr("search_product"),
                                controller: controller.searchController.value,

                                /// TODO : 21-02-25 my add code remove
                                borderColor:
                                    AppColors.blackColor.withOpacity(0.2),
                                // borderColor: AppColors.blackColor.withValues(alpha: 0.2),
                                isShow: false,
                                suffix: controller.searchText.isNotEmpty
                                    ? GestureDetector(
                                        behavior: HitTestBehavior.translucent,
                                        onTap: () {
                                          controller.searchController.value
                                              .clear();
                                          controller.searchText.value =
                                              ""; // Clear observable text
                                          controller.searchList
                                              .clear(); // Clear results
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10, top: 16, bottom: 16),
                                          child: CircleAvatar(
                                            backgroundColor: AppColors.grayColor
                                                .withOpacity(0.5),
                                            child: const Icon(
                                              Icons.close,
                                              color: AppColors.whiteColor,
                                              size: 12,
                                            ),
                                          ),
                                        ),
                                      )
                                    : null,
                                prefix: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: CommonIcon(
                                    icon: AppImages.search,
                                    onTap: () {},
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // const SizedBox(width: 8),
                          // Container(
                          //   height: 50,
                          //   width: 50,
                          //   decoration: BoxDecoration(
                          //     border: Border.all(
                          //       /// TODO : 21-02-25 my add code remove
                          //       color: AppColors.blackColor.withOpacity(0.2),
                          //       // color: AppColors.blackColor.withValues(alpha: 0.2),
                          //     ),
                          //     borderRadius: BorderRadius.circular(8),
                          //   ),
                          //   child: Padding(
                          //     padding: const EdgeInsets.all(8),
                          //     child: CommonIcon(
                          //       icon: AppImages.scan,
                          //       onTap: () {},
                          //     ),
                          //   ),
                          // )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                  child: ListView(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
                physics: const BouncingScrollPhysics(),
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 20, bottom: 10),
                        child: Text(
                          "suggestions",
                          style: AppTextstyle.bold.copyWith(
                            fontSize: 14,
                          ),
                          textDirection: Get.locale == 'ar'
                              ? ui.TextDirection.rtl
                              : ui.TextDirection.ltr,
                        ).tr(),
                      ),
                      Obx(() => controller.isSuggestion.value
                          ? Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List.generate(
                                10, // Show 6 shimmer placeholders
                                (index) => Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Container(
                                    width: 100, // Adjust width based on your UI
                                    height:
                                        40, // Adjust height based on your UI
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : Wrap(
                              spacing: 8, // Horizontal spacing between items
                              runSpacing: 8, // Vertical spacing between rows
                              children:
                                  controller.suggestionList.map((suggestion) {
                                return GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () {
                                    Get.to(
                                      SearchDetailScreen(
                                        title: suggestion['name'],
                                      ), // Data pass karein
                                      transition: Transition.fadeIn,
                                    );
                                    debugPrint(
                                        "Tapped on ${suggestion['name']}");
                                  },
                                  child: SuggestionView(
                                    suggestion: suggestion[
                                        'name'], // Extracting name from the list
                                  ),
                                );
                              }).toList(),
                            )),
                      Padding(
                        padding: const EdgeInsets.only(top: 30, bottom: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "bolver_most_loved_products",
                              style: AppTextstyle.bold.copyWith(
                                fontSize: 14,
                              ),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ).tr(),
                            Text(
                              "view_all",
                              style: AppTextstyle.regular.copyWith(
                                fontSize: 12,
                                color: AppColors.pinkColor,
                                decoration: TextDecoration.underline,
                                decorationThickness: 2,
                                decorationColor: AppColors.pinkColor,
                              ),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ).tr(),
                          ],
                        ),
                      ),
                      ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: 10,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          return const Padding(
                            padding: EdgeInsets.only(bottom: 20),
                            child: BolverProduct(),
                          );
                        },
                      )
                    ],
                  )
                ],
              ))
            ],
          ),
          Obx(() {
            return controller.searchText.isNotEmpty
                ? SearchResult()
                : const SizedBox();
          }),
        ],
      ),
    ));
  }
}
