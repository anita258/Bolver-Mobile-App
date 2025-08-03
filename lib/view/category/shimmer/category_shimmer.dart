import 'package:bolver/config/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class CategoryListShimmerWidget extends StatelessWidget {
  const CategoryListShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5, // Show 6 shimmer placeholders
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 00,vertical: 16),
          child: Shimmer.fromColors(
            baseColor: Theme.of(context).cardColor,
            highlightColor: Colors.grey[300]!,
            child: Container(
              height: Get.height / 6,
              width: Get.width,
              decoration: const BoxDecoration(
                color: AppColors.whiteColor,
              ),
            ),
          ),
        );
      },
    );
  }
}
