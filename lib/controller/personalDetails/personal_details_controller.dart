import 'dart:convert';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalDetailsController extends GetxController {
  RxBool isLoading = false.obs;
  RxString name = ''.obs;
  RxString firstName = ''.obs;
  RxString lastName = ''.obs;
  RxString phone = ''.obs;
  RxString email = ''.obs;
  RxString birthdate = ''.obs;
  RxString gender = ''.obs;
  RxString imageUrl = ''.obs;
  RxString streetAddress = ''.obs;
  RxString country = ''.obs;
  RxString city = ''.obs;
  RxString zip = ''.obs;
  RxString houseNo = ''.obs;
  RxString apartmentNo = ''.obs;

  getPersonalDetails() async {
    try {
      isLoading.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.personalDetails}");
      debugPrint("Personal Details Response: **********************$data");
      var result = jsonDecode(data);

      name.value = result['name'] ?? '';
      firstName.value = result['f_name'] ?? '';
      lastName.value = result['l_name'] ?? '';
      phone.value = result['phone'] ?? '';
      email.value = result['email'] ?? '';
      birthdate.value = result['birthdate'] ?? '';
      gender.value = result['gender'] ?? '';
      streetAddress.value = result['street_address'] ?? '';
      country.value = result['country'] ?? '';
      city.value = result['city'] ?? '';
      zip.value = result['zip'] ?? '';
      houseNo.value = result['house_no'] ?? '';
      apartmentNo.value = result['apartment_no'] ?? '';

      debugPrint("Personal Details Loaded Successfully");
    } catch (e) {
      debugPrint("Exception in getPersonalDetails: $e");
    } finally {
      isLoading.value = false;
    }
  }

  customInit() async {
    await getPersonalDetails();
  }
}
