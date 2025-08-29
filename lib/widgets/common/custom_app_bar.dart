import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../core/constants/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showLogout;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showLogout = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 2,
      actions: [
        ...?actions,
        if (showLogout)
          // ห่อปุ่ม PopupMenuButton ด้วย Container เพื่อเพิ่มพื้นหลังที่เห็นชัด
          Container(
            margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
            decoration: BoxDecoration(
              // พื้นหลังสีขาวแบบโปร่งใส
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              // เพิ่มเส้นขอบบางๆ เพื่อความชัดเจน
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
              // เพิ่มเงาเล็กน้อย
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: PopupMenuButton<String>(
              // ใช้สามขีดแทนไอคอน พร้อมจัดให้อยู่ตรงกลาง
              icon: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 20,
                      height: 2.5,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 20,
                      height: 2.5,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 20,
                      height: 2.5,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),
              // ปรับตำแหน่ง popup
              offset: const Offset(0, 10),
              // ปรับรูปแบบ popup
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 8,
              color: Colors.white,
              onSelected: (value) async {
                await _handleMenuSelection(context, value);
              },
              itemBuilder: (BuildContext context) => [
                // Profile Menu Item
                PopupMenuItem<String>(
                  value: 'profile',
                  child: _buildMenuItem(
                    icon: Icons.person_outline,
                    title: 'โปรไฟล์',
                    iconColor: AppColors.primary,
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                  ),
                ),
                // Settings Menu Item
                PopupMenuItem<String>(
                  value: 'settings',
                  child: _buildMenuItem(
                    icon: Icons.settings_outlined,
                    title: 'ตั้งค่า',
                    iconColor: AppColors.secondary,
                    backgroundColor: AppColors.secondary.withOpacity(0.1),
                  ),
                ),
                // Divider
                const PopupMenuDivider(),
                // Logout Menu Item
                PopupMenuItem<String>(
                  value: 'logout',
                  child: _buildMenuItem(
                    icon: Icons.logout_outlined,
                    title: 'ออกจากระบบ',
                    iconColor: AppColors.error,
                    backgroundColor: AppColors.error.withOpacity(0.1),
                    textColor: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // Helper method สำหรับสร้าง menu item ที่สวยงาม
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required Color iconColor,
    required Color backgroundColor,
    Color? textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: textColor ?? AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Handle menu selection
  Future<void> _handleMenuSelection(BuildContext context, String value) async {
    switch (value) {
      case 'profile':
        // TODO: Navigate to profile screen
        _showFeatureNotAvailable(context, 'โปรไฟล์');
        break;
      case 'settings':
        // TODO: Navigate to settings screen
        _showFeatureNotAvailable(context, 'ตั้งค่า');
        break;
      case 'logout':
        await _showLogoutConfirmation(context);
        break;
    }
  }

  // Show logout confirmation dialog
  Future<void> _showLogoutConfirmation(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.logout,
                  color: AppColors.error,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'ออกจากระบบ',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          content: const Text(
            'คุณต้องการออกจากระบบหรือไม่?',
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'ยกเลิก',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                final authProvider = Provider.of<AuthProvider>(context, listen: false);
                await authProvider.logout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 2,
              ),
              child: const Text(
                'ออกจากระบบ',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Temporary method for features not yet implemented
  void _showFeatureNotAvailable(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - ฟีเจอร์นี้กำลังพัฒนา'),
        backgroundColor: AppColors.info,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}