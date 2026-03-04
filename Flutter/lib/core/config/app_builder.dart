import 'package:digital_readiness/core/routes/routes.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:get_storage/get_storage.dart';

import '../services/rest_api/api_service.dart';

class AppBuilder extends GetxService {
  final GetStorage box = GetStorage("app");

  String? token;

  Future<void> loadData() async {
    await GetStorage.init();
    token = box.read("token");
  }

  void setToken(String? token) {
    this.token = token;
   // Get.find<APIService>().setToken(token);
    Get.put(APIService()).setToken(token);
    if (token != null) {
      box.write("token", token);
    } else {
      box.remove("token");
    }
  }

  void logout() {
    setToken(null);
  }

  Future<void> init() async {
    await loadData();

    if (token == null) {
      Get.offNamed(Pages.login.value);
    } else {
      Get.offNamed(Pages.home.value);
    }
  }
}
