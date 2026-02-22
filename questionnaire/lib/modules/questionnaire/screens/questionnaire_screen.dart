import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/data/models/questionnaire_model.dart';
import 'package:questionnaire/modules/questionnaire/controllers/questionnaire_controller.dart';

class QuestionnaireScreen extends StatelessWidget {
  QuestionnaireScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionnaireModel questionnaire = Get.arguments;
    final controller = Get.put(QuestionnaireController(questionnaire));

    return Scaffold(
      appBar: AppBar(
        title: Text(questionnaire.title),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: questionnaire.questions.length,
              itemBuilder: (context, index) {
                final question = questionnaire.questions[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Q${index + 1}. ${question.questionText}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...question.options.map((option) {
                          return Obx(() => RadioListTile<String>(
                                title: Text(option),
                                value: option,
                                groupValue: controller.selectedAnswers[question.id],
                                onChanged: (value) {
                                  if (value != null) {
                                    controller.selectAnswer(question.id, value);
                                  }
                                },
                                contentPadding: EdgeInsets.zero,
                              ));
                        }),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Obx(() => SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.isSubmitting.value
                        ? null
                        : controller.submitQuestionnaire,
                    child: controller.isSubmitting.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Submit', style: TextStyle(fontSize: 16)),
                  ),
                )),
          ),
        ],
      ),
    );
  }
}
