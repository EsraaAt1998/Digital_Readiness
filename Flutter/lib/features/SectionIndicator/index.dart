import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:digital_readiness/core/style/repo.dart';
import 'controller.dart';

class IndicatorPage extends StatelessWidget {
  const IndicatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IndicatorController());
    return Scaffold(
      backgroundColor: StyleRepo.ivory,
      appBar: AppBar(
        title: const Text("النتائج الإحصائية",
            style: TextStyle(color: StyleRepo.ivory)),
        centerTitle: true,
        backgroundColor: StyleRepo.blue,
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
        if (controller.isLoading.value)
          return const Center(child: CircularProgressIndicator());
        if (controller.indicators.isEmpty)
          return const Center(child: Text("لا توجد بيانات"));

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ...controller.indicators.map((item) => Card(
                  color: StyleRepo.bluemedium.withOpacity(0.6),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Text(item["variable"],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 6),
                        Text("المتوسط: ${item["mean"] ?? '-'}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 10),
                        Text("الاتحراف المعياري: ${item["std"] ?? '-'}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ),
                )),
            const SizedBox(height: 20),
            Card(
              color: StyleRepo.bluemedium.withOpacity(0.6),
              child: ListTile(
                title: const Text(
                  "مؤشر الجاهزية الرقمية الكلي",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Column(
                    children: [
                      Text("المتوسط: ${controller.overallIndex["mean"]}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(
                          "الاتحراف المعياري: ${controller.overallIndex["std"] ?? '-'}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Text("المستوى: ${controller.overallIndex["level"]}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      if (controller.overallIndex["chart_path"] != null) ...[
                        const SizedBox(height: 8),
                        Image.asset(controller.overallIndex["chart_path"]),
                        const SizedBox(height: 8),
                        Text(
                          "${controller.overallIndex["chart_caption"]}",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ]
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        );
      }),
    );
  }
}
