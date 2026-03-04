import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:digital_readiness/core/style/repo.dart';
import 'controller.dart';

class PropertiesPage extends StatelessWidget {
  const PropertiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PropertiesController());
    return Scaffold(
      backgroundColor: StyleRepo.ivory,
      appBar: AppBar(
        title: const Text("الخصائص والاستخدام",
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
        if (controller.variables.isEmpty)
          return const Center(child: Text("لا توجد بيانات"));

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.variables.length,
          itemBuilder: (context, index) {
            final varData = controller.variables[index];
            return Card(
              color: StyleRepo.bluemedium.withOpacity(0.4),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ExpansionTile(
                title: Text(
                  varData["variable"],
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6.0),
                  child: Text(
                    varData["description"] ?? "",
                    textAlign: TextAlign.center,
                    style:
                        const TextStyle(fontSize: 16, color: StyleRepo.black),
                  ),
                ),
                children: [
                  ...List.generate(varData["values"]?.length ?? 0, (i) {
                    final val = varData["values"][i];
                    return ListTile(
                      title: Text("${val["percentage"]}%"),
                      trailing: Text(
                        val["category"],
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    );
                  })
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
