import 'dart:io';

import 'package:get/get.dart';
import 'package:impal_connect/core/routes/app_routes.dart';
import 'package:impal_connect/features/screens/auth_login/view/desktop_login.dart';
import 'package:impal_connect/features/screens/auth_login/view/mobile_login.dart';

class AppPages {
  static final List<GetPage> list = [
    GetPage(
      name: AppRoutes.login.toName,
      page: () => _isMobile ? const MobileLogin() : const DesktopLogin(),
    ),
  ];
}

// Platform helper
bool get _isMobile => Platform.isAndroid || Platform.isIOS;
