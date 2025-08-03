import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/search/search_controller.dart';
import 'package:bolver/view/search/search_detail_screen.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

import '../../controller/search/shimmer/common_shimmer_loader.dart';

class SearchProductScreen extends StatefulWidget {
  const SearchProductScreen({super.key});

  @override
  State<SearchProductScreen> createState() => _SearchProductScreenState();
}

class _SearchProductScreenState extends State<SearchProductScreen> {
  final controller = Get.put(SearchBolverController());
  // @override
  // void initState() {
  //   controller.customInit();
  //   super.initState();
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        "find_your_product",
      ),
      body: Padding(
        padding:
            const EdgeInsets.only(left: 16, right: 16, bottom: 30, top: 10),
        child: Column(
          children: [
            Row(
              children: [
                // Expanded(
                //   child: CommonTextfield(
                //     title: "",
                //     hintText: tr("search_product"),
                //     controller: TextEditingController(),
                //     /// TODO : 12-02-25 my add code remove
                //     borderColor: AppColors.blackColor.withOpacity(0.2),
                //     // borderColor: AppColors.blackColor.withValues(alpha: 0.2),
                //     isShow: false,
                //     prefix: Padding(
                //       padding: const EdgeInsets.all(12.0),
                //       child: CommonIcon(
                //         icon: AppImages.search,
                //         onTap: () {
                //
                //         },
                //       ),
                //     ),
                //   ),
                // ),
                Expanded(
                  child: CommonTextfield(
                    title: "",
                    hintText: tr("search_product"),
                    controller: controller.searchController.value,
                    borderColor: AppColors.blackColor.withOpacity(0.2),
                    isShow: false,
                    prefix: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: CommonIcon(
                        icon: AppImages.search,
                        onTap: () {
                          if (controller
                              .searchController.value.text.isNotEmpty) {
                            controller.getSearchByText(
                                controller.searchController.value.text);
                          }
                        },
                      ),
                    ),
                    onChange: (value) {
                      if (value.isNotEmpty) {
                        controller.getSearchByText(value);
                      } else {
                        controller.searchList
                            .clear(); // Agar user text hata de to list clear ho
                      }
                    },
                    // onSubmitted: (value) {
                    //   if (value.isNotEmpty) {
                    //     controller.getSearchByText(value);
                    //   }
                    // },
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
                    padding: const EdgeInsets.all(8),
                    child: CommonIcon(
                      icon: AppImages.scan,
                      onTap: () {},
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'recent',
                  style: AppTextstyle.medium.copyWith(
                    fontSize: 14,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
                InkWell(
                  onTap: () {
                    controller.searchList
                        .clear(); // Search history ko clear karega
                  },
                  child: Text(
                    'clear_history',
                    style: AppTextstyle.regular.copyWith(
                      fontSize: 12,
                      color: AppColors.lightBlackColor.withOpacity(0.7),
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ).tr(),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Expanded(
            //   child: ListView.builder(
            //     itemCount: 5,
            //     itemBuilder: (BuildContext context, int index) {
            //       return Padding(
            //         padding: const EdgeInsets.only(bottom: 25),
            //         child: Row(
            //           children: [
            //             CommonIcon(
            //               icon: AppImages.clock,
            //               onTap: () {},
            //             ),
            //             const SizedBox(width: 14),
            //             Expanded(
            //               child: Text(
            //                 "Makeup",
            //                 style: AppTextstyle.regular.copyWith(
            //                   fontSize: 16,
            //                   color: AppColors.lightBlackColor,
            //                 ),
            //                 textDirection: Get.locale == 'ar'
            //                     ? ui.TextDirection.rtl
            //                     : ui.TextDirection.ltr,
            //               ),
            //             ),
            //             CommonIcon(
            //               icon: AppImages.forward,
            //               onTap: () {},
            //               height: 15,
            //               width: 15,
            //             ),
            //           ],
            //         ),
            //       );
            //     },
            //   ),
            // ),
            Expanded(
              child: Obx(() {
                if (controller.isSearch.value) {
                  // Jab tak data load ho raha hai, shimmer show karega
                  return const CommonShimmerLoader();
                } else {
                  // Jab data load ho jaye tab actual list dikhao
                  return ListView.builder(
                    itemCount: controller.searchList.length,
                    itemBuilder: (BuildContext context, int index) {
                      var product = controller.searchList[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 25),
                        child: InkWell(
                          onTap: () {
                            Get.to(
                              SearchDetailScreen(
                                title: product["name"],
                              ),
                              transition: Transition.fadeIn,
                            );
                          },
                          child: Row(
                            children: [
                              CommonIcon(
                                icon: AppImages.clock,
                                onTap: () {},
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  product["name"] ?? "Unknown Product",
                                  style: AppTextstyle.regular.copyWith(
                                    fontSize: 16,
                                    color: AppColors.lightBlackColor,
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ),
                              ),
                              CommonIcon(
                                icon: AppImages.forward,
                                onTap: () {},
                                height: 15,
                                width: 15,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
