// ignore_for_file: unnecessary_null_comparison, depend_on_referenced_packages

import 'dart:async';
import 'dart:convert';
import 'package:bolver/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class RestServices {
  static String? endPointUrl;

  static Future<Map<String, String>> _getHeaders() async {
    debugPrint('token===>${storage!.read('token')}');
    String? token = storage!.read('token');
    debugPrint("Locle===: ${Get.locale}");
    return storage!.read('token') != null
        ? {
            'Accept': 'application/json',
            "Authorization": "Bearer ${storage!.read('token')}",
            "Accept-Language": Get.locale == const Locale("ar") ? "sa" : "en"
          }
        : {
            'Accept': 'application/json',
            "Accept-Language": Get.locale == const Locale("ar") ? "sa" : "en"
          };
  }

  // static Future<String> getDioHttpMethod({
  //   required String url,
  // }) async {
  //   debugPrint("APiURl====$url");
  //
  //   try {
  //     final headers = await _getHeaders();
  //     var response = await http.get(
  //       Uri.parse(url),
  //       headers: headers,
  //     );
  //
  //     debugPrint("Status Code====${response.statusCode}");
  //     if (response.statusCode == 200) {
  //       debugPrint("Response Data====${response.body}");
  //       return response.body;
  //     } else {
  //       return "Something Went Wrong";
  //     }
  //   } catch (error) {
  //     debugPrint("Error=====$error");
  //     return "Something Went Wrong";
  //   }
  // }

  static Future<String> getDioHttpMethod({
    required String url,
    bool includeHeaders = false, // Flag to decide whether to include headers
  }) async {
    debugPrint("API URL: $url");

    try {
      Map<String, String>? headers;
      Map<String, String> acceptHeaders = {
        'Accept': 'application/json',
        "Accept-Language": Get.locale == const Locale("ar") ? "sa" : "en"
      };
      if (!includeHeaders) {
        headers = await _getHeaders();
        debugPrint("headers: $headers");
      } else {
        headers = acceptHeaders;
        debugPrint("headers: $headers");
      }

      var response = await http.get(
        Uri.parse(url),
        headers: headers, // Will be null if includeHeaders is false
      );
      debugPrint("headers===>$headers");
      debugPrint("Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        debugPrint("Response Data: ${response.body}");
        return response.body;
      } else {
        return "Something Went Wrong";
      }
    } catch (error) {
      debugPrint("Error: $error");
      return "Something Went Wrong";
    }
  }

  static Future<String> postDioHttpMethod({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    debugPrint("APiURl====$url");

    try {
      final headers = await _getHeaders();
      var response =
          await http.post(Uri.parse(url), headers: headers, body: body);
      debugPrint("Status Code====${response.statusCode}");
      debugPrint("body====$body");
      debugPrint("body1====${response.body}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("Response Data====${response.body}");
        return response.body;
      } else {
        return "Something Went Wrong";
      }
    } catch (error) {
      debugPrint("Error=====$error");
      return "Something Went Wrong";
    }
  }

  static Future<String> postDioWithoutBodyHttpMethod(
      {required String url}) async {
    debugPrint("APiURl====$url");

    try {
      final headers = await _getHeaders();
      var response = await http.post(Uri.parse(url), headers: headers);
      debugPrint("Status Code====${response.statusCode}");

      debugPrint("body1====${response.body}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("Response Data====${response.body}");
        return response.body;
      } else {
        return "Something Went Wrong";
      }
    } catch (error) {
      debugPrint("Error=====$error");
      return "Something Went Wrong";
    }
  }

  static Future postFormData({
    required String url,
    required var body,
  }) async {
    try {
      final headers = await _getHeaders();

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields.addAll(body);

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      debugPrint("Status code======${response.statusCode}");
      debugPrint("url======$url");
      debugPrint("body=========$body");
      if (response.statusCode == 200) {
        var data = jsonDecode(await response.stream.bytesToString());

        debugPrint("Data=========$data");
        return data;
      } else {
        var data = jsonDecode(await response.stream.bytesToString());
        debugPrint("Data=======???==$data");
        return data;
      }
    } catch (e) {
      debugPrint("Exception===$e");
      return "Something Went Wrong";
    }
  }

  static Future<String> putDioHttpMethod({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    debugPrint("APiURl====$url");

    try {
      final headers = await _getHeaders();
      var response = await http.put(
        Uri.parse(url),
        headers: headers,
        body: body != null ? jsonEncode(body) : null,
      );

      debugPrint("Status Code====${response.statusCode}");
      if (response.statusCode == 200) {
        debugPrint("Response Data====${response.body}");
        return response.body;
      } else {
        return "Something Went Wrong";
      }
    } catch (error) {
      debugPrint("Error=====$error");
      return "Something Went Wrong";
    }
  }

  static Future<String> deleteDioHttpMethod({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    debugPrint("APiURl====$url");

    try {
      final headers = await _getHeaders();
      var response =
          await http.delete(Uri.parse(url), headers: headers, body: body);

      debugPrint("Status Code====${response.statusCode}");
      debugPrint("Body====$body");
      if (response.statusCode == 200 || response.statusCode == 204) {
        debugPrint("Response Data====${response.body}");
        return response.body;
      } else {
        return "Something Went Wrong";
      }
    } catch (error) {
      debugPrint("Error=====$error");
      return "Something Went Wrong";
    }
  }

  static Future<String> deleteWithoutBodyDioHttpMethod({
    required String url,
  }) async {
    debugPrint("APiURl====$url");

    try {
      final headers = await _getHeaders();
      var response = await http.delete(Uri.parse(url), headers: headers);

      debugPrint("Status Code====${response.statusCode}");

      if (response.statusCode == 200 || response.statusCode == 204) {
        debugPrint("Response Data====${response.body}");
        return response.body;
      } else {
        return "Something Went Wrong";
      }
    } catch (error) {
      debugPrint("Error=====$error");
      return "Something Went Wrong";
    }
  }
}
