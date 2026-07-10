import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class EditProfileView extends GetView<ProfileController> {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    // Trigger start editing to pre-fill the form controllers
    controller.startEditing();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          _buildDecorativeCircles(),
          _buildBackButton(textTheme),
          _buildHeaderTitle(textTheme),

          // Scrollable inputs column
          Positioned(
            left: 22,
            top: 76,
            right: 22,
            bottom: 0,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 24, bottom: 100),
              child: Column(
                children: [
                  _buildInputCard(theme, textTheme),
                ],
              ),
            ),
          ),

          _buildSaveButton(),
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
        onTap: () {
          controller.cancelEditing();
          Get.back();
        },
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
          'Edit Info',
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

  // Main Form Card
  Widget _buildInputCard(ThemeData theme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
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
        children: [
          _buildFormRow(theme, textTheme, Icons.person_outline_rounded, 'Name', controller.nameController),
          Divider(height: 24, color: theme.dividerColor),
          _buildFormRow(theme, textTheme, Icons.mail_outline_rounded, 'Email', controller.emailController),
          Divider(height: 24, color: theme.dividerColor),
          _buildFormRow(theme, textTheme, Icons.work_outline_rounded, 'Role', controller.roleController),
          Divider(height: 24, color: theme.dividerColor),
          _buildFormRow(theme, textTheme, Icons.phone_iphone_rounded, 'Phone', controller.phoneController),
          Divider(height: 24, color: theme.dividerColor),
          _buildFormRow(theme, textTheme, Icons.location_on_outlined, 'Location', controller.locationController),
        ],
      ),
    );
  }

  Widget _buildFormRow(
      ThemeData theme, TextTheme textTheme, IconData icon, String label, TextEditingController textController) {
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
          child: Column(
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
              const SizedBox(height: 4),
              TextFormField(
                controller: textController,
                style: TextStyle(
                  color: textTheme.bodyLarge?.color ?? const Color(0xFF24252C),
                  fontSize: 14,
                  fontFamily: 'Lexend Deca',
                  fontWeight: FontWeight.w600,
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  isDense: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Save changes submit button
  Widget _buildSaveButton() {
    return Positioned(
      left: 22,
      bottom: 24,
      right: 22,
      height: 56,
      child: GestureDetector(
        onTap: () {
          controller.saveDetails();
          Get.back();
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
          child: const Center(
            child: Text(
              'Save Changes',
              style: TextStyle(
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
}
