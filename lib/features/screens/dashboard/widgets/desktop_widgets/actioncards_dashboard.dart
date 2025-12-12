import 'package:flutter/material.dart';
import 'package:impal_connect/config/textstyle.dart';
import 'package:impal_connect/core/global_widgets/shimmer_widget.dart';

class DashboardActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? badgeText;
  final Color color; // solid background color
  final VoidCallback? onTap;

  /// if true → show shimmer placeholder instead of card
  final bool isLoading;

  /// optional fixed width if needed
  final double? width;

  const DashboardActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.color,
    this.badgeText,
    this.onTap,
    this.isLoading = false,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: isLoading
          ? const ShimmerCard(
              height: 95,
              borderRadius: BorderRadius.all(Radius.circular(22)),
            )
          : GestureDetector(
              onTap: onTap,
              child: Container(
                height: 95,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            title,
                            style: AppTextStyles.titleSmall(
                              context,
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodySmall(
                              context,
                              color: Colors.black.withOpacity(0.65),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Row(
                      children: [
                        if (badgeText != null) ...[
                          Text(
                            badgeText!,
                            style: AppTextStyles.titleSmall(
                              context,
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_forward,
                            size: 18,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
