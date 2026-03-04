import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:digital_readiness/core/style/repo.dart';
import 'controller.dart';

class AnalysisPage extends StatelessWidget {
  const AnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AnalysisController());

    return Scaffold(
      backgroundColor: StyleRepo.ivory,
      appBar: AppBar(
        title: const Text(
          "العوامل التقنية والاقتصادية",
          style: TextStyle(color: StyleRepo.ivory, fontWeight: FontWeight.bold),
        ),
        backgroundColor: StyleRepo.blue,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 22,
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.analysisData.isEmpty) {
          return const Center(child: Text("لا توجد بيانات"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.analysisData.length,
          itemBuilder: (context, index) {
            final item = controller.analysisData[index];
            final chartPath = item["chart_path"] as String?;
            final chartCaption = item["chart_caption"] as String?;
            final values = item["values"] as List<dynamic>?;

            return Card(
              color: StyleRepo.bluemedium.withOpacity(0.2),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      item["variable"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const SizedBox(height: 6),
                    if (item["description"] != null &&
                        item["description"] != "")
                      Text(
                        item["description"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    const SizedBox(height: 10),

                    // عرض القيم إذا موجودة
                    if (values != null && values.isNotEmpty)
                      ...values.map((val) => ListTile(
                            title: Text("${val["percentage"]}%"),
                            trailing: Text(
                              val["category"],
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          )),

                    // عرض المتوسط، الوسيط، والانحراف المعياري
                    if (item["mean"] != null)
                      Column(
                        children: [
                          Text("المتوسط: ${item["mean"]}"),
                          Text("الوسيط: ${item["median"]}"),
                          Text("الانحراف المعياري: ${item["std"]}"),
                        ],
                      ),
                    const SizedBox(height: 10),

                    // عرض الرسم إذا موجود
                    if (chartPath != null && chartPath.isNotEmpty)
                      Column(
                        children: [
                          if (chartCaption != null && chartCaption.isNotEmpty)
                            Text(
                              chartCaption,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          const SizedBox(height: 8),
                          Image.asset(chartPath),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
