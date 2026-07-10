import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_pages.dart';
import '../../../data/models/task_model.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          _buildDecorativeCircles(),

          // Scrollable Main Content
          Positioned.fill(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                children: [
                  _buildProfileHeader(textTheme),
                  const SizedBox(height: 24),
                  _buildProgressCard(),
                  const SizedBox(height: 28),
                  _buildInProgressHeader(theme, textTheme),
                  const SizedBox(height: 16),
                  _buildInProgressList(theme, textTheme),
                  const SizedBox(height: 28),
                  _buildTaskGroupsHeader(textTheme),
                  const SizedBox(height: 16),
                  _buildTaskGroupsList(theme, textTheme),
                  const SizedBox(height: 90), // Offset to avoid navigation bar overlap
                ],
              ),
            ),
          ),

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

  // Profile Header Row
  Widget _buildProfileHeader(TextTheme textTheme) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: const ShapeDecoration(
            color: Color(0xFF5F33E1),
            shape: OvalBorder(),
          ),
          child: const Center(
            child: Text(
              'LV',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello!',
              style: TextStyle(
                color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                fontSize: 13,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w400,
              ),
            ),
            Text(
              'Livia Vaccaro',
              style: TextStyle(
                color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                fontSize: 19,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Today's Progress Banner Card
  Widget _buildProgressCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF5F33E1),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F5F33E1),
            blurRadius: 20,
            offset: Offset(0, 8),
          )
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your today’s task\nalmost done!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontFamily: 'Lexend Deca',
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(Routes.TODAY_TASKS);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'View Task',
                      style: TextStyle(
                        color: Color(0xFF5F33E1),
                        fontSize: 12,
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Dynamic Progress Wheel
          SizedBox(
            width: 76,
            height: 76,
            child: Obx(() {
              return Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 76,
                    height: 76,
                    child: CircularProgressIndicator(
                      value: controller.completionPercentage,
                      backgroundColor: const Color(0xFF8764FF),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                      strokeWidth: 8,
                    ),
                  ),
                  Text(
                    '${(controller.completionPercentage * 100).toInt()}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  // In Progress Header Label
  Widget _buildInProgressHeader(ThemeData theme, TextTheme textTheme) {
    return Row(
      children: [
        Text(
          'In Progress',
          style: TextStyle(
            color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
            fontSize: 19,
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 12),
        Obx(() {
          return Container(
            width: 20,
            height: 20,
            decoration: const ShapeDecoration(
              color: Color(0xFFEFE8FF),
              shape: OvalBorder(),
            ),
            child: Center(
              child: Text(
                '${controller.inProgressTasks.length}',
                style: const TextStyle(
                  color: Color(0xFF5F33E1),
                  fontSize: 11,
                  fontFamily: 'Lexend Deca',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  // In Progress Horizontal Scroll List
  Widget _buildInProgressList(ThemeData theme, TextTheme textTheme) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const SizedBox(
          height: 116,
          child: Center(child: CircularProgressIndicator()),
        );
      }
      if (controller.inProgressTasks.isEmpty) {
        return Container(
          height: 116,
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(19),
          ),
          child: Center(
            child: Text(
              'No ongoing tasks at the moment',
              style: TextStyle(
                color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                fontSize: 13,
                fontFamily: 'Lexend Deca',
              ),
            ),
          ),
        );
      }

      return SizedBox(
        height: 116,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: controller.inProgressTasks.length,
          itemBuilder: (context, index) {
            final task = controller.inProgressTasks[index];
            return _buildInProgressCard(task, index, theme, textTheme);
          },
        ),
      );
    });
  }

  // Task Groups Header
  Widget _buildTaskGroupsHeader(TextTheme textTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Task Groups',
          style: TextStyle(
            color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
            fontSize: 19,
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.w600,
          ),
        ),
        GestureDetector(
          onTap: () {
            Get.toNamed(Routes.TODAY_TASKS);
          },
          child: const Text(
            'See All',
            style: TextStyle(
              color: Color(0xFF5F33E1),
              fontSize: 13,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // Task Groups list Column
  Widget _buildTaskGroupsList(ThemeData theme, TextTheme textTheme) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const SizedBox(
          height: 60,
          child: Center(child: CircularProgressIndicator()),
        );
      }
      if (controller.priorityGroups.isEmpty) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(19),
          ),
          child: Center(
            child: Text(
              'Create your first task to see task groups!',
              style: TextStyle(
                color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                fontSize: 13,
                fontFamily: 'Lexend Deca',
              ),
            ),
          ),
        );
      }

      return Column(
        children: controller.priorityGroups.map((group) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildTaskGroupItem(group, theme, textTheme),
          );
        }).toList(),
      );
    });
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
                const IconButton(
                  icon: Icon(Icons.home_rounded, color: Color(0xFF5F33E1), size: 24),
                  onPressed: null, // Already Home
                ),
                IconButton(
                  icon: Icon(Icons.folder_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.toNamed(Routes.TODAY_TASKS);
                  },
                ),
                const SizedBox(width: 44), // Space for central FAB
                IconButton(
                  icon: Icon(Icons.bar_chart_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.toNamed(Routes.ANALYTICS);
                  },
                ),
                IconButton(
                  icon: Icon(Icons.person_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.toNamed(Routes.PROFILE);
                  },
                ),
              ],
            ),
          ),

          // Central FAB (Create Task trigger)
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

  Widget _buildInProgressCard(Task task, int index, ThemeData theme, TextTheme textTheme) {
    final isEven = index % 2 == 0;
    final isDark = theme.brightness == Brightness.dark;
    
    // Choose softer colors that work well in dark mode
    final bgColor = isDark
        ? (isEven ? const Color(0xFF1E2D4A) : const Color(0xFF33231F))
        : (isEven ? const Color(0xFFE6F3FF) : const Color(0xFFFFE8E1));
        
    final progressColor = isEven ? const Color(0xFF0087FF) : const Color(0xFFFF7D53);

    String priorityText = 'Low Priority';
    if (task.priority == 5) {
      priorityText = 'Critical Priority';
    } else if (task.priority == 4) {
      priorityText = 'High Priority';
    } else if (task.priority == 3) {
      priorityText = 'Medium Priority';
    }

    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.TASK_FORM, arguments: task)?.then((_) => controller.fetchTasks());
      },
      child: Container(
        width: 202,
        height: 116,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(19),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              priorityText,
              style: TextStyle(
                color: isDark ? Colors.grey.shade400 : const Color(0xFF6E6A7C),
                fontSize: 11,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: Text(
                task.title,
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontSize: 14,
                  fontFamily: 'Lexend Deca',
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 8),
            Stack(
              children: [
                Container(
                  width: 170,
                  height: 6,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.white,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                Container(
                  width: 170 * (task.priority / 5.0),
                  height: 6,
                  decoration: BoxDecoration(
                    color: progressColor,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskGroupItem(PriorityGroup group, ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      height: 66,
      decoration: ShapeDecoration(
        color: theme.cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 32,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: ShapeDecoration(
              color: group.backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9),
              ),
            ),
            child: Icon(
              Icons.assignment_rounded,
              color: group.color,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  group.name,
                  style: TextStyle(
                    color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                    fontSize: 14,
                    fontFamily: 'Lexend Deca',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${group.totalTasks} Tasks',
                  style: TextStyle(
                    color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                    fontSize: 11,
                    fontFamily: 'Lexend Deca',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 42,
                  height: 42,
                  child: CircularProgressIndicator(
                    value: group.completionRate,
                    backgroundColor: group.backgroundColor,
                    valueColor: AlwaysStoppedAnimation<Color>(group.color),
                    strokeWidth: 4,
                  ),
                ),
                Text(
                  '${(group.completionRate * 100).toInt()}%',
                  style: TextStyle(
                    color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                    fontSize: 10,
                    fontFamily: 'Lexend Deca',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
