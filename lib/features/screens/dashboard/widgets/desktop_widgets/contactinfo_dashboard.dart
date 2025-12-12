import 'package:flutter/material.dart';
import 'package:impal_connect/config/textstyle.dart';

class DashboardContactInfo extends StatelessWidget {
   final String salesManNumber;
  final String edpNumber;
  final String branchLandline;

  const DashboardContactInfo({
    super.key,
     required this.salesManNumber,
    required this.edpNumber,
    required this.branchLandline,
  });

  @override
  Widget build(BuildContext context) {
    // Label: smaller, bold, muted color based on theme
    final labelStyle = AppTextStyles.bodySmall(
      context,
      fontWeight: FontWeight.w700,
      fontSize: 12
      // 👆 no hard-coded color, uses _defaultBodyMutedColor (light/dark aware)
    );

    // Value: same size, stronger + main body color based on theme
    final valueStyle = AppTextStyles.bodySmall(
      context,
      fontWeight: FontWeight.w600,
      fontSize: 12,
      color: AppTextStyles.bodyMedium(context).color, // main text color
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
         _infoRow("Sales Man", salesManNumber, labelStyle, valueStyle),
        _infoRow("EDP", edpNumber, labelStyle, valueStyle),
        _infoRow("Branch Landline", branchLandline, labelStyle, valueStyle),
      ],
    );
  }

  Widget _infoRow(
    String label,
    String value,
    TextStyle labelStyle,
    TextStyle valueStyle,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("$label : ", style: labelStyle),
          Text(value, style: valueStyle),
        ],
      ),
    );
  }
}
