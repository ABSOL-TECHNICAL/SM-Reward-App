import 'package:flutter/material.dart';
import 'package:impal_connect/config/textstyle.dart';

class OutstandingDetailsCard extends StatelessWidget {
  final String overdueAmount;
  final String currentDues;
  final bool isLoading;

  const OutstandingDetailsCard({
    super.key,
    required this.overdueAmount,
    required this.currentDues,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cardDecoration = BoxDecoration(
      color: Theme.of(context).cardColor, // from AppTheme
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 14,
          offset: const Offset(0, 8),
        ),
      ],
    );

    // 🔹 Badge colors
    final Color badgeBg =
        isDark ? Colors.white10 : const Color(0xFFF4F4F6);
    final Color badgeTextColor =
        isDark ? Colors.white70 : Colors.black87;

    if (isLoading) {
      return Container(
        height: 190,
        decoration: cardDecoration,
      );
    }

    return Container(
      height: 190,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
      decoration: cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9FFF3), // light mint icon bg
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.show_chart_rounded,
                      size: 16,
                      color: Color(0xFF1EB980), // mint green
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Outstanding Details',
                    style: AppTextStyles.titleSmall(
                      context,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              /// THIS MONTH BADGE (theme-aware)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'This Month',
                  style: AppTextStyles.bodySmall(
                    context,
                    fontWeight: FontWeight.w500,
                    color: badgeTextColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// OVERDUE
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Overdue :  ',
                  style: AppTextStyles.bodyMedium(
                    context,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextSpan(
                  text: overdueAmount,
                  style: AppTextStyles.bodyMedium(
                    context,
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          /// CURRENT DUES
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Current Dues :  ',
                  style: AppTextStyles.bodyMedium(
                    context,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextSpan(
                  text: currentDues,
                  style: AppTextStyles.bodyMedium(
                    context,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
