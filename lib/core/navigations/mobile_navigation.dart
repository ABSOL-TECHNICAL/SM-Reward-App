import 'dart:math';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:impal_connect/config/textstyle.dart';
import 'package:impal_connect/core/global_widgets/custom_alertbox.dart';
import 'package:impal_connect/features/screens/buy_again/view/desktop_buyagain.dart';
import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';


class MobileNavigation extends StatefulWidget {
  static String routeName = "/MobileNavigation";

  const MobileNavigation({super.key});

  @override
  State<MobileNavigation> createState() => _MobileNavigationState();
}

class _MobileNavigationState extends State<MobileNavigation> {
  int currentSelectedIndex = 0;

  // GetX controller for logout
  final LoginController _loginController = Get.find<LoginController>();

  final List<Widget> pages = [
    const Buyagain(),
    Buyagain(),
  ];

  void updateCurrentIndex(int index) {
    setState(() {
      currentSelectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final scaffoldBg = Colors.white; // same as HRMS
    final navBarColor = isDarkMode
        ? const Color(0xFF1E1E2C)
        : const Color.fromARGB(255, 44, 84, 211);

    final buttonBgColor = isDarkMode
        ? const Color(0xFF33334D)
        : const Color.fromARGB(255, 6, 17, 20);

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: scaffoldBg,

        // 🔝 TOP APP BAR WITH LOGOUT ICON
        appBar: AppBar(
          backgroundColor: navBarColor,
          elevation: 0,
          title: const Text('Dashboard'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: _showLogoutDialog, // 👈 show custom dialog
            ),
          ],
        ),

        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: pages[currentSelectedIndex],
        ),

        bottomNavigationBar: CurvedNavigationBar(
          index: currentSelectedIndex,
          backgroundColor: scaffoldBg,
          color: navBarColor,
          buttonBackgroundColor: buttonBgColor,
          height: min(MediaQuery.of(context).size.height * 0.08, 75.0),
          onTap: updateCurrentIndex,
          animationDuration: const Duration(milliseconds: 300),
          animationCurve: Curves.easeInOut,
          items: [
            _buildCurvedNavBarItem(
              context: context,
              icon: Icons.home_outlined,
              label: 'Home',
              isActive: currentSelectedIndex == 0,
              isDarkMode: isDarkMode,
            ),
            _buildCurvedNavBarItem(
              context: context,
              icon: Icons.menu,
              label: 'Menu',
              isActive: currentSelectedIndex == 1,
              isDarkMode: isDarkMode,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurvedNavBarItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool isActive,
    required bool isDarkMode,
  }) {
    final activeColor = Colors.white;
    final inactiveColor =
        isDarkMode ? Colors.grey.shade500 : Colors.white.withOpacity(0.85);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: isActive ? 26 : 24,
          color: isActive ? activeColor : inactiveColor,
        ),
        Text(
          label,
          style: AppTextStyles.bodySmall(
            context,
            color: isActive ? activeColor : inactiveColor,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Future<bool> _onWillPop() async {
    if (currentSelectedIndex != 0) {
      updateCurrentIndex(0);
      return false;
    }
    return true;
  }

  // 🔔 Custom logout confirmation dialog
  void _showLogoutDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // optional: force user to choose
      builder: (BuildContext dialogContext) {
        return CustomAlertDialog(
          title: 'Logout Confirmation',
          message: 'Are you sure you want to log out?',
          onConfirm: () async {
            Navigator.of(dialogContext).pop(); // close dialog first
            await _loginController.logout();
            // navigation + snackbars handled inside logout()
          },
          onCancel: () {
            Navigator.of(dialogContext).pop(); // just close dialog
          },
        );
      },
    );
  }
}
