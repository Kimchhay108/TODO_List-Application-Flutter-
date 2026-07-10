import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_form_controller.dart';

class TaskFormView extends GetView<TaskFormController> {
  const TaskFormView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Form(
        key: controller.formKey,
        child: Stack(
          children: [
            _buildDecorativeCircles(),
            _buildBackButton(textTheme),
            _buildHeaderTitle(textTheme),
            _buildNotificationIcon(textTheme),

            // Scrollable Form Inputs Column
            Positioned(
              left: 22,
              top: 76,
              right: 22,
              bottom: 0,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 16, bottom: 100),
                child: Column(
                  children: [
                    _buildPrioritySelector(context, theme, textTheme),
                    const SizedBox(height: 24),
                    _buildTaskNameInput(theme, textTheme),
                    const SizedBox(height: 24),
                    _buildDescriptionInput(theme, textTheme),
                    const SizedBox(height: 24),
                    _buildStartDateBox(theme, textTheme),
                    const SizedBox(height: 24),
                    _buildEndDateBox(context, theme, textTheme),
                    const SizedBox(height: 24),
                    _buildDangerZone(theme, textTheme),
                  ],
                ),
              ),
            ),

            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  // --- Widget Builders ---

  // Decorative Background Circles
  Widget _buildDecorativeCircles() {
    return Stack(
      children: [
        Positioned(
          right: -40,
          top: 170,
          child: _buildGradientCircle(100, [const Color(0x4C7C46F0), const Color(0x0C7C46F0)]),
        ),
        Positioned(
          left: -40,
          bottom: 180,
          child: _buildGradientCircle(120, [const Color(0x2646BCF0), const Color(0x0646B2F0)]),
        ),
        Positioned(
          left: 10,
          top: 140,
          child: _buildGradientCircle(110, [const Color(0xFF5F27FF), const Color(0xFFCAB7FF)]),
        ),
        Positioned(
          right: 10,
          bottom: 30,
          child: _buildGradientCircle(90, [const Color(0x26F0B646), const Color(0x06F0CA46)]),
        ),
        Positioned(
          left: -30,
          top: -30,
          child: _buildGradientCircle(110, [const Color(0x2646F07F), const Color(0x0646F08A)]),
        ),
        Positioned(
          right: -40,
          top: 250,
          child: _buildGradientCircle(140, [const Color(0x26ECF046), const Color(0x06F0E946)]),
        ),
      ],
    );
  }

  // Header Navigation Back Arrow
  Widget _buildBackButton(TextTheme textTheme) {
    return Positioned(
      left: 12,
      top: 18,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Get.back(),
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
            size: 20,
          ),
        ),
      ),
    );
  }

  // Centered Header Title
  Widget _buildHeaderTitle(TextTheme textTheme) {
    return Positioned(
      left: 0,
      top: 28,
      right: 0,
      child: Center(
        child: Text(
          controller.isEditMode ? 'Edit Task' : 'Add Task',
          style: TextStyle(
            color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
            fontSize: 19,
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // Notification Icon Dot
  Widget _buildNotificationIcon(TextTheme textTheme) {
    return Positioned(
      right: 22,
      top: 28,
      child: SizedBox(
        width: 24,
        height: 24,
        child: Stack(
          children: [
            Icon(Icons.notifications_none_rounded,
                color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C), size: 22),
            Positioned(
              left: 13,
              top: 0,
              child: Container(
                width: 8,
                height: 8,
                decoration: const ShapeDecoration(
                  color: Color(0xFF5F33E1),
                  shape: OvalBorder(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Task Priority Selection Container Trigger
  Widget _buildPrioritySelector(BuildContext context, ThemeData theme, TextTheme textTheme) {
    return Obx(() {
      // Current Priority Setup
      final curPriority = controller.priority.value;
      Color priorityColor = const Color(0xFFFFD02D);
      Color priorityBgColor = const Color(0xFFFFF6D4);
      if (curPriority == 5) {
        priorityColor = const Color(0xFFF478B8);
        priorityBgColor = const Color(0xFFFFE4F2);
      } else if (curPriority == 4) {
        priorityColor = const Color(0xFF9160F4);
        priorityBgColor = const Color(0xFFEDE4FF);
      } else if (curPriority == 3) {
        priorityColor = const Color(0xFFFF9141);
        priorityBgColor = const Color(0xFFFFE6D4);
      }

      String priorityText = 'Low Priority';
      if (curPriority == 5) {
        priorityText = 'Critical Priority';
      } else if (curPriority == 4) {
        priorityText = 'High Priority';
      } else if (curPriority == 3) {
        priorityText = 'Medium Priority';
      }

      return Container(
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color(0x05000000),
              blurRadius: 24,
              offset: Offset(0, 4),
            )
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: ShapeDecoration(
                    color: priorityBgColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Icon(
                    Icons.label_important_rounded,
                    color: priorityColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      priorityText,
                      style: TextStyle(
                        color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                        fontSize: 15,
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Task Priority Level',
                      style: TextStyle(
                        color: textTheme.titleSmall?.color ?? const Color(0xFF9EA3AE),
                        fontSize: 12,
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            IconButton(
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                size: 24,
              ),
              onPressed: () => _showPriorityBottomSheet(context, theme, textTheme),
            ),
          ],
        ),
      );
    });
  }

  // Task Name Input Field Container
  Widget _buildTaskNameInput(ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Task Name',
            style: TextStyle(
              color: textTheme.titleSmall?.color ?? const Color(0xFF9EA3AE),
              fontSize: 12,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w400,
            ),
          ),
          TextFormField(
            initialValue: controller.title.value,
            onChanged: (value) => controller.title.value = value,
            style: TextStyle(
              color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
              fontSize: 15,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: 'Enter task name...',
              hintStyle: TextStyle(
                color: textTheme.titleSmall?.color?.withValues(alpha: 0.5) ??
                    const Color(0x806E6A7C),
                fontSize: 15,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w500,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Task name cannot be empty';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  // Task Description Input Box
  Widget _buildDescriptionInput(ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Description',
            style: TextStyle(
              color: textTheme.titleSmall?.color ?? const Color(0xFF9EA3AE),
              fontSize: 12,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 4),
          TextFormField(
            initialValue: controller.description.value,
            onChanged: (value) => controller.description.value = value,
            style: TextStyle(
              color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
              fontSize: 14,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w400,
            ),
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Add description details...',
              hintStyle: TextStyle(
                color: textTheme.titleSmall?.color?.withValues(alpha: 0.5) ??
                    const Color(0x806E6A7C),
                fontSize: 14,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }

  // Date box display
  Widget _buildStartDateBox(ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      height: 80,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const ShapeDecoration(
              color: Color(0xFFEFE8FF),
              shape: OvalBorder(),
            ),
            child: const Icon(
              Icons.calendar_today_rounded,
              color: Color(0xFF5F33E1),
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Today',
                style: TextStyle(
                  color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                  fontSize: 15,
                  fontFamily: 'Lexend Deca',
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Start Date',
                style: TextStyle(
                  color: textTheme.titleSmall?.color ?? const Color(0xFF9EA3AE),
                  fontSize: 12,
                  fontFamily: 'Lexend Deca',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Due Date Selector Box
  Widget _buildEndDateBox(BuildContext context, ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      height: 80,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const ShapeDecoration(
                  color: Color(0xFFFFF6D4),
                  shape: OvalBorder(),
                ),
                child: const Icon(
                  Icons.alarm_rounded,
                  color: Color(0xFFFFD02D),
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() {
                    return Text(
                      controller.dueDate.value,
                      style: TextStyle(
                        color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                        fontSize: 15,
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  }),
                  Text(
                    'Due Date',
                    style: TextStyle(
                      color: textTheme.titleSmall?.color ?? const Color(0xFF9EA3AE),
                      fontSize: 12,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            icon: Icon(
              Icons.calendar_month_rounded,
              color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
              size: 24,
            ),
            onPressed: () => _pickDueDate(context, theme),
          ),
        ],
      ),
    );
  }

  // Delete Task Option (Danger Zone)
  Widget _buildDangerZone(ThemeData theme, TextTheme textTheme) {
    if (!controller.isEditMode) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Danger Zone',
            style: TextStyle(
              color: Color(0xFFFF5E79),
              fontSize: 12,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Get.defaultDialog(
                title: 'Delete Task',
                middleText: 'Are you sure you want to delete this task?',
                textCancel: 'Cancel',
                textConfirm: 'Delete',
                confirmTextColor: Colors.white,
                buttonColor: const Color(0xFFFF5E79),
                onConfirm: () {
                  Get.back(); // close dialog
                  if (controller.editingTask?.id != null) {
                    controller.deleteTask(controller.editingTask!.id!);
                  }
                },
              );
            },
            child: Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFFFECEF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x4CFF5E79)),
              ),
              child: const Center(
                child: Text(
                  'Delete Task',
                  style: TextStyle(
                    color: Color(0xFFFF5E79),
                    fontSize: 14,
                    fontFamily: 'Lexend Deca',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Create/Update Submit Button
  Widget _buildSubmitButton() {
    return Positioned(
      left: 22,
      bottom: 24,
      right: 22,
      height: 56,
      child: GestureDetector(
        onTap: () {
          if (controller.formKey.currentState!.validate()) {
            controller.saveTask();
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF5F33E1),
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x4D5F33E1),
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: Text(
              controller.isEditMode ? 'Update Task' : 'Create Task',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper Methods
  Widget _buildGradientCircle(double size, List<Color> colors) {
    final baseColor = colors[0];
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            baseColor.withValues(alpha: 0.22),
            baseColor.withValues(alpha: 0.06),
            Colors.transparent,
          ],
          stops: const [0.0, 0.6, 1.0],
        ),
      ),
    );
  }

  void _pickDueDate(BuildContext context, ThemeData theme) async {
    final initialDate = DateTime.tryParse(controller.dueDate.value) ?? DateTime.now();
    final isDark = theme.brightness == Brightness.dark;

    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: isDark
              ? ThemeData.dark().copyWith(
                  colorScheme: const ColorScheme.dark(
                    primary: Color(0xFF5F33E1),
                    onPrimary: Colors.white,
                    surface: Color(0xFF1E202C),
                    onSurface: Colors.white,
                  ),
                )
              : ThemeData.light().copyWith(
                  colorScheme: const ColorScheme.light(
                    primary: Color(0xFF5F33E1),
                    onPrimary: Colors.white,
                    surface: Colors.white,
                    onSurface: Color(0xFF24252C),
                  ),
                ),
          child: child!,
        );
      },
    );

    if (date != null) {
      controller.dueDate.value =
          "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
    }
  }

  void _showPriorityBottomSheet(BuildContext context, ThemeData theme, TextTheme textTheme) {
    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Task Priority',
              style: TextStyle(
                color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                fontSize: 18,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            _buildPriorityItem(5, 'Critical Priority', const Color(0xFFF478B8), const Color(0xFFFFE4F2), textTheme),
            const SizedBox(height: 12),
            _buildPriorityItem(4, 'High Priority', const Color(0xFF9160F4), const Color(0xFFEDE4FF), textTheme),
            const SizedBox(height: 12),
            _buildPriorityItem(3, 'Medium Priority', const Color(0xFFFF9141), const Color(0xFFFFE6D4), textTheme),
            const SizedBox(height: 12),
            _buildPriorityItem(2, 'Low Priority', const Color(0xFFFFD02D), const Color(0xFFFFF6D4), textTheme),
          ],
        ),
      ),
    );
  }

  Widget _buildPriorityItem(int priorityVal, String label, Color color, Color bgColor, TextTheme textTheme) {
    return GestureDetector(
      onTap: () {
        controller.priority.value = priorityVal;
        Get.back(); // close bottom sheet
      },
      child: Obx(() {
        final isSelected = controller.priority.value == priorityVal;
        return Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: isSelected
                ? bgColor.withValues(alpha: 0.5)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? color : Colors.transparent,
              width: 1,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  Icons.label_important_rounded,
                  color: color,
                  size: 16,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                label,
                style: TextStyle(
                  color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                  fontSize: 14,
                  fontFamily: 'Lexend Deca',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
