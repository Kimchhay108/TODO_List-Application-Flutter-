import 'package:get/get.dart';
import '../../../data/models/task_model.dart';
import '../../../data/providers/database_helper.dart';

class PriorityStat {
  final String name;
  final int count;
  final double rate;

  PriorityStat({required this.name, required this.count, required this.rate});
}

class AnalyticsController extends GetxController {
  final tasks = <Task>[].obs;
  final isLoading = false.obs;

  // Stats observables
  final totalTasks = 0.obs;
  final completedTasks = 0.obs;
  final activeTasks = 0.obs;
  final completionRate = 0.0.obs;

  // Chart data (completed tasks by weekday)
  final weeklyData = <double>[0, 0, 0, 0, 0, 0, 0].obs; // Mon - Sun

  // Priority group stats
  final priorityStats = <PriorityStat>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchAnalytics();
  }

  Future<void> fetchAnalytics() async {
    isLoading.value = true;
    try {
      final fetchedTasks = await DatabaseHelper().getTasks();
      tasks.assignAll(fetchedTasks);
      _calculateStats();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load analytics: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void _calculateStats() {
    totalTasks.value = tasks.length;
    completedTasks.value = tasks.where((t) => t.isCompleted == 1).length;
    activeTasks.value = totalTasks.value - completedTasks.value;
    completionRate.value = totalTasks.value > 0 ? completedTasks.value / totalTasks.value : 0.0;

    _calculateWeeklyData();
    _calculatePriorityStats();
  }

  void _calculateWeeklyData() {
    final daysCounts = List<double>.filled(7, 0.0);

    for (var task in tasks) {
      if (task.isCompleted == 1) {
        try {
          final date = DateTime.parse(task.dueDate);
          // weekday is 1 for Mon, 7 for Sun
          daysCounts[date.weekday - 1] += 1.0;
        } catch (_) {
          // Fallback if parsing fails
          daysCounts[DateTime.now().weekday - 1] += 1.0;
        }
      }
    }

    weeklyData.assignAll(daysCounts);
  }

  void _calculatePriorityStats() {
    final stats = <PriorityStat>[];

    // Priority levels matching our app priorities
    final priorities = [
      {'val': 5, 'name': 'Critical Priority'},
      {'val': 4, 'name': 'High Priority'},
      {'val': 3, 'name': 'Medium Priority'},
      {'val': 2, 'name': 'Low Priority'},
    ];

    for (var p in priorities) {
      final val = p['val'] as int;
      final name = p['name'] as String;

      final groupTasks = tasks.where((t) => t.priority == val || (val == 2 && t.priority == 1));
      final total = groupTasks.length;
      if (total > 0) {
        final completed = groupTasks.where((t) => t.isCompleted == 1).length;
        stats.add(PriorityStat(
          name: name,
          count: total,
          rate: completed / total,
        ));
      }
    }

    priorityStats.assignAll(stats);
  }
}
