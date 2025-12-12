import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impal_connect/config/apptheme.dart';
import 'package:impal_connect/config/textstyle.dart';
import 'package:impal_connect/core/global_widgets/header.dart';
import 'package:impal_connect/features/screens/faq/faq.dart';
import 'package:impal_connect/features/screens/buy_again/view/desktop_buyagain.dart';
import 'package:impal_connect/features/screens/dashboard/view/desktop_dashboard.dart';
import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';
import 'package:impal_connect/core/global_widgets/custom_alertbox.dart';
import 'package:impal_connect/features/screens/feedback/view/desktop_feedback.dart';
import 'package:impal_connect/features/screens/profile/view/desktop_profile.dart';

class NavigationItem {
  final Widget page;
  final IconData icon;
  final String label;

  NavigationItem({
    required this.page,
    required this.icon,
    required this.label,
  });
}

class DesktopNavigation extends StatefulWidget {
  const DesktopNavigation({super.key});

  @override
  State<DesktopNavigation> createState() => _DesktopNavigationState();
}

class _DesktopNavigationState extends State<DesktopNavigation> {
  int currentSelectedIndex = 0;

  final LoginController _loginController = Get.find<LoginController>();

  late final List<NavigationItem> _items = [
  NavigationItem(
    page: const DummyDashboardPage(),
    icon: Icons.home,
    label: "Home",
  ),
  NavigationItem(
    page: const FeedbackPage(),
    icon: Icons.forum_outlined,
    label: "Feedback",
  ),
  NavigationItem(
    page: const Buyagain(),
    icon: Icons.shopping_bag_outlined,
    label: "Buy Again",
  ),
  NavigationItem(
    page: const Buyagain(),
    icon: Icons.insert_chart_outlined,
    label: "Reports",
  ),
  NavigationItem(
    page: const FaqPage(),
    icon: Icons.help_outline,
    label: "FAQ",
  ),
  NavigationItem(
    page: const Buyagain(),
    icon: Icons.receipt_long_outlined,
    label: "SOA",
  ),
  NavigationItem(
    page: const DesktopProfile(),
    icon: Icons.person_outline,
    label: "Account",
  ),
];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // 🔥 Sidebar colors based on theme mode
    // Light mode  -> dark sidebar + white icons/text
    // Dark mode   -> white sidebar + black icons/text
    final Color sidebarBg = isDark ? Colors.white : Colors.black;
    final Color iconColor = isDark ? Colors.black : Colors.white;
    final Color selectedIconColor = AppTheme.primaryColor;
    // ignore: deprecated_member_use
    final Color textColor = iconColor.withOpacity(0.85);

    final int logoutIndex = _items.length;

    return Scaffold(
      body: Column(
        children: [
          // 🔥 Sticky Global App Bar
          GlobalAppBar(title: _items[currentSelectedIndex].label),
          
          Expanded(
            child: Row(
              children: [
                // Sidebar
                Container(
                  color: sidebarBg,
                  child: NavigationRail(
                    backgroundColor: sidebarBg,
                    selectedIndex: currentSelectedIndex,
                    labelType: NavigationRailLabelType.all,
                    groupAlignment: 0.0,
                    elevation: 8.0,

                    // TAP HANDLING
                    onDestinationSelected: (int index) async {
                      if (index == logoutIndex) {
                        _showLogoutDialog();
                      } else {
                        setState(() => currentSelectedIndex = index);
                      }
                    },

                    // ✅ Use AppTextStyles for labels
                    selectedLabelTextStyle: AppTextStyles.bodyLarge(
                      context,
                      color: selectedIconColor,
                      fontWeight: FontWeight.w700,
                    ),
                    unselectedLabelTextStyle: AppTextStyles.bodyLarge(
                      context,
                      color: textColor,
                    ),

                    // DESTINATIONS
                    destinations: [
                      ..._items.map(
                        (item) => _buildDestination(
                          item.icon,
                          item.label,
                          iconColor,
                          selectedIconColor,
                        ),
                      ),
                      _buildDestination(
                        Icons.logout,
                        "Logout",
                        iconColor,
                        selectedIconColor,
                      ),
                    ],
                  ),
                ),

                // PAGE CONTENT
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _items[currentSelectedIndex].page,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  NavigationRailDestination _buildDestination(
    IconData icon,
    String label,
    Color iconColor,
    Color selectedIconColor,
  ) {
    return NavigationRailDestination(
      icon: Icon(icon, color: iconColor),
      selectedIcon: Icon(icon, color: selectedIconColor),
      label: Text(label),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          title: 'Logout Confirmation',
          message: 'Are you sure you want to log out?',
          onConfirm: () async {
            final isLoggedOut = await _loginController.logout();
            if (isLoggedOut) {
              // navigation handled in controller
            }
          },
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }
}