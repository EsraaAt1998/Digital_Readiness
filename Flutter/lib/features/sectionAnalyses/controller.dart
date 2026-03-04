import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AnalysisController extends GetxController {
  var analysisData = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadAnalysisData();
  }

  Future<void> loadAnalysisData() async {
    try {
      isLoading.value = true;
      final String jsonString =
          await rootBundle.loadString('assets/data/chat.json');
      final jsonData = json.decode(jsonString);
      final List<String> allowedVariables = [
        "استقرار الكهرباء",
        "جودة الإنترنت",
        "المعرفة بالتطبيقات",
        "توفير الوقت والجهد",
        "العائق المالي",
        "الثقة بحماية البيانات",
        "الشعور بالأمان",
        "التفضيل الرقمي",
        "الاستعداد للاستمرار",
        "تحديات استخدام التطبيقات الرقمية",
        "العامل الأكثر أهمية لنجاح التطبيقات الرقمية",
      ];

      analysisData.value = List<Map<String, dynamic>>.from(
          jsonData["survey_data"]
              .where((item) => allowedVariables.contains(item["variable"])));
    } catch (e) {
      print("Error loading analysis data: $e");
      analysisData.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
