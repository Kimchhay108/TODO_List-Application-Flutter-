import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_pages.dart';
import '../controllers/welcome_controller.dart';

class WelcomeView extends GetView<WelcomeController> {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          _buildDecorativeCircles(),

          // Main Responsive Content
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 32,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          const Spacer(flex: 2),
                          _buildCentralIllustration(theme, textTheme),
                          const Spacer(flex: 1),
                          const SizedBox(height: 24),
                          _buildTextContent(textTheme),
                          const Spacer(flex: 2),
                          const SizedBox(height: 32),
                          _buildStartButton(),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget Builders ---

  // Gradient Background Decorative Circles
  Widget _buildDecorativeCircles() {
    return Stack(
      children: [
        Positioned(
          right: -40,
          top: 170,
          child: _buildGradientCircle(100, [const Color(0xFF2555FF), const Color(0x3F2454FF)]),
        ),
        Positioned(
          left: 10,
          bottom: 220,
          child: _buildGradientCircle(90, [const Color(0xFF46BCF0), const Color(0x2646B2F0)]),
        ),
        Positioned(
          right: 20,
          bottom: 50,
          child: _buildGradientCircle(90, [const Color(0xFFF0B646), const Color(0x2646F08A)]),
        ),
        Positioned(
          left: -40,
          top: 70,
          child: _buildGradientCircle(110, [const Color(0xFF46F07F), const Color(0x2646F08A)]),
        ),
        Positioned(
          right: 20,
          top: -40,
          child: _buildGradientCircle(110, [const Color(0xFFECF046), const Color(0x26F0E946)]),
        ),
      ],
    );
  }

  // Central Illustration Vector Layout
  Widget _buildCentralIllustration(ThemeData theme, TextTheme textTheme) {
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: SizedBox(
        width: 320,
        height: 300,
        child: Stack(
          children: [
            // Central mock task card
            Positioned(
              left: 80,
              top: 40,
              child: Container(
                width: 159,
                height: 184,
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x265F33E1),
                      blurRadius: 24,
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 32,
                          height: 6,
                          decoration: BoxDecoration(
                            color: const Color(0x335F33E1),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const Icon(Icons.more_horiz, size: 16, color: Colors.grey),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _buildMockTask(theme, textTheme, true, 'UI Design'),
                    const SizedBox(height: 12),
                    _buildMockTask(theme, textTheme, true, 'Database'),
                    const SizedBox(height: 12),
                    _buildMockTask(theme, textTheme, false, 'Analytics'),
                  ],
                ),
              ),
            ),

            // Floating Badges & Icons
            Positioned(
              left: 51,
              top: 172,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF241C40) : const Color(0xFFEFE8FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(Icons.calendar_today_rounded, color: Color(0xFF5F33E1), size: 18),
                ),
              ),
            ),
            Positioned(
              left: 76,
              top: 10,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF4A1A22) : const Color(0xFFFFECEF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(Icons.notifications_active_rounded, color: Color(0xFFFF5E79), size: 18),
                ),
              ),
            ),
            Positioned(
              left: 230,
              top: 153,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0F3A22) : const Color(0xFFE2F9EB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(Icons.trending_up_rounded, color: Color(0xFF27AE60), size: 20),
                ),
              ),
            ),
            const Positioned(
              left: 56,
              top: 73,
              child: Icon(Icons.star_rounded, color: Color(0xFFF2C94C), size: 24),
            ),
            const Positioned(
              left: 57,
              top: 220,
              child: Icon(Icons.alarm_on_rounded, color: Color(0xFF2F80ED), size: 20),
            ),
            Positioned(
              left: 225,
              top: 29,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0F3045) : const Color(0xFFD6F0FF),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.check_circle_rounded, color: Color(0xFF2D9CDB), size: 18),
                ),
              ),
            ),

            // Decorative Dots
            Positioned(
              left: 222,
              top: 276,
              child: _buildDot(8, const Color(0xFFE9EC2A)),
            ),
            Positioned(
              left: 110,
              top: 284,
              child: _buildDot(8, const Color(0xFFFFD6E3)),
            ),
            Positioned(
              left: 224,
              top: -3,
              child: _buildDot(8, const Color(0xFF91DEFF)),
            ),
            Positioned(
              left: 174,
              top: 16,
              child: _buildDot(4, const Color(0xFFBD9FFF)),
            ),
            Positioned(
              left: 253,
              top: 255,
              child: _buildDot(4, const Color(0xFF7EFBA9)),
            ),
            Positioned(
              left: 148,
              top: 298,
              child: _buildDot(4, const Color(0xFFA3E6F8)),
            ),
          ],
        ),
      ),
    );
  }

  // Heading & Subheading Content Blocks
  Widget _buildTextContent(TextTheme textTheme) {
    return Column(
      children: [
        Text(
          'Task Management &\nTo-Do List',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
            fontSize: 24,
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'This productive tool is designed to help\nyou better manage your task \nproject-wise conveniently!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
            fontSize: 14,
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  // "Let's Start" Navigation Button
  Widget _buildStartButton() {
    return GestureDetector(
      onTap: () {
        Get.offAllNamed(Routes.HOME);
      },
      child: Container(
        width: double.infinity,
        height: 56,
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
        child: const Center(
          child: Text(
            'Let’s Start',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  // --- Helpers ---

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

  Widget _buildDot(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: ShapeDecoration(
        color: color,
        shape: const OvalBorder(),
      ),
    );
  }

  Widget _buildMockTask(ThemeData theme, TextTheme textTheme, bool checked, String text) {
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: checked ? const Color(0xFF5F33E1) : Colors.transparent,
            border: Border.all(
              color: checked
                  ? const Color(0xFF5F33E1)
                  : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(5),
          ),
          child: checked ? const Icon(Icons.check, size: 12, color: Colors.white) : null,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: checked
                  ? Colors.grey.shade500
                  : (textTheme.bodyLarge?.color ?? const Color(0xFF24252C)),
              fontSize: 12,
              fontWeight: FontWeight.w500,
              decoration: checked ? TextDecoration.lineThrough : null,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
