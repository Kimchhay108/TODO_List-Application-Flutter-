import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_pages.dart';
import '../../../data/models/task_model.dart';
import '../controllers/today_tasks_controller.dart';

class TodayTasksView extends GetView<TodayTasksController> {
  const TodayTasksView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          _buildDecorativeCircles(),
          _buildBackButton(textTheme),
          _buildHeaderTitle(textTheme),
          _buildNotificationIcon(textTheme),
          _buildCalendarDaysRow(theme, textTheme),
          _buildFilterBarRow(theme, textTheme),
          _buildTasksList(theme, textTheme),
          _buildBottomNavigationBar(theme, textTheme),
        ],
      ),
    );
  }

  // --- Widget Builders ---

  // Gradient Decorative Background Circles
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

  // Back Button Navigation Icon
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

  // Pinned Header Title
  Widget _buildHeaderTitle(TextTheme textTheme) {
    return Positioned(
      left: 0,
      top: 28,
      right: 0,
      child: Center(
        child: Text(
          "Today's Tasks",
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

  // Horizontal 5-Day Selection Calendar Row
  Widget _buildCalendarDaysRow(ThemeData theme, TextTheme textTheme) {
    return Positioned(
      left: 22,
      top: 76,
      right: 22,
      height: 90,
      child: Obx(() {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(controller.calendarDays.length, (index) {
            final day = controller.calendarDays[index];
            final isSelected = controller.selectedDateString.value == day.dateString;
            final dayNum = day.dayNumber.padLeft(2, '0');

            return GestureDetector(
              onTap: () => controller.selectDate(day.dateString),
              child: Container(
                width: 58,
                height: 80,
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF5F33E1) : theme.cardColor,
                  borderRadius: BorderRadius.circular(19),
                  boxShadow: isSelected
                      ? const [
                          BoxShadow(
                            color: Color(0x3D5E32E1),
                            blurRadius: 16,
                            offset: Offset(0, 8),
                          )
                        ]
                      : const [
                          BoxShadow(
                            color: Color(0x05000000),
                            blurRadius: 16,
                            offset: Offset(0, 4),
                        )
                      ],
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      day.dayOfWeek,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.7)
                            : (textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C)),
                        fontSize: 12,
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      dayNum,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : (textTheme.bodyLarge?.color ?? const Color(0xFF24252C)),
                        fontSize: 16,
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      }),
    );
  }

  // Filter selection badges (All, To Do, In Progress, Completed)
  Widget _buildFilterBarRow(ThemeData theme, TextTheme textTheme) {
    return Positioned(
      left: 22,
      top: 182,
      right: 22,
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          _buildFilterTab(theme, textTheme, 'All'),
          const SizedBox(width: 8),
          _buildFilterTab(theme, textTheme, 'To Do'),
          const SizedBox(width: 8),
          _buildFilterTab(theme, textTheme, 'In Progress'),
          const SizedBox(width: 8),
          _buildFilterTab(theme, textTheme, 'Completed'),
        ],
      ),
    );
  }

  // Vertical tasks scroll list
  Widget _buildTasksList(ThemeData theme, TextTheme textTheme) {
    final isDark = theme.brightness == Brightness.dark;

    return Positioned(
      left: 22,
      top: 236,
      right: 22,
      bottom: 90,
      child: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.filteredTasks.isEmpty) {
          return Container(
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.assignment_turned_in_rounded,
                    color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
                    size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No tasks match this filter',
                    style: TextStyle(
                      color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                      fontSize: 15,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          physics: const BouncingScrollPhysics(),
          itemCount: controller.filteredTasks.length,
          itemBuilder: (context, index) {
            final task = controller.filteredTasks[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TaskItemWidget(
                task: task,
                theme: theme,
                textTheme: textTheme,
                onToggle: (isCompleted) {
                  controller.toggleTaskStatus(task, isCompleted);
                },
                onTap: () {
                  Get.toNamed(Routes.TASK_FORM, arguments: task)
                      ?.then((_) => controller.fetchTasks());
                },
              ),
            );
          },
        );
      }),
    );
  }

  // Bottom Navigation Bar Layout
  Widget _buildBottomNavigationBar(ThemeData theme, TextTheme textTheme) {
    final inactiveColor = textTheme.titleSmall?.color?.withValues(alpha: 0.5) ?? Colors.grey;

    return Positioned(
      left: 0,
      bottom: 0,
      right: 0,
      height: 90,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            width: double.infinity,
            height: 72,
            decoration: BoxDecoration(
              color: theme.cardColor,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 32,
                  offset: Offset(0, -4),
                )
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(Icons.home_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.back();
                  },
                ),
                const IconButton(
                  icon: Icon(Icons.folder_rounded, color: Color(0xFF5F33E1), size: 24),
                  onPressed: null, // Already here
                ),
                const SizedBox(width: 44), // Space for central FAB
                IconButton(
                  icon: Icon(Icons.bar_chart_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.offNamed(Routes.ANALYTICS);
                  },
                ),
                IconButton(
                  icon: Icon(Icons.person_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.offNamed(Routes.PROFILE);
                  },
                ),
              ],
            ),
          ),

          // Central FAB (Add Task)
          Positioned(
            bottom: 36,
            child: GestureDetector(
              onTap: () {
                Get.toNamed(Routes.TASK_FORM)?.then((_) => controller.fetchTasks());
              },
              child: Container(
                width: 44,
                height: 44,
                decoration: const ShapeDecoration(
                  color: Color(0xFF5F33E1),
                  shape: OvalBorder(),
                  shadows: [
                    BoxShadow(
                      color: Color(0x7C5E32E1),
                      blurRadius: 18,
                      offset: Offset(2, 10),
                    )
                  ],
                ),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helpers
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

  Widget _buildFilterTab(ThemeData theme, TextTheme textTheme, String filterName) {
    return GestureDetector(
      onTap: () => controller.selectFilter(filterName),
      child: Obx(() {
        final isSelected = controller.selectedFilter.value == filterName;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF5F33E1) : theme.cardColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? const [
                    BoxShadow(
                      color: Color(0x3D5E32E1),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    )
                  ]
                : const [
                    BoxShadow(
                      color: Color(0x04000000),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    )
                  ],
          ),
          child: Center(
            child: Text(
              filterName,
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : (textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C)),
                fontSize: 12,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }),
    );
  }
}

// Local stateful widget for checkboxes (setState logic)
class TaskItemWidget extends StatefulWidget {
  final Task task;
  final ThemeData theme;
  final TextTheme textTheme;
  final Function(bool) onToggle;
  final VoidCallback onTap;

  const TaskItemWidget({
    super.key,
    required this.task,
    required this.theme,
    required this.textTheme,
    required this.onToggle,
    required this.onTap,
  });

  @override
  State<TaskItemWidget> createState() => _TaskItemWidgetState();
}

class _TaskItemWidgetState extends State<TaskItemWidget> {
  late bool _isCompleted;

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.task.isCompleted == 1;
  }

  @override
  void didUpdateWidget(covariant TaskItemWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sync state if widget object properties change (e.g. background fetch)
    _isCompleted = widget.task.isCompleted == 1;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.theme.brightness == Brightness.dark;

    // Get color themes for priority types
    Color priorityColor = const Color(0xFFFFD02D);
    Color priorityBgColor = const Color(0xFFFFF6D4);
    if (widget.task.priority == 5) {
      priorityColor = const Color(0xFFF478B8);
      priorityBgColor = const Color(0xFFFFE4F2);
    } else if (widget.task.priority == 4) {
      priorityColor = const Color(0xFF9160F4);
      priorityBgColor = const Color(0xFFEDE4FF);
    } else if (widget.task.priority == 3) {
      priorityColor = const Color(0xFFFF9141);
      priorityBgColor = const Color(0xFFFFE6D4);
    }

    String priorityText = 'Low Priority';
    if (widget.task.priority == 5) {
      priorityText = 'Critical Priority';
    } else if (widget.task.priority == 4) {
      priorityText = 'High Priority';
    } else if (widget.task.priority == 3) {
      priorityText = 'Medium Priority';
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: widget.theme.cardColor,
        borderRadius: BorderRadius.circular(19),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Checkbox toggle
          GestureDetector(
            onTap: () {
              setState(() {
                _isCompleted = !_isCompleted;
              });
              widget.onToggle(_isCompleted);
            },
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: _isCompleted ? const Color(0xFF5F33E1) : Colors.transparent,
                border: Border.all(
                  color: _isCompleted
                      ? const Color(0xFF5F33E1)
                      : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(7),
              ),
              child: _isCompleted
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 14),

          // Task details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Priority Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: priorityBgColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    priorityText,
                    style: TextStyle(
                      color: priorityColor,
                      fontSize: 10,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Title
                GestureDetector(
                  onTap: widget.onTap,
                  child: Text(
                    widget.task.title,
                    style: TextStyle(
                      color: _isCompleted
                          ? Colors.grey.shade500
                          : (widget.textTheme.bodyLarge?.color ?? const Color(0xFF24252C)),
                      fontSize: 15,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w600,
                      decoration: _isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
                const SizedBox(height: 6),

                // Description
                Text(
                  widget.task.description.isEmpty ? 'No description' : widget.task.description,
                  style: TextStyle(
                    color: _isCompleted
                        ? Colors.grey.shade400
                        : (widget.textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C)),
                    fontSize: 12,
                    fontFamily: 'Lexend Deca',
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
