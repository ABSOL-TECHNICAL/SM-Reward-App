import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impal_connect/config/apptheme.dart';
import 'package:impal_connect/config/textstyle.dart';
import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';
import 'package:impal_connect/features/screens/dashboard/controller/dashboard_controller.dart';
import 'package:impal_connect/features/screens/dashboard/widgets/desktop_widgets/actioncards_dashboard.dart';
import 'package:impal_connect/features/screens/dashboard/widgets/desktop_widgets/contactinfo_dashboard.dart';
import 'package:impal_connect/features/screens/dashboard/widgets/desktop_widgets/feedback_dashboard.dart';
import 'package:impal_connect/features/screens/dashboard/widgets/desktop_widgets/oustanding_dashboard.dart';
import 'package:impal_connect/features/screens/dashboard/widgets/location_map_dashboard.dart';

class DummyDashboardPage extends StatefulWidget {
  const DummyDashboardPage({super.key});
  

  @override
  State<DummyDashboardPage> createState() => _DummyDashboardPageState();
}
class _DummyDashboardPageState extends State<DummyDashboardPage> {

  final loginCtrl = Get.find<LoginController>();
  final DashboardController dashboardCtrl = Get.put(DashboardController());

  @override
  void initState() {
    super.initState();

    // ✅ after first frame, call setLoginModel → which calls fetchOutstanding()
    WidgetsBinding.instance.addPostFrameCallback((_) {
      dashboardCtrl.setLoginModel(loginCtrl.employeeModel);
        });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    if (Get.isRegistered<DashboardController>()) {
      Get.delete<DashboardController>();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

   final customerName = loginCtrl.customerName ?? 'Customer';
    final address = loginCtrl.address ?? '';
    final city = loginCtrl.city ?? '';
    final stateName = loginCtrl.statename ?? '';
    final salesmanPhone = loginCtrl.salemannumber ?? '';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 900;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------- HEADER ROW ----------
                  SizedBox(height: 30,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // LEFT: welcome + address
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                           "Welcome!   $customerName",
                            style: AppTextStyles.bodyMedium(context).copyWith(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: Colors.black87,
                              ),
                              const SizedBox(width: 6),
                              Text(
  address.isNotEmpty
      ? address.replaceAll('\n', ', ') // remove line breaks
      : "$city, $stateName",
  style: AppTextStyles.bodyMedium(context).copyWith(fontSize: 13),
  overflow: TextOverflow.ellipsis,   
  maxLines: 1,                       
),

                            ],
                          ),
                        ],
                      ),

                      // RIGHT: contact info + theme toggle
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                               DashboardContactInfo(
        salesManNumber: salesmanPhone,
          edpNumber: "9876543210",
          branchLandline: "1234567890",
        ),
                              const SizedBox(width: 8),
                              IconButton(
                                tooltip: isDark
                                    ? 'Switch to Light Mode'
                                    : 'Switch to Dark Mode',
                                icon: Icon(
                                  isDark
                                      ? Icons.wb_sunny_outlined
                                      : Icons.dark_mode_outlined,
                                  color:
                                      Theme.of(context).colorScheme.primary,
                                ),
                                onPressed: () {
                                  if (isDark) {
                                    Get.changeTheme(
                                        AppTheme.lightTheme(context));
                                  } else {
                                    Get.changeTheme(
                                        AppTheme.darkTheme(context));
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ---------- TOP SECTION (cards + map) ----------
                  Flex(
                    direction: isWide ? Axis.horizontal : Axis.vertical,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // LEFT: ACTION CARDS
                      Expanded(
                        flex: 3,
                        child: Wrap(
                          spacing: 18,
                          runSpacing: 18,
                          children: const [
                            DashboardActionCard(
                              title: 'Place Order',
                              subtitle:
                                  'Create and submit new orders instantly',
                              color: Color(0xFF19E5C2),
                              width: 320,
                            ),
                            DashboardActionCard(
                              title: 'Recent Order',
                              subtitle:
                                  'View your latest order details and status',
                              color: Color(0xFFF9D857),
                              width: 320,
                            ),
                            DashboardActionCard(
                              title: 'Pending Orders',
                              subtitle: 'Orders waiting for processing',
                              badgeText: '7',
                              color: Color(0xFFF6AE4E),
                              width: 320,
                            ),
                            DashboardActionCard(
                              title: 'Pay Bills',
                              subtitle: 'Make secure payments online',
                              badgeText: '10',
                              color: Color(0xFF97A4F9),
                              width: 320,
                            ),
                            DashboardActionCard(
                              title: 'New Part Numbers',
                              subtitle: 'View New Part Numbers',
                              color: Color(0xFF6EC6F7),
                              width: 320,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 20, height: 20),

                      // RIGHT: MAP CARD
                      Expanded(
                        flex: 2,
                        child: DashboardLocationCard(
                          isLoading: false,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                // ---------- BOTTOM SECTION (Outstanding + Feedback) ----------
                  Flex(
                    direction: isWide ? Axis.horizontal : Axis.vertical,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Obx(
                          () => OutstandingDetailsCard(
                            // 👇 These now come from your outstandingModel
                            overdueAmount: dashboardCtrl.overdueAmount,
                            currentDues: dashboardCtrl.currentDues,
                            isLoading:
                                dashboardCtrl.isOutstandingLoading.value,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20, height: 20),
                      Expanded(
                        child: CommentsFeedbackCard(
                          onSubmit: () {
                            // TODO: handle submit
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
