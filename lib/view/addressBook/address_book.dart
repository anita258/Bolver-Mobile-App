// ignore_for_file: library_private_types_in_public_api, unrelated_type_equality_checks
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/address/address_book_controller.dart';
import 'package:bolver/view/addressBook/edit_address.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_button.dart';
import 'dart:ui' as ui;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../widgets/logout_dialog.dart';

class AddressBookScreen extends StatefulWidget {
  final bool isCheckAddress;
  const AddressBookScreen({super.key, this.isCheckAddress = false});

  @override
  _AddressBookScreenState createState() => _AddressBookScreenState();
}

class _AddressBookScreenState extends State<AddressBookScreen> {
  final addressBookController = Get.put(AddressBookController());
  @override
  void initState() {
    addressBookController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        'address_book',
      ),
      body: Obx(() {
        if (addressBookController.isBillingAddress.value) {
          return ListView.builder(
            padding: const EdgeInsets.only(top: 16),
            physics: const BouncingScrollPhysics(),
            itemCount: 5, // Number of shimmer items to show
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.grey.withOpacity(0.4),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        } else {
          return ListView.builder(
            padding: const EdgeInsets.only(top: 16),
            physics: const BouncingScrollPhysics(),
            itemCount: addressBookController.billingAddressList.length + 1,
            itemBuilder: (BuildContext context, int index) {
              if (index == addressBookController.billingAddressList.length) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: Column(
                    children: [
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            Get.to(
                              const EditAddressDetailsScreen(
                                  editAddressBook: false),
                              transition: Transition.fadeIn,
                            )?.then(
                              (value) {
                                addressBookController.customInit();
                              },
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'add_address',
                                style: AppTextstyle.semiBold.copyWith(
                                    fontSize: 16,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w400),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ).tr(),
                              const SizedBox(
                                width: 10,
                              ),
                              Image.asset(
                                AppImages.add,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      widget.isCheckAddress
                          ? CommonButton(
                              title: 'apply',
                              ontap: () {
                                Get.back();
                              },
                            )
                          : const SizedBox(),
                    ],
                  ),
                );
              }
              final address = addressBookController.billingAddressList[index];
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Image.asset(AppImages.user),
                                const SizedBox(width: 10),
                                Text(
                                  address['contact_person_name'],
                                  style: AppTextstyle.semiBold.copyWith(
                                    fontSize: 14,
                                    color: AppColors.blackColor,
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                        255, 255, 248, 248),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    address['address_type'] ?? "",
                                    style: AppTextstyle.regular.copyWith(
                                      fontSize: 14,
                                      color: AppColors.blackColor,
                                    ),
                                    textDirection: Get.locale == 'ar'
                                        ? ui.TextDirection.rtl
                                        : ui.TextDirection.ltr,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Image.asset(AppImages.location),
                                const SizedBox(width: 8),
                                Expanded(
                                    child: Text(
                                  address['address'],
                                  style: AppTextstyle.regular.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.blackColor,
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                  textAlign: context.locale.languageCode == 'ar'
                                      ? TextAlign.right
                                      : TextAlign.left,
                                )),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Image.asset(AppImages.email),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    address['email'],
                                    style: AppTextstyle.regular.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.blackColor,
                                    ),
                                    textDirection: Get.locale == 'ar'
                                        ? ui.TextDirection.rtl
                                        : ui.TextDirection.ltr,
                                    textAlign:
                                        context.locale.languageCode == 'ar'
                                            ? TextAlign.right
                                            : TextAlign.left,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(AppImages.phone),
                                    const SizedBox(width: 8),
                                    Text(
                                      address['phone'],
                                      style: AppTextstyle.regular.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.blackColor,
                                      ),
                                      textDirection: Get.locale == 'ar'
                                          ? ui.TextDirection.rtl
                                          : ui.TextDirection.ltr,
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Get.to(
                                          EditAddressDetailsScreen(
                                            editAddressBook: true,
                                            item: address,
                                          ),
                                          transition: Transition.fadeIn,
                                        )?.then(
                                          (value) {
                                            addressBookController.customInit();
                                          },
                                        );
                                      },
                                      child: Image.asset(AppImages.editLight),
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Get.dialog(
                                          AlertDialog(
                                            contentPadding: EdgeInsets.zero,
                                            content: LogoutDialog(
                                              titleText: "delete_address",
                                              descriptionText:
                                                  "confirm_delete_address",
                                              onTap: () {
                                                debugPrint(
                                                    'remove id=====>${address['id']}');
                                                addressBookController
                                                    .deleteDateBillingAddress(
                                                        "${address['id']}");
                                              },
                                              cancelOnTap: () {
                                                Get.back();
                                              },
                                              buttonText: "delete",
                                              image: AppImages.alert,
                                            ),
                                          ),
                                        );
                                        debugPrint(
                                            'remove id=====>${address['id']}');
                                        // addressBookController.deleteDateBillingAddress("${address['id']}");
                                      },
                                      child: Image.asset(AppImages.delete),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Get.locale == const Locale('ar')
                          ? Alignment.topLeft
                          : Alignment.topRight,
                      child: Radio<int>(
                        value: index,
                        groupValue: addressBookController.selectedAddressIndex,
                        onChanged: (int? value) {
                          setState(() {
                            addressBookController.selectedAddressIndex = value!;
                          });
                          addressBookController.addresses.clear();
                          addressBookController.addresses.add(address);
                          addressBookController.selectAddress(value!);
                        },
                        activeColor: AppColors.blackColor,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }
      }),
    );
  }
}
