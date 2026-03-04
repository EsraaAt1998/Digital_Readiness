import 'package:digital_readiness/core/config/app_builder.dart';
import 'package:digital_readiness/core/routes/routes.dart';
import 'package:digital_readiness/core/services/rest_api/api_service.dart';
import 'package:digital_readiness/core/services/rest_api/constants/end_points.dart';
import 'package:digital_readiness/core/services/rest_api/models/request.dart';
import 'package:digital_readiness/core/services/rest_api/models/response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AppBuilder appBuilder = Get.find();

  late TextEditingController username, password, firstName, lastName;
  @override
  onInit() {
    username = TextEditingController();
    password = TextEditingController();
    firstName = TextEditingController();
    lastName = TextEditingController();

    super.onInit();
  }

  @override
  onClose() {
    username.dispose();
    password.dispose();
    firstName.dispose();
    lastName.dispose();

    super.onClose();
  }

  confirm() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.register,
        method: RequestMethod.Post,
        body: {
          "username": username.text,
          "password": password.text,
          "firstName": firstName.text,
          "lastName": lastName.text,
        },
      ),
    );

    if (response.success) {
      Get.toNamed(Pages.home.value);
    } else {
      Get.snackbar(
        "Error",
        response.message,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.white,
        colorText: Colors.black,
        icon: Icon(Icons.error, color: Colors.redAccent),
         overlayBlur: 0,
      );
    }
  }
}
