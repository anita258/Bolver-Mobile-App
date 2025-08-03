import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/utils/validation/validator.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonTextfield extends StatelessWidget {
  final String title;
  final String hintText;
  final TextEditingController controller;
  final bool isShow;
  final Widget? suffix;
  final Widget? prefix;
  final bool needValidation;
  final bool isPhoneNumberValidator;
  final bool isPasswordValidator;
  final String? validationMessage;
  final bool isEmailValidator;
  final Function(String)? onChange;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Color? borderColor;
  final VoidCallback? onTap;
final  Color? fillColor;
  final bool? filled;
  final int? maxLines;
  final Function(String)? onSubmitted;

  const CommonTextfield({
    super.key,
    required this.title,
    required this.controller,
    required this.isShow,
    this.suffix,
    this.prefix,
    required this.hintText,
    this.onChange,
    this.keyboardType,
    this.textInputAction,
    this.needValidation = false,
    this.isPhoneNumberValidator = false,
    this.isPasswordValidator = false,
    this.validationMessage,
    this.isEmailValidator = false,
    this.borderColor,
    this.onTap,
    this.onSubmitted, this.fillColor, this.filled, this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != ""
            ? Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Row(
                  children: [
                    Text(
                      title,
                      style: AppTextstyle.semiBold.copyWith(
                        fontSize: 16,
                      ),
                      textAlign: context.locale.languageCode == 'ar'
                          ? TextAlign.right
                          : TextAlign.left,
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                      // textDirection:  context.locale.languageCode=='ar' ?rDirection : lDirection,
                    ).tr(),
                    Text(
                      "*",
                      style: AppTextstyle.semiBold.copyWith(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              )
            : const SizedBox(),
        TextFormField(
          onTapOutside: (event) {
            FocusScope.of(context).unfocus();
          },
          onTap: onTap,
          validator: needValidation
              ? (v) {
                  return TextFieldValidation.validation(
                    isEmailValidator: isEmailValidator,
                    isPasswordValidator: isPasswordValidator,
                    isPhoneNumberValidator: isPhoneNumberValidator,
                    message: validationMessage,
                    value: v?.trim(),
                  );
                }
              : null,
          textInputAction: textInputAction,
          keyboardType: (title == 'address' || title == ('full_address'))
              ? TextInputType.multiline
              : keyboardType,
          maxLines: maxLines ?? ((title == 'address' || title == ('full_address')) ? 4 : 1),
          onChanged: onChange,
          onFieldSubmitted: onSubmitted,
          style: AppTextstyle.regular.copyWith(
            fontSize: 14,
          ),
          obscureText: isShow,
          controller: controller,

          decoration: InputDecoration(
            fillColor: fillColor,
            filled: filled,
            hintText: hintText,
            hintStyle: AppTextstyle.regular.copyWith(
              fontSize: 14,
              /// TODO : 21-02-25 my add code remove
              color: AppColors.blackColor.withOpacity(0.25),
              // color: AppColors.blackColor.withValues(alpha: 0.25),
            ),
            prefixIcon: prefix,
            suffixIcon: suffix,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: borderColor ?? AppColors.lightBlackColor,
              ),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: borderColor ?? AppColors.lightBlackColor,
              ),
            ),

          ),
        )
      ],
    );
  }
}
