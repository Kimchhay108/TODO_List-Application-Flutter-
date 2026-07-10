import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/task_model.dart';
import '../../../data/providers/database_helper.dart';

class PriorityGroup {
  final int priority;
  final String name;
  final int totalTasks;
  final double completionRate;
  final Color color;
  final Color backgroundColor;

  PriorityGroup({
    required this.priority,
    required this.name,
    required this.totalTasks,
    required this.completionRate,
    required this.color,
    required this.backgroundColor,
  });
}

class HomeController extends GetxController {
  final tasks = <Task>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTasks();
  }

  Future<void> fetchTasks() async {
    isLoading.value = true;
    try {
      final fetchedTasks = await DatabaseHelper().getTasks();
      tasks.assignAll(fetchedTasks);
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch tasks: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleTaskStatus(Task task, bool isCompleted) async {
    final updatedTask = Task(
      id: task.id,
      title: task.title,
      description: task.description,
      dueDate: task.dueDate,
      priority: task.priority,
      isCompleted: isCompleted ? 1 : 0,
    );
    await DatabaseHelper().updateTask(updatedTask);
    fetchTasks();
  }

  Future<void> deleteTask(int id) async {
    await DatabaseHelper().deleteTask(id);
    fetchTasks();
  }

  // Calculated properties for dynamic Figma UI mapping
  double get completionPercentage {
    if (tasks.isEmpty) return 0.0;
    final completed = tasks.where((t) => t.isCompleted == 1).length;
    return completed / tasks.length;
  }

  List<Task> get inProgressTasks =>
      tasks.where((t) => t.isCompleted == 0).toList();

  List<PriorityGroup> get priorityGroups {
    final groups = <PriorityGroup>[];

    // Group 1: Critical (Priority 5)
    final criticalTasks = tasks.where((t) => t.priority == 5).toList();
    groups.add(PriorityGroup(
      priority: 5,
      name: 'Critical Priority',
      totalTasks: criticalTasks.length,
      completionRate: _calculateCompletionRate(criticalTasks),
      color: const Color(0xFFF478B8),
      backgroundColor: const Color(0xFFFFE4F2),
    ));

    // Group 2: High (Priority 4)
    final highTasks = tasks.where((t) => t.priority == 4).toList();
    groups.add(PriorityGroup(
      priority: 4,
      name: 'High Priority',
      totalTasks: highTasks.length,
      completionRate: _calculateCompletionRate(highTasks),
      color: const Color(0xFF9160F4),
      backgroundColor: const Color(0xFFEDE4FF),
    ));

    // Group 3: Medium (Priority 3)
    final mediumTasks = tasks.where((t) => t.priority == 3).toList();
    groups.add(PriorityGroup(
      priority: 3,
      name: 'Medium Priority',
      totalTasks: mediumTasks.length,
      completionRate: _calculateCompletionRate(mediumTasks),
      color: const Color(0xFFFF9141),
      backgroundColor: const Color(0xFFFFE6D4),
    ));

    // Group 4: Low (Priority 1 & 2)
    final lowTasks = tasks.where((t) => t.priority <= 2).toList();
    groups.add(PriorityGroup(
      priority: 2,
      name: 'Low Priority',
      totalTasks: lowTasks.length,
      completionRate: _calculateCompletionRate(lowTasks),
      color: const Color(0xFFFFD02D),
      backgroundColor: const Color(0xFFFFF6D4),
    ));

    return groups;
  }

  double _calculateCompletionRate(List<Task> list) {
    if (list.isEmpty) return 0.0;
    final completed = list.where((t) => t.isCompleted == 1).length;
    return completed / list.length;
  }
}


