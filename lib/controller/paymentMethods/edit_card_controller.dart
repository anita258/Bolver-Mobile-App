import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardController extends GetxController {
  var cardHolderName = 'Amanda Victor'.obs;
  var cardNumber = '1234 1234 1234 1234'.obs;
  final cardNumberController =
      TextEditingController(text: '1234 1234 1234 1234').obs;
  final cardHolderNameController =
      TextEditingController(text: 'Amanda Victor').obs;
      final expiryDateController =
      TextEditingController(text: '02/26').obs;
  final securityCodeController =
      TextEditingController(text: '345').obs;

  var expiryDate = '02/26'.obs;
}
