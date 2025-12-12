import 'package:flutter/material.dart';
import 'package:impal_connect/config/textstyle.dart'; // your global text styles

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  static final List<Map<String, String>> _faqs = [
    {
      'q': 'How do I register for the IMPAL Business portal?',
      'a':
          'You can sign up using your business email and company details. Once verified, you’ll receive login credentials.'
    },
    {
      'q': 'I forgot my password. How can I reset it?',
      'a':
          'Use the “Forgot Password” link on the login page. A reset link will be sent to your registered email.'
    },
    {
      'q': 'Can multiple users from my company access the portal?',
      'a':
          'Yes, administrators can create sub-accounts for team members with role-based permissions.'
    },
    {
      'q': 'How do I update my company profile or contact details?',
      'a': 'Navigate to My Account > Company Profile to edit and save changes.'
    },
    {
      'q': 'Is my data secure in the portal?',
      'a':
          'IMPAL Business uses encrypted connections and complies with industry-standard security protocols.'
    },
    {
      'q': 'How do I place a new order?',
      'a': 'Browse the catalog, add items to your cart, and proceed to checkout.'
    },
    {
      'q': 'Can I track my order status?',
      'a': 'Yes — under Orders > Track Order, you’ll see real-time updates.'
    },
    {
      'q': 'Is there a way to reorder frequently purchased items?',
      'a': 'Use the Order History section to quickly reorder past purchases.'
    },
    {
      'q': 'Is there a way to cancel my order?',
      'a': 'No — please contact your branch through Contact Us.'
    },
    {
      'q': 'What payment methods are accepted?',
      'a': 'Credit/debit cards, net banking, and UPI are accepted.'
    },
    {
      'q': 'Can I download invoices?',
      'a': 'Yes — invoices are available in the Billing / Invoice section.'
    },
    {
      'q': 'Can I download my account statement?',
      'a': 'Yes — Statement of Account can be downloaded from Billing > Statement.'
    },
    {
      'q': 'Who do I contact for technical issues?',
      'a': 'Use Help & Support to raise a ticket or start a chat.'
    },
    {
      'q': 'What browsers are supported?',
      'a': 'Chrome, Edge, and Safari (latest versions).'
    },
    {
      'q': 'Is there a mobile app?',
      'a': 'Yes — IMPAL Business app is available for iOS and Android.'
    },
    {
      'q': 'How do I contact customer service?',
      'a': 'Via Contact Us page, support email, or hotline.'
    },
    {
      'q': 'Where can I find product manuals?',
      'a': 'Under Resources > Downloads.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final scaffoldBg = theme.scaffoldBackgroundColor;
    final cardBg = isDark ? Colors.grey.shade900 : Colors.white; // 🔁 light = white, dark = theme card
    final shadowColor =
        isDark ? Colors.black.withOpacity(0.6) : Colors.black.withOpacity(0.03);

    return Theme(
      data: theme.copyWith(
        dividerColor: isDark ? Colors.white10 : Colors.grey.shade200,
      ),
      child: Scaffold(
        backgroundColor: scaffoldBg,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 800;

              // Split list into two for 2-column layout (for wide screens)
              final mid = (_faqs.length / 2).ceil();
              final leftFaqs = _faqs.sublist(0, mid);
              final rightFaqs = _faqs.sublist(mid);

              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
                child: Container(
                  // sticky card: full height of content area
                  height: constraints.maxHeight - 36, // 18 + 18 padding
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: shadowColor,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: Column(
                                  children: List.generate(
                                    leftFaqs.length,
                                    (index) {
                                      final q = leftFaqs[index]['q'] ?? '';
                                      final a = leftFaqs[index]['a'] ?? '';
                                      return _buildFaqItem(
                                          context, q, a, index);
                                    },
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: SingleChildScrollView(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: Column(
                                  children: List.generate(
                                    rightFaqs.length,
                                    (index) {
                                      final q = rightFaqs[index]['q'] ?? '';
                                      final a = rightFaqs[index]['a'] ?? '';
                                      return _buildFaqItem(
                                        context,
                                        q,
                                        a,
                                        index + mid,
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : SingleChildScrollView(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            children: List.generate(
                              _faqs.length,
                              (index) {
                                final q = _faqs[index]['q'] ?? '';
                                final a = _faqs[index]['a'] ?? '';
                                return _buildFaqItem(context, q, a, index);
                              },
                            ),
                          ),
                        ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFaqItem(BuildContext context,
  String q,
  String a,
  int index,
) {
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;

  final innerBg = isDark ? const Color(0xFF2A2A2E) : Colors.grey.shade50;
  final borderColor = isDark ? Colors.white24 : Colors.grey.shade200;
  final radius = BorderRadius.circular(12);

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: ClipRRect(
          borderRadius: radius,                // 👈 hard clip for corners
          child: Container(
            decoration: BoxDecoration(
              color: innerBg,
              borderRadius: radius,
              border: Border.all(
                color: borderColor,
                width: 0.6,
              ),
            ),
            child: Theme(
              data: theme.copyWith(
                dividerColor: Colors.transparent,
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
              child: ExpansionTile(
                key: ValueKey('faq_tile_$index'),
                maintainState: true,
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                childrenPadding:
                    const EdgeInsets.fromLTRB(16, 0, 16, 16),

                // ✅ make ExpansionTile follow the same rounded shape
                shape: RoundedRectangleBorder(borderRadius: radius),
                collapsedShape:
                    RoundedRectangleBorder(borderRadius: radius),

                collapsedBackgroundColor: innerBg,
                backgroundColor: innerBg,
                collapsedIconColor:
                    isDark ? Colors.white70 : Colors.black54,
                iconColor:
                    isDark ? Colors.orangeAccent : Colors.deepPurple,
                title: Text(
                  q,
                  style: AppTextStyles.bodyMedium(
                    context,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 12, left: 4),
                    child: Text(
                      a,
                      style: AppTextStyles.bodyMedium(
                        context,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
}