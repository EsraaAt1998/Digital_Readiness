import 'package:digital_readiness/core/style/style.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'core/config/app_builder.dart';
import 'core/routes/routes.dart';

void main() async {
  Get.put(AppBuilder());
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'digital_readiness',
      theme: AppStyle.theme,
      //
      initialRoute: '/',
      unknownRoute: AppRouting.unknownRoute,
      getPages: AppRouting.routes,
    );
  }
}
