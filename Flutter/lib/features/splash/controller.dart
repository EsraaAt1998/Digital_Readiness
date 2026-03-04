import 'package:get/get.dart';

import '../../core/config/app_builder.dart';

class SplashScreenController extends GetxController {
  loadData() async {
    await 4.seconds.delay();
    await Get.find<AppBuilder>().init();
  }

  @override
  void onInit() {
    loadData();
    super.onInit();
  }
}
