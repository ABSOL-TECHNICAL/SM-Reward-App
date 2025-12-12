import 'dart:async';
import 'dart:ui';
import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';
import 'package:get/get.dart';


class InactivityService extends GetxService {
  Timer? _inactivityTimer;
  final Duration timeoutDuration = const Duration(minutes: 10);

  void initialize() {
    _resetTimer();
  }

  void _resetTimer() {
    _inactivityTimer?.cancel();
    _inactivityTimer = Timer(timeoutDuration, _handleInactivity);
  }

  Future<void> _handleInactivity() async {
    if (Get.currentRoute == '/login') return;

    try {
      final loginController = Get.find<LoginController>();
      final success = await loginController.logout();

      if (success != true) {
        _retryLater();
      }
    } catch (e) {
      _retryLater();
    }
  }

  void _retryLater() {
    Get.snackbar(
      'Auto Logout Failed',
      'Will retry logout after 10 minutes.',
      backgroundColor: const Color(0xFFD32F2F),
      colorText: const Color(0xFFFFFFFF),
      snackPosition: SnackPosition.TOP,
    );
    _resetTimer();
  }

  void userActivityDetected() {
    _resetTimer();
  }

  @override
  void onClose() {
    _inactivityTimer?.cancel();
    super.onClose();
  }
}
