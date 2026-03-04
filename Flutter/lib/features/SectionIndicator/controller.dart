import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class IndicatorController extends GetxController {
  var indicators = <Map<String, dynamic>>[].obs;
  var overallIndex = <String, dynamic>{}.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadIndicators();
  }

  Future<void> loadIndicators() async {
    try {
      isLoading.value = true;
      final jsonString = await rootBundle.loadString('assets/data/chat.json');
      final data = json.decode(jsonString);

    
      indicators.value = List<Map<String, dynamic>>.from(data["survey_data"]
          .where((v) => v["variable"].toString().startsWith("مؤشر") && v["variable"] != "مؤشر الجاهزية الرقمية الكلي"));

      overallIndex.value =
          data["survey_data"].firstWhere((v) => v["variable"] == "مؤشر الجاهزية الرقمية الكلي");
    } catch (e) {
      indicators.clear();
      overallIndex.clear();
      print("Error loading indicators: $e");
    } finally {
      isLoading.value = false;
    }
  }
}