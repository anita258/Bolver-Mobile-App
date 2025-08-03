import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/view/search/search_detail_screen.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;
import '../../controller/search/search_controller.dart';

//
// class SearchResult extends StatelessWidget {
//
//   final SearchBolverController controller = Get.find<SearchBolverController>();
//    SearchResult({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(right: 75, top: 120, left: 16),
//       child: Container(
//         decoration: BoxDecoration(
//           color: AppColors.whiteColor,
//           boxShadow: [
//             BoxShadow(
//               /// TODO : 12-02-25 my add code remove
//               color: AppColors.blackColor.withOpacity(0.08),
//               // color: AppColors.blackColor.withValues(alpha: 0.08),
//               blurRadius: 2,
//               offset: const Offset(0, 2),
//             )
//           ],
//         ),
//         height: Get.height / 2.5,
//         child: ListView.builder(
//           itemCount: 5,
//           itemBuilder: (BuildContext context, int index) {
//             return GestureDetector(
//               behavior: HitTestBehavior.translucent,
//               onTap: () {
//                 Get.to(
//                   const SearchDetailScreen(),
//                   transition: Transition.fadeIn,
//                 );
//               },
//               child: Padding(
//                 padding: const EdgeInsets.only(bottom: 25, left: 16, right: 16),
//                 child: Row(
//                   children: [
//                     CommonIcon(
//                       icon: AppImages.clock,
//                       onTap: () {},
//                     ),
//                     const SizedBox(width: 14),
//                     Expanded(
//                       child: Text(
//                         "Makeup",
//                         style: AppTextstyle.regular.copyWith(
//                           fontSize: 16,
//                           color: AppColors.lightBlackColor,
//                         ),
//                         textDirection: Get.locale == 'ar'
//                             ? ui.TextDirection.rtl
//                             : ui.TextDirection.ltr,
//                       ),
//                     ),
//                     CommonIcon(
//                       icon: AppImages.forward,
//                       onTap: () {},
//                       height: 15,
//                       width: 15,
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
//
class SearchResult extends StatelessWidget {
  final SearchBolverController controller = Get.find<SearchBolverController>();

  SearchResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 75, top: 120, left: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          boxShadow: [
            BoxShadow(
              color: AppColors.blackColor.withOpacity(0.08),
              blurRadius: 2,
              offset: const Offset(0, 2),
            )
          ],
        ),
        height: Get.height / 2.5,
        child: Obx(() {
          return ListView.builder(
            itemCount: controller.searchList.length,
            itemBuilder: (BuildContext context, int index) {
              var item = controller.searchList[index]; // API se aane wala data

              return GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  Get.to(
                    SearchDetailScreen(
                      title: item["name"],
                    ), // Data pass karein
                    transition: Transition.fadeIn,
                  );
                },
                child: Padding(
                  padding:
                      const EdgeInsets.only(bottom: 25, left: 16, right: 16),
                  child: Row(
                    children: [
                      CommonIcon(
                        icon: AppImages.clock,
                        onTap: () {},
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          item["name"], // API se aaya text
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
        }),
      ),
    );
  }
}
