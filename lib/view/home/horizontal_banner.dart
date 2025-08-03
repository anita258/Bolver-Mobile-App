import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/view/home/product_from_banner.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HorizontalBanner extends StatelessWidget {
  final double? height;
  final String? image;
  final List list;
  const HorizontalBanner(
      {super.key, this.height, this.image, required this.list});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: list.length,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (BuildContext context, int index) {
        print("Itemr====${list[index]}");
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              // Base image with BoxFit.cover for better scaling and no distortion
              CustomImageWidget(
                isBanner: true,
                image: list[index]['banner_full_url']['path'],
                width: Get.width,
                height: height ?? Get.height / 4,
                fit: BoxFit.cover, // Ensures the image covers the space well
              ),

              Padding(
                padding:
                    EdgeInsets.only(left: Get.width / 1.8, right: 16, top: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      list[index]['title'],
                      style: AppTextstyle.bold.copyWith(
                        fontSize: 18,
                      ),
                      textAlign: TextAlign.end,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      list[index]['description'],
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        Get.to(
                          BannerProductScreen(
                            id: list[index]['id'],
                          ),
                          transition: Transition.fadeIn,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "${list[index]['button_text']}",
                            style: AppTextstyle.medium.copyWith(
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward,
                            color: AppColors.blackColor,
                            size: 24,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
