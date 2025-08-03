import 'package:bolver/config/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class ProductShimmer extends StatelessWidget {
  const ProductShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Get.height / 1.9,
      width: Get.width,
      child: ListView.builder(
        itemCount: 4,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.only(left: 14),
            child: Container(
              height: Get.height / 1.9,
              width: Get.width / 1.7,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                /// TODO : 21-02-25 my add code remove
                 color: AppColors.blackColor.withOpacity(0.1),
                 // color: AppColors.blackColor.withValues(alpha: 0.1),
              ),
              child: Shimmer.fromColors(
                baseColor: Theme.of(context).cardColor,
                /// TODO : 21-02-25 my add code remove
                highlightColor: AppColors.blackColor.withOpacity(0.01),
                // highlightColor: AppColors.blackColor.withValues(alpha: 0.01),
                enabled: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      height: Get.height / 1.8,
                      width: Get.width / 1.7,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        /// TODO : 21-02-25 my add code remove
                         color: AppColors.blackColor.withOpacity(0.1),
                         // color: AppColors.blackColor.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
