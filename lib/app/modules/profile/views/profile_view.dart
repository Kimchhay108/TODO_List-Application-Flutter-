import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_pages.dart';
import '../controllers/profile_controller.dart';
import 'edit_profile_view.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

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

          // Scrollable Content Positioned below Pinned Header and above Bottom Nav Bar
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
                  _buildAvatarSection(theme, textTheme),
                  const SizedBox(height: 24),
                  _buildStatsRow(theme, textTheme),
                  const SizedBox(height: 28),
                  _buildDetailsHeader(textTheme),
                  const SizedBox(height: 12),
                  _buildPersonalDetailsCard(theme, textTheme),
                  const SizedBox(height: 28),
                  _buildSectionHeader(textTheme, 'Preferences'),
                  const SizedBox(height: 12),
                  _buildPreferencesCard(theme, textTheme),
                  const SizedBox(height: 28),
                  _buildLogoutButton(),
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
          'Profile',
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

  // Premium Avatar Section with Double Gradient Border rings
  Widget _buildAvatarSection(ThemeData theme, TextTheme textTheme) {
    return Column(
      children: [
        Container(
          width: 104,
          height: 104,
          padding: const EdgeInsets.all(4),
          decoration: const ShapeDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF5F33E1), Color(0xFF9160F4)],
            ),
            shape: OvalBorder(),
          ),
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              shape: BoxShape.circle,
            ),
            child: Container(
              decoration: const ShapeDecoration(
                color: Color(0xFF5F33E1),
                shape: OvalBorder(),
              ),
              child: Center(
                child: Obx(() {
                  return Text(
                    controller.initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w600,
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Obx(() {
          return Text(
            controller.name.value,
            style: TextStyle(
              color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
              fontSize: 22,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w600,
            ),
          );
        }),
        Obx(() {
          return Text(
            controller.email.value,
            style: TextStyle(
              color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
              fontSize: 14,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w400,
            ),
          );
        }),
      ],
    );
  }

  // Dashboard Stats/Metrics Grid Row
  Widget _buildStatsRow(ThemeData theme, TextTheme textTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCard(theme, textTheme, 'Tasks', '12', const Color(0xFF0087FF)),
        const SizedBox(width: 12),
        _buildStatCard(theme, textTheme, 'Completed', '8', const Color(0xFF27AE60)),
        const SizedBox(width: 12),
        _buildStatCard(theme, textTheme, 'Active', '4', const Color(0xFFFF7D53)),
      ],
    );
  }

  Widget _buildStatCard(ThemeData theme, TextTheme textTheme, String label, String value, Color color) {
    return Expanded(
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x05000000),
              blurRadius: 16,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 20,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                fontSize: 12,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Section Label Header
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

  // Details Header with Navigation click
  Widget _buildDetailsHeader(TextTheme textTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSectionHeader(textTheme, 'Personal Details'),
        GestureDetector(
          onTap: () => Get.to(() => const EditProfileView()),
          child: const Row(
            children: [
              Icon(Icons.edit_rounded, color: Color(0xFF5F33E1), size: 14),
              SizedBox(width: 4),
              Text(
                'Edit',
                style: TextStyle(
                  color: Color(0xFF5F33E1),
                  fontSize: 13,
                  fontFamily: 'Lexend Deca',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Personal Information Card Widget
  Widget _buildPersonalDetailsCard(ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Obx(() {
        return Column(
          children: [
            _buildDetailRow(textTheme, Icons.person_outline_rounded, 'Name', controller.name.value),
            Divider(height: 24, color: theme.dividerColor),
            _buildDetailRow(textTheme, Icons.mail_outline_rounded, 'Email', controller.email.value),
            Divider(height: 24, color: theme.dividerColor),
            _buildDetailRow(textTheme, Icons.work_outline_rounded, 'Role', controller.role.value),
            Divider(height: 24, color: theme.dividerColor),
            _buildDetailRow(textTheme, Icons.phone_iphone_rounded, 'Phone', controller.phone.value),
            Divider(height: 24, color: theme.dividerColor),
            _buildDetailRow(textTheme, Icons.location_on_outlined, 'Location', controller.location.value),
          ],
        );
      }),
    );
  }

  Widget _buildDetailRow(TextTheme textTheme, IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: const ShapeDecoration(
            color: Color(0xFFEEE9FF),
            shape: OvalBorder(),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF5F33E1),
            size: 18,
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: textTheme.titleSmall?.color ?? const Color(0xFF6E6A7C),
                fontSize: 11,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w400,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                fontSize: 14,
                fontFamily: 'Lexend Deca',
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Preference Settings Card Widget (Interactive Switches)
  Widget _buildPreferencesCard(ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 24,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Obx(() {
        return Column(
          children: [
            _buildToggleRow(
              textTheme,
              Icons.dark_mode_outlined,
              'Dark Mode',
              controller.isDarkMode.value,
              controller.toggleDarkMode,
            ),
            Divider(height: 20, color: theme.dividerColor),
            _buildToggleRow(
              textTheme,
              Icons.notifications_none_rounded,
              'Notifications',
              controller.isNotificationsEnabled.value,
              controller.toggleNotifications,
            ),
          ],
        );
      }),
    );
  }

  Widget _buildToggleRow(TextTheme textTheme, IconData icon, String label, bool value, ValueChanged<bool> onChanged) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: const ShapeDecoration(
            color: Color(0xFFEEE9FF),
            shape: OvalBorder(),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF5F33E1),
            size: 18,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
              fontSize: 14,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Switch.adaptive(
          value: value,
          activeColor: const Color(0xFF5F33E1),
          onChanged: onChanged,
        ),
      ],
    );
  }

  // Premium Logout Outline Button
  Widget _buildLogoutButton() {
    return GestureDetector(
      onTap: () {
        Get.defaultDialog(
          title: 'Sign Out',
          middleText: 'Are you sure you want to sign out?',
          textCancel: 'Cancel',
          textConfirm: 'Sign Out',
          confirmTextColor: Colors.white,
          buttonColor: const Color(0xFFFF5E79),
          onConfirm: () {
            Get.back(); // close dialog
            Get.offAllNamed(Routes.WELCOME);
          },
        );
      },
      child: Container(
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(
          color: const Color(0xFFFFECEF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0x4CFF5E79)),
        ),
        child: const Center(
          child: Text(
            'Log Out',
            style: TextStyle(
              color: Color(0xFFFF5E79),
              fontSize: 16,
              fontFamily: 'Lexend Deca',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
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
                IconButton(
                  icon: Icon(Icons.folder_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.offNamed(Routes.TODAY_TASKS);
                  },
                ),
                const SizedBox(width: 44), // Space for central FAB
                IconButton(
                  icon: Icon(Icons.bar_chart_rounded, color: inactiveColor, size: 24),
                  onPressed: () {
                    Get.offNamed(Routes.ANALYTICS);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.person_rounded, color: Color(0xFF5F33E1), size: 24),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // Central Floating Action Button (FAB)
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
