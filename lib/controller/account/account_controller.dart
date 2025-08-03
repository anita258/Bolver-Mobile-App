import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';

class AccountController extends GetxController {
  RxBool isLoading = false.obs;

  final firstNameController = TextEditingController().obs;
  final lastNameController = TextEditingController().obs;
  final emailController = TextEditingController().obs;
  final phoneController = TextEditingController().obs;
  final dobController = TextEditingController().obs;
  final genderController = TextEditingController().obs;
  final apartmentNumberController = TextEditingController().obs;
  final houseNumberController = TextEditingController().obs;
  final streetAddressController = TextEditingController().obs;
  final cityController = TextEditingController().obs;
  final countryController = TextEditingController().obs;
  final zipCodeController = TextEditingController().obs;

  void updatePersonalDetails(Map<String, dynamic> data) {
    firstNameController.value.text = data["firstName"] ?? "";
    lastNameController.value.text = data["lastName"] ?? "";
    emailController.value.text = data["email"] ?? "";
    phoneController.value.text = data["phone"] ?? "";
    dobController.value.text = data["birthdate"] ?? "";
    genderController.value.text = data["gender"] ?? "";
    streetAddressController.value.text = data["streetAddress"] ?? "";
    cityController.value.text = data["city"] ?? "";
    countryController.value.text = data["country"] ?? "";
    zipCodeController.value.text = data["zip"] ?? "";
    houseNumberController.value.text = data["houseNo"] ?? "";
    apartmentNumberController.value.text = data["apartmentNo"] ?? "";
  }

  Future<void> updateProfile() async {
    isLoading.value = true;
    Map<String, String> body = {
      'f_name': firstNameController.value.text,
      'l_name': lastNameController.value.text,
      'phone': phoneController.value.text,
      'email': emailController.value.text,
      'birthdate': dobController.value.text,
      'gender': genderController.value.text,
      'street_address': streetAddressController.value.text,
      'city': cityController.value.text,
      'country': countryController.value.text,
      'zip': zipCodeController.value.text,
      'house_no': houseNumberController.value.text,
      'apartment_no': apartmentNumberController.value.text,
    };

    try {
      var response = await RestServices.putDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.updateProfile}",
          body: body);

      debugPrint("Update Profile Response: **********************$response");

      if (response != "Something Went Wrong") {
        var result = jsonDecode(response);
        debugPrint("Profile updated successfully$result");
      } else {}
    } catch (e) {
      debugPrint("Exception in updateProfile: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
