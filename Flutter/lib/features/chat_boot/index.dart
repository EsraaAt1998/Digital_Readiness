// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'controller.dart';
// import 'package:digital_readiness/core/style/repo.dart';

// class ChatPage extends StatelessWidget {
//   const ChatPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(ChatController());
//     final TextEditingController textController = TextEditingController();

//     return Scaffold(
//       backgroundColor: StyleRepo.ivory,
//       appBar: AppBar(
//         title: const Text("مساعد الدراسة (Chatbot)",
//             style: TextStyle(color: StyleRepo.ivory)),
//         centerTitle: true,
//         backgroundColor: StyleRepo.bluemedium,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: Obx(() {
//               if (controller.isLoading.value) {
//                 return const Center(child: CircularProgressIndicator());
//               }
//               if (controller.messages.isEmpty) {
//                 return const Center(child: Text("لا توجد رسائل بعد"));
//               }
//               return ListView.builder(
//                 reverse: true,
//                 padding: const EdgeInsets.all(16),
//                 itemCount: controller.messages.length,
//                 itemBuilder: (context, index) {
//                   final msg = controller
//                       .messages[controller.messages.length - 1 - index];
//                   bool isUser = msg["role"] == "user";
//                   return Align(
//                     alignment:
//                         isUser ? Alignment.centerRight : Alignment.centerLeft,
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(vertical: 4),
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: isUser
//                             ? StyleRepo.blue.withOpacity(0.8)
//                             : StyleRepo.bluemedium.withOpacity(0.7),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Text(
//                         msg["text"] ?? "",
//                         style: const TextStyle(color: Colors.white),
//                       ),
//                     ),
//                   );
//                 },
//               );
//             }),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: textController,
//                     decoration: const InputDecoration(
//                       hintText: "اكتب سؤالك هنا...",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (textController.text.trim().isNotEmpty) {
//                       controller.sendMessage(textController.text.trim());
//                       textController.clear();
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: StyleRepo.blue,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 16),
//                   ),
//                   child: const Icon(Icons.send, color: Colors.white),
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller.dart'; // AnalysisController أو ChatController حسب البيانات
import 'package:digital_readiness/core/style/repo.dart';

class ChatBotPage extends StatelessWidget {
  const ChatBotPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChatBotController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "مساعد الدراسة",
          style: TextStyle(color: StyleRepo.white, fontWeight: FontWeight.bold),
        ),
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
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF6F8FA), Color(0xFFEAF0F5)],
            begin: Alignment.topLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                final messages = controller.messages;
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  reverse: true,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[messages.length - 1 - index];
                    final isUser = msg["sender"] == "user";
                    return Align(
                      alignment:
                          isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isUser
                                ? StyleRepo.blue.withOpacity(0.7)
                                : StyleRepo.bluemedium.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: SelectableText(
                            msg["text"] ?? "",
                            style: const TextStyle(
                              color: StyleRepo.white,
                              fontSize: 16,
                            ),
                            textDirection: TextDirection.rtl,
                          )),
                    );
                  },
                );
              }),
            ),
            Obx(() {
              if (controller.quickQuestions.isEmpty) {
                return const SizedBox();
              }

              return Container(
                height: 70,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.quickQuestions.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final question = controller.quickQuestions[index];
                    return GestureDetector(
                      onTap: () => controller.sendMessage(question),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: StyleRepo.blue.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            question,
                            style: const TextStyle(
                                color: StyleRepo.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
            Container(
              color: Color(0xFFEAF0F5),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller.textController,
                      decoration: const InputDecoration(
                          hintText: "اكتب سؤالك هنا...",
                          border: InputBorder.none,
                          fillColor: Color(0xFFF6F8FA)),
                      onSubmitted: controller.sendMessage,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, color: StyleRepo.blue),
                    onPressed: () =>
                        controller.sendMessage(controller.textController.text),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
