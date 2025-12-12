import 'package:impal_connect/core/global_widgets/custom_textfield.dart';
import 'package:impal_connect/core/global_widgets/global_button.dart';
import 'package:impal_connect/config/textstyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';

class DesktopLogin extends StatelessWidget {
  const DesktopLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isNarrow = width < 900;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: isNarrow
                  ? Column(
                      children: [
                        const SizedBox(height: 20),
                        const LeftImagePlaceholder(),
                        const SizedBox(height: 32),
                        LoginSection(),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Expanded(flex: 5, child: LeftImagePlaceholder()),
                        const SizedBox(width: 40),
                        Expanded(flex: 3, child: LoginSection()),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class LoginSection extends StatelessWidget {
  LoginSection({super.key});

  final LoginController controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "IMPAL",
          style: AppTextStyles.titleLarge(context).copyWith(
            color: const Color(0xFF20304A),
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 18),
        LoginCard(controller: controller),
      ],
    );
  }
}

class LeftImagePlaceholder extends StatelessWidget {
  const LeftImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 320,
        child: AspectRatio(
          aspectRatio: 16 / 10,
          child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/logo/login_image.png'),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LoginCard extends StatefulWidget {
  final bool updateRequired;
  final LoginController controller;

  const LoginCard({
    super.key,
    this.updateRequired = false,
    required this.controller,
  });

  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {
  // ✅ Local key – unique per LoginCard instance
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  bool _passwordVisible = false;

  Future<void> _handleLogin() async {
    // Validate this form instance
    if (!(_formKey.currentState?.validate() ?? true)) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await widget.controller.login();

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 380),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.60),
            blurRadius: 50,
            spreadRadius: 10,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Login',
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 22),

            // 🔹 Customer Code
            AppTextField(
              label: 'Customer Code',
              hintText: 'Customer Code',
              controller: widget.controller.username,
              textInputAction: TextInputAction.next,
              size: AppTextFieldSize.medium,
              // validator: (v) => (v == null || v.isEmpty) ? 'Enter customer code' : null,
            ),
            const SizedBox(height: 12),

            // 🔹 Password
            AppTextField(
              label: 'Password',
              hintText: 'Password',
              controller: widget.controller.password,
              obscureText: !_passwordVisible,
              textInputAction: TextInputAction.done,
              size: AppTextFieldSize.medium,
              suffixIcon: IconButton(
                icon: Icon(
                  _passwordVisible ? Icons.visibility : Icons.visibility_off,
                  size: 20,
                ),
                onPressed: () {
                  setState(() {
                    _passwordVisible = !_passwordVisible;
                  });
                },
              ),
              // validator: (v) => (v == null || v.isEmpty) ? 'Enter password' : null,
            ),
            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    // TODO: Forgot password navigation
                  },
                  child: Text(
                    "Forgot Password?",
                    style: AppTextStyles.bodySmall(context).copyWith(
                      color: Colors.redAccent,
                      fontSize: 13 * AppTypography.fontScale,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // 🔹 Global custom button
            AppButton(
              label: 'Login',
              onPressed: _handleLogin,
              isLoading: _isLoading,
              size: AppButtonSize.medium,
              width: 140,
            ),
          ],
        ),
      ),
    );
  }
}
