import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/data/services/database_service.dart';

class RegisterController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final isLoading = false.obs;

  final _dbService = DatabaseService();

  Future<void> register() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      final existingUser = await _dbService.getUserByEmail(emailController.text.trim());
      
      if (existingUser != null) {
        Get.snackbar('Error', 'Email already registered',
            snackPosition: SnackPosition.BOTTOM);
        isLoading.value = false;
        return;
      }

      await _dbService.insertUser({
        'email': emailController.text.trim(),
        'password': passwordController.text,
      });

      Get.snackbar('Success', 'Registration successful',
          snackPosition: SnackPosition.BOTTOM);
      Get.offNamed('/login');
    } catch (e) {
      Get.snackbar('Error', 'Registration failed: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }



  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
