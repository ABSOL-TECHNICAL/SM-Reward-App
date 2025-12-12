import 'dart:io';
import 'dart:ui';

import 'package:fl_downloader/fl_downloader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:impal_connect/config/apptheme.dart';
import 'package:impal_connect/core/routes/app_pages.dart';
import 'package:impal_connect/features/screens/auth_login/bindings/login_bindings.dart';
import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';
import 'package:impal_connect/features/screens/auth_login/view/desktop_login.dart';
import 'package:impal_connect/features/screens/auth_login/view/mobile_login.dart';
import 'package:impal_connect/core/services/inactivity/inactivityservice.dart';
import 'package:shared_preferences/shared_preferences.dart';

File? _lockFile;
RandomAccessFile? _lockHandle;
final LoginController loginController = Get.put(LoginController());

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    debugPrint('Flutter Error: ${details.exception}');
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('Platform Error: $error');
    return true;
  };

  // Services
  Get.put(InactivityService());
  Get.put(LoginController());

  // Downloader
  await FlDownloader.initialize();

  // Acquire lock only on Windows
  if (Platform.isWindows) {
    final locked = await _acquireAppLock();
    if (!locked) exit(0);
  }

  // Exit handler only for Linux/Mac
  if (Platform.isLinux || Platform.isMacOS) {
    _setupExitHandler();
  }

  // Auto-logout if userName exists
  final prefs = await SharedPreferences.getInstance();
  if (prefs.getString('userName') != null) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loginController.logout();
    });
  }

  // 🔥 ALWAYS run MyApp with platform flag
  final isMobile = Platform.isAndroid || Platform.isIOS;
  runApp(MyApp(isMobile: isMobile));
}

void _setupExitHandler() {
  ProcessSignal.sigint.watch().listen((_) => _onExit());
  ProcessSignal.sigterm.watch().listen((_) => _onExit());
}

Future<void> _onExit() async {
  debugPrint('App is exiting, attempting logout...');
  try {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString('userName') != null) {
      await loginController.logout();
    }
  } catch (e) {
    debugPrint('Error during exit logout: $e');
  } finally {
    await _releaseAppLock();
    exit(0);
  }
}

/// Prevent multiple instances using file lock
Future<bool> _acquireAppLock() async {
  final lockFilePath = '${Directory.systemTemp.path}/impal_instance.lock';
  _lockFile = File(lockFilePath);
  try {
    _lockHandle = await _lockFile!.open(mode: FileMode.write);
    await _lockHandle!.lock(FileLock.exclusive);
    return true;
  } catch (e) {
    return false; // Lock failed — another instance running
  }
}

Future<void> _releaseAppLock() async {
  try {
    await _lockHandle?.unlock();
    await _lockHandle?.close();
    await _lockFile?.delete();
  } catch (e) {
    debugPrint('Error releasing app lock: $e');
  }
}

class MyApp extends StatefulWidget {
  final bool isMobile; // 👈 platform flag

  const MyApp({super.key, required this.isMobile});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final inactivityService = Get.find<InactivityService>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    inactivityService.initialize();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.detached) {
      // App is being terminated
      await _onExit();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Re-initialize on every build in case of user interaction changes
    inactivityService.initialize();

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(1.0)),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: inactivityService.userActivityDetected,
            onPanDown: (_) => inactivityService.userActivityDetected(),
            child: GetMaterialApp(
              title: 'Impal',
              navigatorKey: Get.key,
              debugShowCheckedModeBanner: false,
              initialBinding: LoginBinding(),
              getPages: AppPages.list,
              theme: AppTheme.lightTheme(context),
              themeMode: ThemeMode.light,
              locale: Get.deviceLocale,
              fallbackLocale: const Locale('en', 'US'),
              // 🔥 Dynamic home based on platform
              home: widget.isMobile
                  ? const MobileLogin()
                  : const DesktopLogin(),
            ),
          ),
        );
      },
    );
  }
}
