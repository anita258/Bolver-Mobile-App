import 'package:bolver/config/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CategoryShimmerWidget extends StatelessWidget {
  const CategoryShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: ListView.builder(
        itemCount: 4,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.only(left: 14),
            child: SizedBox(
              height: 50,
              child: Container(
                width: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  /// TODO : 21-02-25 my add code remove
                  color: AppColors.blackColor.withOpacity(0.1),
                  // color: AppColors.blackColor.withValues(alpha: 0.1),
                ),
                child: Shimmer.fromColors(
                  baseColor: Theme.of(context).cardColor,
                  highlightColor: Colors.grey[300]!,
                  enabled: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          /// TODO : 21-02-25 my add code remove
                          color: AppColors.blackColor.withOpacity(0.1),
                          // color: AppColors.blackColor.withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
