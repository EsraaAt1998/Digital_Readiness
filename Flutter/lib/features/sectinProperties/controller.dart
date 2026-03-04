import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class PropertiesController extends GetxController {
  var variables = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadVariables();
  }

  Future<void> loadVariables() async {
    try {
      isLoading.value = true;
      final jsonString = await rootBundle.loadString('assets/data/chat.json');
      final data = json.decode(jsonString);

      // ديموغرافية + استخدام
      variables.value =
          List<Map<String, dynamic>>.from(data["survey_data"].where((v) => [
                "الفئة العمرية",
                "المستوى التعليمي",
                "مكان الإقامة",
                "استخدام الإنترنت",
                "استخدام التطبيقات",
                "أنواع التطبيقات الرقمية"
              ].contains(v["variable"])));
    } catch (e) {
      variables.clear();
      print("Error loading variables: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
