import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/modules/home/controllers/home_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Get.toNamed('/profile'),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.questionnaires.isEmpty) {
          return const Center(child: Text('No questionnaires available'));
        }

        return RefreshIndicator(
          onRefresh: controller.fetchQuestionnaires,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.questionnaires.length,
            itemBuilder: (context, index) {
              final questionnaire = controller.questionnaires[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Text('${index + 1}'),
                  ),
                  title: Text(
                    questionnaire.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(questionnaire.description),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.toNamed('/questionnaire', arguments: questionnaire),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
