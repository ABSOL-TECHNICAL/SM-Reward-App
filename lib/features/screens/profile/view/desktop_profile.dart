import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impal_connect/config/textstyle.dart';
import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';
 
class DesktopProfile extends GetView<LoginController> {
  const DesktopProfile({super.key});
 
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<LoginController>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
 
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDark ? Colors.white10 : Colors.grey.shade200,
                ),
                boxShadow: isDark
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LayoutBuilder(builder: (context, constraints) {
                    final double spacing = 30;
                    final double colWidth = (constraints.maxWidth - spacing) / 2;
 
                    Widget pair(String label, String? value) {
                      final display = (value == null || value.trim().isEmpty) ? '-' : value.trim();
 
                      return SizedBox(
                        width: colWidth,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                label,
                                style: AppTextStyles.bodySmall(
                                  context,
                                  fontWeight: FontWeight.w600,
                                ).copyWith(
                                  fontSize: 12,
                                  color: isDark
                                      ? Colors.white.withOpacity(0.7)
                                      : theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Text(
                                      display,
                                      style: AppTextStyles.bodySmall(context).copyWith(
                                        fontSize: 13,
                                        color: isDark
                                            ? Colors.white
                                            : theme.textTheme.bodyLarge?.color,
                                        height: 1.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }
 
                    return Wrap(
                      spacing: spacing,
                      runSpacing: 18,
                      children: [
                         pair("Name", ctrl.customerName),
                        pair("Email", ctrl.emailId),
                        pair("Mobile", ctrl.phone),
 
                        pair("Contact Person", ctrl.customerName),
                        pair("GST", ctrl.gst),
                        pair("PAN", ctrl.pan),
 
                        pair("Registration Type", "Registered"),
                        pair("Terms", ctrl.terms),
                        pair("Address", ctrl.address),
 
                        pair("Town", ctrl.townName),
                        pair("City", ctrl.city),
                        pair("State", ctrl.statename),
 
                        pair("District", ctrl.districtname),
                        pair("Pincode", ctrl.zipcode),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
 
 