import 'package:impal_connect/core/global_widgets/custom_textfield.dart';
import 'package:impal_connect/core/global_widgets/global_button.dart';
import 'package:impal_connect/config/textstyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';

class MobileLogin extends StatelessWidget {
  const MobileLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const _MobileTopLogo(),
                const SizedBox(height: 24),
                _MobileLoginSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MobileTopLogo extends StatelessWidget {
  const _MobileTopLogo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔹 App name
        Text(
          "IMPAL",
          style: AppTextStyles.titleLarge(context).copyWith(
            color: const Color(0xFF20304A),
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 16),

        // 🔹 Illustration / logo
        SizedBox(
          height: 180,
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
      ],
    );
  }
}

class _MobileLoginSection extends StatelessWidget {
  _MobileLoginSection();

  final LoginController controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return _MobileLoginCard(controller: controller);
  }
}

class _MobileLoginCard extends StatefulWidget {
  final LoginController controller;

  const _MobileLoginCard({
    required this.controller,
  });

  @override
  State<_MobileLoginCard> createState() => _MobileLoginCardState();
}

class _MobileLoginCardState extends State<_MobileLoginCard> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  bool _passwordVisible = false;

  Future<void> _handleLogin() async {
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
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 380),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.25),
            blurRadius: 30,
            spreadRadius: 4,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Text(
                'Login',
                style: AppTextStyles.titleMedium(context),
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Customer Code
            AppTextField(
              label: 'Customer Code',
              hintText: 'Customer Code',
              controller: widget.controller.username,
              textInputAction: TextInputAction.next,
              size: AppTextFieldSize.small,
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
              size: AppTextFieldSize.small,
              suffixIcon: IconButton(
                icon: Icon(
                  _passwordVisible ? Icons.visibility : Icons.visibility_off,
                  size: 20,
                  color: theme.iconTheme.color,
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

            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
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
            ),

            const SizedBox(height: 20),

            // 🔹 Global custom button
            Center(
              child: AppButton(
                label: 'Login',
                onPressed: _handleLogin,
                isLoading: _isLoading,
                size: AppButtonSize.medium,
                width: 160,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
