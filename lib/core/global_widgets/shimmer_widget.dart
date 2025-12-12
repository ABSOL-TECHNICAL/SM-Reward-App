import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerCard extends StatelessWidget {
  final double height;
  final BorderRadiusGeometry? borderRadius;

  const ShimmerCard({
    super.key,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // 🎨 Derive shimmer colors from theme instead of hard-coded greys
    final baseColor = isDarkMode
        ? Colors.white.withOpacity(0.12)
        : Colors.black.withOpacity(0.06);

    final highlightColor = isDarkMode
        ? Colors.white.withOpacity(0.24)
        : Colors.black.withOpacity(0.02);

    // Card & placeholder colors based on theme
    final cardColor = theme.cardColor; // can be customized in AppTheme if you want
    final placeholderColor = isDarkMode
        ? Colors.white.withOpacity(0.14)
        : Colors.black.withOpacity(0.04);

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: borderRadius ?? BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                // Avatar circle
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: placeholderColor,
                  ),
                ),
                const SizedBox(width: 16.0),

                // Text placeholders
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 20,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: placeholderColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Container(
                        height: 20,
                        width: 120,
                        decoration: BoxDecoration(
                          color: placeholderColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
