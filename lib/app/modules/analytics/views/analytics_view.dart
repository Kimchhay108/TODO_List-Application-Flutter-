import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_pages.dart';
import '../controllers/analytics_controller.dart';

class AnalyticsView extends GetView<AnalyticsController> {
  const AnalyticsView({super.key});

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

          // Scrollable Insights Content
          Positioned(
            left: 0,
            top: 76,
            right: 0,
            bottom: 90,
            child: SafeArea(
              top: false,
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                children: [
                  _buildOverviewCard(),
                  const SizedBox(height: 24),
                  _buildWeeklyChartCard(theme, textTheme),
                  const SizedBox(height: 24),
                  _buildSectionHeader(textTheme, 'Breakdown by Priority'),
                  const SizedBox(height: 12),
                  _buildPriorityBreakdownList(theme, textTheme),
                  const SizedBox(height: 20),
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

  // Pinned Header Back Button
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
          'Insights',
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

  // Pinned Header Notification Icon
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

  // Overview Progress Card with Circular Completion Rate
  Widget _buildOverviewCard() {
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
      padding: const EdgeInsets.all(22),
      child: Obx(() {
        return Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Productivity Rate',
                    style: TextStyle(
                      color: Color(0xFFD3C5FF),
                      fontSize: 12,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Great job! Keep\ncompleting tasks.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildMiniCounter('Total', '${controller.totalTasks.value}'),
                      const SizedBox(width: 12),
                      _buildMiniCounter('Done', '${controller.completedTasks.value}'),
                      const SizedBox(width: 12),
                      _buildMiniCounter('Active', '${controller.activeTasks.value}'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Circular Progress Indicator
            SizedBox(
              width: 84,
              height: 84,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 84,
                    height: 84,
                    child: CircularProgressIndicator(
                      value: controller.completionRate.value,
                      backgroundColor: const Color(0xFF8764FF),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                      strokeWidth: 8,
                    ),
                  ),
                  Text(
                    '${(controller.completionRate.value * 100).toInt()}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildMiniCounter(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFD3C5FF),
            fontSize: 10,
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // Custom Weekly Achievements Bar Chart
  Widget _buildWeeklyChartCard(ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Obx(() {
        if (controller.isLoading.value) {
          return const SizedBox(
            height: 140,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        // Find the maximum value in weeklyData to scale heights
        double maxVal = 1.0;
        for (var val in controller.weeklyData) {
          if (val > maxVal) {
            maxVal = val;
          }
        }

        final weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tasks Done This Week',
              style: TextStyle(
                color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                fontSize: 15,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            // Chart Graphic
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (index) {
                final val = controller.weeklyData[index];
                // Calculate responsive bar height (up to 110 pixels max)
                final height = (val / maxVal) * 110 + 10;

                return Column(
                  children: [
                    Container(
                      width: 14,
                      height: height,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Color(0xFF8764FF), Color(0xFF5F33E1)],
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      weekdays[index],
                      style: TextStyle(
                        color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                        fontSize: 10,
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        );
      }),
    );
  }

  // Section Header Label
  Widget _buildSectionHeader(TextTheme textTheme, String title) {
    return Text(
      title.toUpperCase(),
      style: TextStyle(
        color: textTheme.titleSmall?.color ?? const Color(0xFF9EA3AE),
        fontSize: 11,
        fontFamily: 'Lexend Deca',
        fontWeight: FontWeight.w600,
        letterSpacing: 1.0,
      ),
    );
  }

  // List of Priority Group completion metrics
  Widget _buildPriorityBreakdownList(ThemeData theme, TextTheme textTheme) {
    final isDark = theme.brightness == Brightness.dark;

    return Obx(() {
      if (controller.isLoading.value) {
        return const SizedBox(
          height: 60,
          child: Center(child: CircularProgressIndicator()),
        );
      }
      if (controller.priorityStats.isEmpty) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              'Create tasks to view breakdown metrics',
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
        children: List.generate(controller.priorityStats.length, (index) {
          final stat = controller.priorityStats[index];

          // Determine Theme colors depending on priority type
          Color color = const Color(0xFFFFD02D);
          Color bgColor = const Color(0xFFFFF6D4);
          if (stat.name.contains('Critical')) {
            color = const Color(0xFFF478B8);
            bgColor = const Color(0xFFFFE4F2);
          } else if (stat.name.contains('High')) {
            color = const Color(0xFF9160F4);
            bgColor = const Color(0xFFEDE4FF);
          } else if (stat.name.contains('Medium')) {
            color = const Color(0xFFFF9141);
            bgColor = const Color(0xFFFFE6D4);
          }

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x04000000),
                  blurRadius: 16,
                  offset: Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(
                            Icons.label_important_rounded,
                            color: color,
                            size: 14,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          stat.name,
                          style: TextStyle(
                            color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                            fontSize: 13,
                            fontFamily: 'Lexend Deca',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${(stat.rate * 100).toInt()}% Done',
                      style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Linear Progress Line
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: stat.rate,
                    backgroundColor: isDark ? Colors.white12 : const Color(0xFFF1F3F9),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          );
        }),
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
                IconButton(
                  icon: Icon(Icons.home_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.back();
                  },
                ),
                IconButton(
                  icon: Icon(Icons.folder_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.offNamed(Routes.TODAY_TASKS);
                  },
                ),
                const SizedBox(width: 44), // Space for central FAB
                const IconButton(
                  icon: Icon(Icons.bar_chart_rounded, color: Color(0xFF5F33E1), size: 24),
                  onPressed: null, // Already here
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
                Get.toNamed(Routes.TASK_FORM);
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

  // Helper Gradient Circles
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
}
