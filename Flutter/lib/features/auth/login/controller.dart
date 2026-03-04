import 'package:digital_readiness/core/config/app_builder.dart';
import 'package:digital_readiness/core/routes/routes.dart';
import 'package:digital_readiness/core/services/rest_api/api_service.dart';
import 'package:digital_readiness/core/services/rest_api/constants/end_points.dart';
import 'package:digital_readiness/core/services/rest_api/models/request.dart';
import 'package:digital_readiness/core/services/rest_api/models/response_model.dart';
import 'package:digital_readiness/core/style/repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPageController extends GetxController {
  AppBuilder appBuilder = Get.find();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController username, password;

  @override
  onInit() {
    username = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  onClose() {
    username.dispose();
    password.dispose();
    super.onClose();
  }

  confirm() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.login,
        method: RequestMethod.Post,
        body: {
          "username": username.text,
          "password": password.text,
        },
      ),
    );
    if (response.success) {
      appBuilder.setToken(response.data['access_token']);
      Get.offNamed(Pages.home.value);
    } else {
      Get.snackbar(
        "Failed",
        "The userName or Password is wrong",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.white, // لون الخلفية
        colorText: Colors.black, // لون النص

        icon: Icon(Icons.error, color: Colors.redAccent),
        // مهم جدًا: إذا Web، تأكد أن overlayEntry موجود
        overlayBlur: 0,
      );
    }
  }
}
