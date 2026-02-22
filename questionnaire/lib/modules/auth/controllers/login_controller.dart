import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:questionnaire/data/services/database_service.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  final _dbService = DatabaseService();
  final _storage = GetStorage();

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      final user = await _dbService.getUserByEmail(emailController.text.trim());

      if (user == null) {
        Get.snackbar('Error', 'User not found',
            snackPosition: SnackPosition.BOTTOM);
        isLoading.value = false;
        return;
      }

      if (user['password'] != passwordController.text) {
        Get.snackbar('Error', 'Invalid password',
            snackPosition: SnackPosition.BOTTOM);
        isLoading.value = false;
        return;
      }

      await _storage.write('loggedInEmail', user['email']);
      await _storage.write('userId', user['id']);

      Get.snackbar('Success', 'Login successful',
          snackPosition: SnackPosition.BOTTOM);
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Error', 'Login failed: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }



  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
