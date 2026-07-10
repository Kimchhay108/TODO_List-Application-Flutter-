import 'package:get/get.dart';
import '../../../data/models/task_model.dart';
import '../../../data/providers/database_helper.dart';

class CalendarDay {
  final String month;
  final String dayOfWeek;
  final String dayNumber;
  final String dateString;

  CalendarDay({
    required this.month,
    required this.dayOfWeek,
    required this.dayNumber,
    required this.dateString,
  });
}

class TodayTasksController extends GetxController {
  final tasks = <Task>[].obs;
  final isLoading = false.obs;

  final calendarDays = <CalendarDay>[].obs;
  final selectedDateString = ''.obs;
  final selectedFilter = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    generateCalendarDays();
    fetchTasks();
  }

  void generateCalendarDays() {
    final now = DateTime.now();
    final List<String> weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final List<String> months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    final daysList = <CalendarDay>[];
    for (int i = -2; i <= 2; i++) {
      final date = now.add(Duration(days: i));
      final monthStr = months[date.month - 1];
      final weekdayStr = weekdays[date.weekday - 1];
      final dayNumStr = date.day.toString();
      final dateStr = _formatDateString(date);

      daysList.add(CalendarDay(
        month: monthStr,
        dayOfWeek: weekdayStr,
        dayNumber: dayNumStr,
        dateString: dateStr,
      ));
    }
    calendarDays.assignAll(daysList);
    selectedDateString.value = _formatDateString(now);
  }

  String _formatDateString(DateTime date) {
    final y = date.year.toString();
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> fetchTasks({bool showSpinner = true}) async {
    if (showSpinner) isLoading.value = true;
    try {
      final fetchedTasks = await DatabaseHelper().getTasks();
      tasks.assignAll(fetchedTasks);
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch tasks: $e');
    } finally {
      if (showSpinner) isLoading.value = false;
    }
  }

  Future<void> toggleTaskStatus(Task task, bool isCompleted) async {
    // Optimistic UI Update: change status instantly in memory list
    final idx = tasks.indexWhere((t) => t.id == task.id);
    if (idx != -1) {
      tasks[idx] = Task(
        id: task.id,
        title: task.title,
        description: task.description,
        dueDate: task.dueDate,
        priority: task.priority,
        isCompleted: isCompleted ? 1 : 0,
      );
    }

    final updatedTask = Task(
      id: task.id,
      title: task.title,
      description: task.description,
      dueDate: task.dueDate,
      priority: task.priority,
      isCompleted: isCompleted ? 1 : 0,
    );
    await DatabaseHelper().updateTask(updatedTask);
    fetchTasks(showSpinner: false);
  }

  Future<void> deleteTask(int id) async {
    await DatabaseHelper().deleteTask(id);
    fetchTasks();
  }

  void selectDate(String dateString) {
    selectedDateString.value = dateString;
  }

  void selectFilter(String filter) {
    selectedFilter.value = filter;
  }

  List<Task> get filteredTasks {
    final dateFiltered =
        tasks.where((t) => t.dueDate == selectedDateString.value).toList();

    switch (selectedFilter.value) {
      case 'To do':
        return dateFiltered
            .where((t) => t.isCompleted == 0 && t.priority <= 2)
            .toList();
      case 'In Progress':
        return dateFiltered
            .where((t) => t.isCompleted == 0 && t.priority >= 3)
            .toList();
      case 'Completed':
        return dateFiltered.where((t) => t.isCompleted == 1).toList();
      case 'All':
      default:
        return dateFiltered;
    }
  }
}

