import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/task_model.dart';
import '../../../data/providers/database_helper.dart';

class TaskFormController extends GetxController {
  final formKey = GlobalKey<FormState>();

  Task? editingTask;
  bool get isEditMode => editingTask != null;

  final title = ''.obs;
  final description = ''.obs;
  final dueDate = ''.obs;
  final priority = 3.obs; // Defaults to Medium Priority (3)

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is Task) {
      editingTask = Get.arguments as Task;
      title.value = editingTask!.title;
      description.value = editingTask!.description;
      dueDate.value = editingTask!.dueDate;
      priority.value = editingTask!.priority;
    } else {
      final now = DateTime.now();
      dueDate.value =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    }
  }

  void saveTask() async {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      final task = Task(
        id: editingTask?.id,
        title: title.value,
        description: description.value,
        dueDate: dueDate.value,
        priority: priority.value,
        isCompleted: editingTask?.isCompleted ?? 0,
      );
      if (isEditMode) {
        await DatabaseHelper().updateTask(task);
      } else {
        await DatabaseHelper().insertTask(task);
      }
      Get.back(result: true);
    }
  }

  void deleteTask(int id) async {
    await DatabaseHelper().deleteTask(id);
    Get.back(result: true);
  }
}


