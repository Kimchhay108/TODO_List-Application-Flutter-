import 'package:get/get.dart';

import '../controllers/today_tasks_controller.dart';

class TodayTasksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TodayTasksController>(
      () => TodayTasksController(),
    );
  }
}
