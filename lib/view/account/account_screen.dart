// ignore_for_file: unrelated_type_equality_checks

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/auth/signin_controller.dart';
import 'package:bolver/controller/personalDetails/personal_details_controller.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/account/my_wishlist_screen.dart';
import 'package:bolver/view/auth/signin_screen.dart';
import 'package:bolver/view/contactUs/contact_us_screen.dart';
import 'package:bolver/view/faq/faqs.dart';
import 'package:bolver/view/addressBook/address_book.dart';
import 'package:bolver/view/account/my_orders_screen.dart';
import 'package:bolver/view/helpCenter/help_center_screen.dart';
import 'package:bolver/view/home/notfication_screen.dart';
import 'package:bolver/view/paymentMethod/payment_Method_Screen.dart';
import 'package:bolver/view/personalDetails/personal_details_screen.dart';
import 'package:bolver/widgets/common_account_option.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/logout_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final signinController = Get.put(SigninController());
  final personalDetailsController = Get.put(PersonalDetailsController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: storage!.read('token') != null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 60,
                  width: Get.width,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    boxShadow: [
                      BoxShadow(
                        /// TODO : 21-02-25 my add code remove
                        color: AppColors.blackColor.withOpacity(0.08),
                        // color: AppColors.blackColor.withValues(alpha: 0.08),
                        blurRadius: 2,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'account',
                      style: AppTextstyle.semiBold.copyWith(fontSize: 22),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    children: [
                      buildSection(
                        children: [
                          CommonAccountRow(
                            imagePath: AppImages.orders,
                            title: 'my_order',
                            onTap: () {
                              Get.to(
                                const MyOrdersScreen(),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                        ],
                      ),
                      buildSection(
                        children: [
                          CommonAccountRow(
                            imagePath: AppImages.userDetails,
                            title: 'account_detail',
                            onTap: () {
                              Get.to(
                                PersonalDetailsScreen(
                                    controller: personalDetailsController),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                          CommonAccountRow(
                            imagePath: AppImages.favoriteBlack,
                            title: 'my_wishlist',
                            onTap: () {
                              Get.to(
                                const MyWishlistScreen(),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                          CommonAccountRow(
                            imagePath: AppImages.addressBook,
                            title: 'address_book',
                            onTap: () {
                              Get.to(
                                const AddressBookScreen(),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                          CommonAccountRow(
                            imagePath: AppImages.paymentCard,
                            title: 'payment_method',
                            onTap: () {
                              Get.to(
                                PaymentMethodsScreen(),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                        ],
                      ),
                      buildSection(
                        children: [
                          CommonAccountRow(
                            imagePath: AppImages.faq,
                            title: 'faq',
                            onTap: () {
                              Get.to(
                                const FaqsScreen(),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                          CommonAccountRow(
                            imagePath: AppImages.notification,
                            title: 'notification',
                            onTap: () {
                              Get.to(
                                const NotficationScreen(),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                          CommonAccountRow(
                            imagePath: AppImages.helpCenter,
                            title: 'help_center',
                            onTap: () {
                              Get.to(
                                const HelpCenterScreen(),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                          CommonAccountRow(
                            imagePath: AppImages.contactUs,
                            title: 'contact_us',
                            onTap: () {
                              Get.to(
                                const ContactUsScreen(),
                                transition: Transition.fadeIn,
                              );
                            },
                          ),
                        ],
                      ),
                      buildSection(
                        children: [
                          CommonAccountRow(
                            imagePath: AppImages.logout,
                            title: 'logout',
                            onTap: () async {
                              Get.dialog(
                                AlertDialog(
                                  contentPadding: EdgeInsets.zero,
                                  content: LogoutDialog(
                                    titleText: "logout",
                                    descriptionText: "log_out_text",
                                    onTap: () async {
                                      Get.back();
                                      await signinController.logout();
                                    },
                                    cancelOnTap: () {
                                      Get.back();
                                    },
                                    buttonText: "yes",
                                    image: AppImages.alert,
                                  ),
                                ),
                              );
                            },
                            iconColor: AppColors.redColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: CommonButton(
                  title: 'login',
                  ontap: () async {
                    Get.offAll(
                      const SigninScreen(),
                      transition: Transition.fadeIn,
                    );
                  },
                ),
              ),
            ),
    );
  }

  Widget buildSection({required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 26),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            /// TODO : 21-02-25 my add code remove
            color: AppColors.blackColor.withOpacity(0.05),
            // color: AppColors.blackColor.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}
