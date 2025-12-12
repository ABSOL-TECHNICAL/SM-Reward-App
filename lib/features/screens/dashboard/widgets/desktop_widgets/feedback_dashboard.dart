import 'package:flutter/material.dart';
import 'package:impal_connect/config/textstyle.dart';

class CommentsFeedbackCard extends StatelessWidget {
  final VoidCallback? onSubmit;

  const CommentsFeedbackCard({super.key, this.onSubmit});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Outer card bg from theme (will be white in light, dark grey in dark)
    final Color outerBg = Theme.of(context).cardColor;

    // Inner feedback area bg
    final Color innerBg = isDark
        ? const Color(0xFF2A2C32) // darker panel in dark mode
        : const Color.fromARGB(255, 255, 254, 255); // light pink in light mode

    // Inner text color
    final Color innerTextColor =
        isDark ? Colors.white70 : Colors.grey;

    // Arrow circle bg
    final Color arrowBg =
        isDark ? Theme.of(context).cardColor : Colors.white;

    // Arrow icon color
    final Color arrowIconColor = Theme.of(context).colorScheme.primary;

    return Container(
      height: 190,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
      decoration: BoxDecoration(
        color: outerBg,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Comments/Feedback',
            style: AppTextStyles.titleSmall(
              context,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),

          /// INNER FEEDBACK AREA
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: innerBg,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.topLeft,
              child: Text(
                'Drop your feedback here',
                style: AppTextStyles.bodySmall(
                  context,
                  color: innerTextColor,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Align(
            alignment: Alignment.bottomRight,
            child: GestureDetector(
              onTap: onSubmit,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: arrowBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: arrowIconColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
