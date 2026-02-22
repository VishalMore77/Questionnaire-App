import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:questionnaire/data/models/questionnaire_model.dart';
import 'package:questionnaire/data/services/mock_api_service.dart';

class HomeController extends GetxController {
  final questionnaires = <QuestionnaireModel>[].obs;
  final isLoading = false.obs;
  final loggedInEmail = ''.obs;

  final _storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    loadUserInfo();
    fetchQuestionnaires();
  }

  Future<void> loadUserInfo() async {
    loggedInEmail.value = _storage.read('loggedInEmail') ?? '';
  }

  Future<void> fetchQuestionnaires() async {
    isLoading.value = true;
    try {
      final data = await MockApiService.getQuestionnaires();
      questionnaires.value = data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load questionnaires',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    _storage.remove('loggedInEmail');
    _storage.remove('userId');
    Get.offAllNamed('/login');
  }
}
