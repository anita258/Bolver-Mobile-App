import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/review/review_controller.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class WriteReviewScreen extends StatefulWidget {
  const WriteReviewScreen({super.key});

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  final ReviewController controller = Get.put(ReviewController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: appBar(
          "Write Review",
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Overall Rating",
                      style: AppTextstyle.semiBold.copyWith(
                        fontSize: 16,
                        color: AppColors.blackColor,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < controller.rating.value
                              ? Icons.star
                              : Icons.star,
                          color: index < controller.rating.value
                              ? AppColors.blackColor
                              : AppColors.lightGreyColor,
                          size: 40,
                        ),
                        onPressed: () {
                          controller.updateRating(index + 1);
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CommonTextfield(
                title: 'Name',
                hintText: '',
                controller: controller.nameController.value,
                isShow: false,
                needValidation: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CommonTextfield(
                title: 'Review',
                hintText: 'Write your review here...',
                controller: controller.nameController.value,
                isShow: false,
                needValidation: true,
              ),
            ),
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Container(
          width: double.infinity,
          height: 70,
          padding: const EdgeInsets.only(right: 16, left: 16, bottom: 20),
          child: CommonButton(
            title: "Submit Review",
            bgColor: Colors.black,
            textColor: AppColors.whiteColor,
            textSize: 16,
            ontap: () {
              Get.to(
                (),
                transition: Transition.fadeIn,
              );
            },
          ),
        ));
  }
}
