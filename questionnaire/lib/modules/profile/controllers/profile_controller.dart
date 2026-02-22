import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:questionnaire/data/models/submission_model.dart';
import 'package:questionnaire/data/services/database_service.dart';

class ProfileController extends GetxController {
  final loggedInEmail = ''.obs;
  final totalSubmissions = 0.obs;
  final submissions = <SubmissionModel>[].obs;
  final isLoading = false.obs;

  final _dbService = DatabaseService();
  final _storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    loadProfileData();
  }

  Future<void> loadProfileData() async {
    isLoading.value = true;
    try {
      loggedInEmail.value = _storage.read('loggedInEmail') ?? '';

      final count = await _dbService.getSubmissionCount();
      totalSubmissions.value = count;

      final submissionData = await _dbService.getAllSubmissions();
      submissions.value = submissionData.map((s) => SubmissionModel.fromMap(s)).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile data',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  String getQuestionnaireName(String questionnaireId) {
    final questionnaires = {
      'q1': 'Customer Satisfaction Survey',
      'q2': 'Product Feedback',
      'q3': 'Employee Engagement Survey',
    };
    return questionnaires[questionnaireId] ?? 'Unknown';
  }

  Future<void> logout() async {
    _storage.remove('loggedInEmail');
    _storage.remove('userId');
    Get.offAllNamed('/login');
  }
}
