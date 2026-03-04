import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ChatBotController extends GetxController {
  var messages = <Map<String, String>>[].obs;
  var textController = TextEditingController();

  List<Map<String, dynamic>> analysisData = [];
  var quickQuestions = <String>[].obs;

  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;

      final jsonString = await rootBundle.loadString('assets/data/chat.json');

      final data = json.decode(jsonString);

      analysisData = List<Map<String, dynamic>>.from(data["survey_data"]);

      quickQuestions.value =
          analysisData.map((e) => e["variable"].toString()).take(10).toList();

      messages.add({
        "sender": "bot",
        "text":
            "هذه قائمة البارامترات التي درسناها:\n${analysisData.map((e) => "- ${e["variable"]}").join("\n")}"
      });
    } catch (e) {
      messages.add({"sender": "bot", "text": "حدث خطأ أثناء تحميل البيانات"});
    } finally {
      isLoading.value = false;
    }
  }

  void sendMessage(String input) {
    if (input.trim().isEmpty) return;

    messages.add({"sender": "user", "text": input});
    textController.clear();
    Map<String, dynamic>? bestMatch;
    int highestScore = 0;

    final inputLower = input.toLowerCase();

    for (var item in analysisData) {
      final variable = item["variable"].toString().toLowerCase();
      final keywords = (item["keywords"] as List<dynamic>?)
          ?.map((k) => k.toString().toLowerCase())
          .toList();

      if (keywords == null) continue;

      int score = 0;

      // ✅ 1️⃣ تطابق كامل مع اسم المتغير
      if (inputLower.contains(variable)) {
        score += 100; // أولوية قصوى
      }

      // ✅ 2️⃣ تطابق كامل مع keyword (جملة كاملة)
      for (var keyword in keywords) {
        if (inputLower.contains(keyword)) {
          score += keyword.length; // كل ما كانت أطول، أعلى
        }
      }

      if (score > highestScore) {
        highestScore = score;
        bestMatch = item;
      }
    }

    String reply;

    if (bestMatch != null && highestScore > 0) {
      reply = "${bestMatch["variable"]}\n";
      reply += "${bestMatch["description"] ?? ""}";

      // ✅ إذا عنده values
      final values = bestMatch["values"] as List<dynamic>?;
      if (values != null && values.isNotEmpty) {
        reply += "القيم:\n";
        for (var val in values) {
          reply += "- ${val["category"]}: ${val["percentage"]}\n";
        }
      }

      // ✅ إذا عنده mean
      if (bestMatch["mean"] != null) {
        reply += "\nالمتوسط: ${bestMatch["mean"]}";
        reply += "\nالوسيط: ${bestMatch["median"]}";
        reply += "\nالانحراف المعياري: ${bestMatch["std"]}";
      }
    } else {
      reply = "لم يتم دراسة البند";
    }

    Future.delayed(const Duration(milliseconds: 300), () {
      messages.add({"sender": "bot", "text": reply});
    });
  }
}
