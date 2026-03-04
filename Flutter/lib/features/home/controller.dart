import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController {

  var axisIndicators = <Map<String, dynamic>>[].obs;
  var overallIndex = <String, dynamic>{}.obs;
  var charts = <String, dynamic>{}.obs;

  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadReadinessData();
  }

  Future<void> loadReadinessData() async {
    try {
      isLoading.value = true;

      final String jsonString =
          await rootBundle.loadString('assets/data/chat.json');

      final Map<String, dynamic> data = json.decode(jsonString);

      if (data["overall_index"] != null) {
        overallIndex.value = Map<String, dynamic>.from(data["overall_index"]);
      }

      if (data["axis_indicators"] != null) {
        axisIndicators.value =
            List<Map<String, dynamic>>.from(data["axis_indicators"]);
      }

      if (data["charts"] != null) {
        charts.value = Map<String, dynamic>.from(data["charts"]);
      }

    } catch (e) {
      print("Error loading JSON: $e");
      axisIndicators.clear();
      overallIndex.clear();
      charts.clear();
    } finally {
      isLoading.value = false;
    }
  }
}