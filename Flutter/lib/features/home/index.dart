import 'package:digital_readiness/features/home/widgets/SectionCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:digital_readiness/core/style/repo.dart';
import 'package:digital_readiness/core/routes/routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StyleRepo.ivory,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "جاهزية السوق السورية",
          style: TextStyle(
            color: StyleRepo.ivory,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        backgroundColor: StyleRepo.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: StyleRepo.ivory),
            onPressed: () {
              Get.offAllNamed(Pages.login.value);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            SectionCard(
              title: "الخصائص والاستخدام",
              subtitle: "المتغيرات الديموغرافية وسلوك الاستخدام",
              icon: Icons.people_alt_outlined,
              color: StyleRepo.blue,
              onTap: () => Get.toNamed(Pages.properties.value),
            ),
            const SizedBox(height: 20),
            SectionCard(
              title: "العوامل المؤثرة في استخدام التطبيقات الرقمية",
              subtitle: "تحليل وصفي للجوانب التقنية والاقتصادية والسلوكية",
              icon: Icons.tune,
              color: StyleRepo.blue.withOpacity(0.8),
              onTap: () => Get.toNamed(Pages.analysis.value),
            ),
            const SizedBox(height: 20),
            SectionCard(
              title: "النتائج الإحصائية",
              subtitle: "مؤشرات البنية التحتية والوعي والثقة والمؤشر الكلي",
              icon: Icons.analytics_outlined,
              color: StyleRepo.bluemedium,
              onTap: () => Get.toNamed(Pages.indicators.value),
            ),
            const SizedBox(height: 20),
            SectionCard(
              title: "Chatbot مساعد الدراسة",
              subtitle: "اسأل عن أي بند ضمن الاستبيان",
              icon: Icons.chat_bubble_outline,
              color: StyleRepo.bluemedium.withOpacity(0.7),
              onTap: () => Get.toNamed(Pages.chat_boot.value),
            ),
          ],
        ),
      ),
    );
  }
}
