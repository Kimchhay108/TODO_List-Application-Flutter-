import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final isDarkMode = false.obs;
  final isNotificationsEnabled = true.obs;

  // --- Personal details state ---
  final name = 'Livia Vaccaro'.obs;
  final email = 'livia.vaccaro@example.com'.obs;
  final role = 'Project Coordinator'.obs;
  final phone = '+1 (555) 019-2834'.obs;
  final location = 'Milan, Italy'.obs;

  final isEditingDetails = false.obs;

  // Controllers for text editing
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController roleController;
  late TextEditingController phoneController;
  late TextEditingController locationController;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = Get.isDarkMode;

    nameController = TextEditingController(text: name.value);
    emailController = TextEditingController(text: email.value);
    roleController = TextEditingController(text: role.value);
    phoneController = TextEditingController(text: phone.value);
    locationController = TextEditingController(text: location.value);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    roleController.dispose();
    phoneController.dispose();
    locationController.dispose();
    super.onClose();
  }

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleNotifications(bool value) {
    isNotificationsEnabled.value = value;
  }

  // --- Personal details actions ---
  void startEditing() {
    nameController.text = name.value;
    emailController.text = email.value;
    roleController.text = role.value;
    phoneController.text = phone.value;
    locationController.text = location.value;
    isEditingDetails.value = true;
  }

  void saveDetails() {
    if (nameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Name cannot be empty');
      return;
    }
    name.value = nameController.text.trim();
    email.value = emailController.text.trim();
    role.value = roleController.text.trim();
    phone.value = phoneController.text.trim();
    location.value = locationController.text.trim();
    isEditingDetails.value = false;
  }

  void cancelEditing() {
    isEditingDetails.value = false;
  }

  String get initials {
    final parts = name.value.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts[0].isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}
