import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:questionnaire/data/models/questionnaire_model.dart';
import 'package:questionnaire/data/services/database_service.dart';

class QuestionnaireController extends GetxController {
  final QuestionnaireModel questionnaire;
  final selectedAnswers = <String, String>{}.obs;
  final isSubmitting = false.obs;

  final _dbService = DatabaseService();

  QuestionnaireController(this.questionnaire);

  void selectAnswer(String questionId, String answer) {
    selectedAnswers[questionId] = answer;
  }

  bool isAnswerSelected(String questionId, String option) {
    return selectedAnswers[questionId] == option;
  }

  Future<void> submitQuestionnaire() async {
    if (!_validateAllAnswered()) {
      Get.snackbar('Error', 'Please answer all questions',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isSubmitting.value = true;
    try {
      final position = await _getCurrentLocation();
      
      if (position == null) {
        isSubmitting.value = false;
        return;
      }

      final dateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

      await _dbService.insertSubmission({
        'questionnaireId': questionnaire.id,
        'submissionDateTime': dateTime,
        'latitude': position.latitude,
        'longitude': position.longitude,
        'answers': selectedAnswers.entries.map((e) => '${e.key}:${e.value}').join('|'),
      });

      isSubmitting.value = false;

      Get.dialog(
        Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 64,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Success!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Questionnaire submitted successfully',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
        barrierDismissible: false,
      );
      
      Future.delayed(const Duration(seconds: 2), () {
        Get.back();
        Get.back();
      });
    } catch (e) {
      Get.snackbar('Error', 'Submission failed: $e',
          snackPosition: SnackPosition.BOTTOM);
      isSubmitting.value = false;
    }
  }

  bool _validateAllAnswered() {
    return selectedAnswers.length == questionnaire.questions.length;
  }

  Future<Position?> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar('Error', 'Location services are disabled',
            snackPosition: SnackPosition.BOTTOM);
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar('Error', 'Location permission denied',
              snackPosition: SnackPosition.BOTTOM);
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar('Error', 'Location permission permanently denied',
            snackPosition: SnackPosition.BOTTOM);
        return null;
      }

      return await Geolocator.getCurrentPosition();
    } catch (e) {
      Get.snackbar('Error', 'Failed to get location: $e',
          snackPosition: SnackPosition.BOTTOM);
      return null;
    }
  }
}
