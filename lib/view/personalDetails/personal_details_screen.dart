import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/personalDetails/personal_details_controller.dart';
import 'package:bolver/view/personalDetails/edit_personal_details.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class PersonalDetailsScreen extends StatefulWidget {
  final PersonalDetailsController controller;
  const PersonalDetailsScreen({super.key, required this.controller});

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {
  @override
  void initState() {
    widget.controller.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar('person_detail'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Obx(
          () => widget.controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailsContainer(),
                    const SizedBox(height: 116),
                    _buildEditButton(),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildEditButton() {
    return GestureDetector(
      onTap: () => Get.to(
        () => const EditPersonalDetailsScreen(),
        arguments: {
          "firstName": widget.controller.firstName.value,
          "lastName": widget.controller.lastName.value,
          "phone": widget.controller.phone.value,
          "email": widget.controller.email.value,
          "birthdate": widget.controller.birthdate.value,
          "gender": widget.controller.gender.value,
          "streetAddress": widget.controller.streetAddress.value,
          "city": widget.controller.city.value,
          "country": widget.controller.country.value,
          "zip": widget.controller.zip.value,
          "houseNo": widget.controller.houseNo.value,
          "apartmentNo": widget.controller.apartmentNo.value,
        },
        transition: Transition.fadeIn,
      ),
      child: Container(
        width: 353,
        height: 50,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          border: Border.all(color: AppColors.blackColor, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'edit_details',
              style: AppTextstyle.regular.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.blackColor),
            ).tr(),
            const SizedBox(width: 10),
            Image.asset(AppImages.edit, fit: BoxFit.fill),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsContainer() {
    return Container(
      width: 353,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildDetailRow('full_name', widget.controller.name.value),
          const SizedBox(height: 16),
          buildDetailRow('email', widget.controller.email.value),
          const SizedBox(height: 16),
          buildDetailRow('phone_number', widget.controller.phone.value),
          const SizedBox(height: 16),
          buildDetailRow('dob', widget.controller.birthdate.value),
          const SizedBox(height: 16),
          buildDetailRow('gender', widget.controller.gender.value),
          const SizedBox(height: 16),
          buildDetailRow('address', getFormattedAddress()),
        ],
      ),
    );
  }

  String getFormattedAddress() {
    final addressParts = [
      widget.controller.apartmentNo.value,
      widget.controller.houseNo.value,
      widget.controller.streetAddress.value,
      widget.controller.city.value,
      widget.controller.country.value,
      widget.controller.zip.value
    ].where((part) => part.isNotEmpty).toList();

    debugPrint("Address Parts: $addressParts");
    return addressParts.isNotEmpty ? addressParts.join(", ") : "N/A";
  }
}

Widget buildDetailRow(String title, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Text(
            title,
            style: AppTextstyle.regular.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: AppColors.grayColor,
            ),
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          ).tr(),
          Text(
            ":",
            style: AppTextstyle.regular.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: AppColors.grayColor,
            ),
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          ).tr(),
        ],
      ),
      const SizedBox(height: 4),
      Text(
        value,
        style: AppTextstyle.regular.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.blackColor,
        ),
        textDirection:
            Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
      ),
    ],
  );
}
