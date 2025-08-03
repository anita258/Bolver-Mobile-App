import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/view/home/product_from_banner.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerticalBanner extends StatelessWidget {
  final double? height;
  final String? image;
  final List list;

  const VerticalBanner({
    super.key,
    this.height,
    this.image,
    required this.list,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Get.width,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: list.length,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          final item = list[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CustomImageWidget(
                    isBanner: true,
                    image: item['photo_label'],
                    width: Get.width,
                    height: Get.height / 3.2,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding:
                  EdgeInsets.only(left: 16, right: Get.width / 6, top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTextContainer(item['title']??'', AppTextstyle.bold, 16),
                      const SizedBox(height: 8),
                      _buildTextContainer(
                          item['sub_title']??"", AppTextstyle.medium, 14),
                      const SizedBox(height: 5),
                      _buildTextContainer(
                          item['sub_title_2']??'', AppTextstyle.regular, 12),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 30,
                        width: Get.width / 2.7,
                        child: CommonButton(
                          title: item['button_text']??"",
                          ontap: () {
                            Get.to(
                              BannerProductScreen(
                                id: item['id']??"",
                              ),
                              transition: Transition.fadeIn,
                            );
                          },
                          textSize: 12,
                          radius: 4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// **Reusable Text Container with Gradient Background**
  Widget _buildTextContainer(String text, TextStyle style, double fontSize) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.blackColor.withOpacity(0.1),
            AppColors.blackColor.withOpacity(0.2),
          ],
        ),
      ),
      padding: const EdgeInsets.all(4),
      child: Text(
        text,
        style: style.copyWith(fontSize: fontSize, color: AppColors.whiteColor),
      ),
    );
  }
}