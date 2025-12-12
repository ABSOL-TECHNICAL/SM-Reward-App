import 'dart:async';
import 'dart:io';

import 'package:impal_connect/core/global_widgets/custom_alertbox.dart';
import 'package:impal_connect/core/global_widgets/snack_bar.dart';
import 'package:impal_connect/core/navigations/desktop_navigation.dart';
import 'package:impal_connect/core/navigations/mobile_navigation.dart';
import 'package:impal_connect/core/routes/app_routes.dart';
import 'package:impal_connect/features/screens/auth_login/model/login_model.dart';
import 'package:impal_connect/core/services/credentials/customer_environment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impal_connect/core/services/url/customer_portal_restlet_api.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  late final CustomerPortalRestletApi _restletService;
  late final CustomerEnvironmentServiceController envService;

  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();
  final RxBool showPassword = false.obs;
  final RxBool isLoading = false.obs;

  late LoginModel employeeModel;
  String? lastLogin;

  @override
  void onInit() {
    super.onInit();

    envService = Get.put<CustomerEnvironmentServiceController>(
      CustomerEnvironmentServiceController(),
      permanent: true,
    );

    _restletService = CustomerPortalRestletApi(
      envService: envService,
    );

    Get.put(_restletService);
    _initializeSessionManagement();
  }

  Future<void> _initializeSessionManagement() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString('userName') != null) {
      debugPrint('Found existing session, verifying...');
      await _verifySessionValidity();
    }
  }

  Future<void> _verifySessionValidity() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userName = prefs.getString('userName');
      if (userName == null || userName.isEmpty) {
        await _clearSession();
        return;
      }

      final response = await _restletService.fetchReportData(
        envService.getScriptId('sessionCheck'),
        {"userName": userName},
      );

      if (response == null || response['valid'] != true) {
        await _clearSession();
      }
    } catch (e) {
      debugPrint('Session verification error: $e');
      await _clearSession();
    }
  }

  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed(AppRoutes.login.toName);
  }

  @override
  void onReady() {
    super.onReady();
    _checkLoginStatus();
  }

  String get formattedLastLogin {
    if (lastLogin == null || lastLogin!.isEmpty) return 'N/A';
    try {
      final parsedDate = DateTime.parse(lastLogin!).toLocal();
      return DateFormat('dd-MM-yyyy / hh:mm a').format(parsedDate);
    } catch (e) {
      debugPrint('Error parsing last login: $e');
      return 'N/A';
    }
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('customer_id')) {
      await _loadCachedUserDetails();
    } else {
      Future.delayed(const Duration(milliseconds: 100), () {
        Get.offNamed(AppRoutes.login.toName);
      });
    }
  }

  void resetFields() {
    username.clear();
    password.clear();
    showPassword.value = false;
  }

  Future<bool> logout({bool isAppExit = false}) async {
    final prefs = await SharedPreferences.getInstance();
    final userName = prefs.getString('userName') ?? '';

    if (userName.isEmpty) {
      if (!isAppExit) {
        AppSnackBar.failed(
          title: 'Logout Failed',
          message: 'User info not found. Please try again.',
        );
      }
      return false;
    }

    try {
      final response = await _restletService.fetchReportData(
        envService.getScriptId('logout'),
        {
          "userName": userName,
          "login": false,
        },
      );

      if (response != null && response['success'] == true) {
        await prefs.clear();
        if (!isAppExit) {
          Get.offAllNamed(AppRoutes.login.toName);
        }
        return true;
      } else {
        if (!isAppExit) {
          final message =
              response?['message'] ?? 'Logout failed due to server error.';
          AppSnackBar.failed(
            title: 'Logout Failed',
            message: message,
          );
        }
        return false;
      }
    } catch (e) {
      if (!isAppExit) {
        AppSnackBar.failed(
          title: 'Logout Error',
          message: 'Request failed. Please try again later.',
        );
      }
      return false;
    }
  }

  Future<void> login() async {
    // Validate first
    if (username.text.trim().isEmpty && password.text.trim().isEmpty) {
      AppSnackBar.alert(message: 'Please enter customer code and password');
      return;
    }

    if (username.text.trim().isEmpty) {
      AppSnackBar.alert(message: 'Please enter customer code');
      return;
    }

    if (password.text.trim().isEmpty) {
      AppSnackBar.alert(message: 'Please enter password');
      return;
    }

    isLoading.value = true;

    // Internet check
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isEmpty || result[0].rawAddress.isEmpty) {
        AppSnackBar.alert(message: 'Please check your internet connection');
        isLoading.value = false;
        return;
      }
    } on SocketException catch (_) {
      AppSnackBar.alert(message: 'Please check your internet connection');
      isLoading.value = false;
      return;
    }

    final requestBody = {
      "customercode": username.text,
      "password": password.text,
      "islogin": true,
    };

    try {
      final scriptId = envService.loginScriptId;
      debugPrint('Current Environment: ${envService.currentEnvironment}');
      debugPrint('Logging into ${envService.currentEnvironment} environment');
      debugPrint('Using API URL: ${envService.apiUrl}');

      final result =
          await _restletService.fetchReportData(scriptId, requestBody);

      debugPrint('Login response: $result');

      if (result != null) {
        if (result.containsKey('error')) {
          _handleLoginFailure(result);
          return;
        }

        // Success condition: response contains customer_id
        if (result.containsKey('customer_id')) {
          employeeModel = LoginModel.fromJson(result);
          await _cacheUserDetails(
            employeeModel,
            envService.currentEnvironment,
          );
          _onLoginSuccess();
          return;
        }
      }

      _showErrorSnackBar('Unexpected response format');
    } catch (error) {
      debugPrint('Login error: $error');
      _showErrorSnackBar('Login failed: ${error.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  void _onLoginSuccess() {
    if (Platform.isAndroid || Platform.isIOS) {
      Get.off(() => const MobileNavigation());
    } else {
      Get.off(() => const DesktopNavigation());
    }
    resetFields();
  }

  Future<void> _cacheUserDetails(
    LoginModel employee,
    String environment,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('customer_id', employee.customer_id ?? '');
    await prefs.setString('customerName', employee.customerName ?? '');
    await prefs.setString('emailId', employee.emailId ?? '');
    await prefs.setString('phone', employee.phone ?? '');
    await prefs.setString('pan', employee.pan ?? '');
    await prefs.setString('registrationtype', employee.registrationtype ?? '');
    await prefs.setString('gst', employee.gst ?? '');
    await prefs.setString('terms', employee.terms ?? '');
    await prefs.setString('townName', employee.townName ?? '');
    await prefs.setString('statename', employee.statename ?? '');
    await prefs.setString('districtname', employee.districtname ?? '');
    await prefs.setString('city', employee.city ?? '');
    await prefs.setString('address', employee.address ?? '');
    await prefs.setString('zipcode', employee.zipcode ?? '');
    await prefs.setString('branch', employee.branch ?? '');
    await prefs.setString('salemannumber', employee.salemannumber ?? '');
    await prefs.setString('branchlandline', employee.branchlandline ?? '');
    await prefs.setString('edpnumber', employee.edpnumber ?? '');

    // keep environment + userName (customer code) for session control
    await prefs.setString('loginEnvironment', environment);
    await prefs.setString('userName', username.text.trim());

    final now = DateTime.now().toIso8601String();
    await prefs.setString('lastLogin', now);
    lastLogin = now;
    debugPrint('Saved last login: $now');
  }

  Future<void> _loadCachedUserDetails() async {
    final prefs = await SharedPreferences.getInstance();
    employeeModel = LoginModel(
      customer_id: prefs.getString('customer_id'),
      customerName: prefs.getString('customerName'),
      emailId: prefs.getString('emailId'),
      phone: prefs.getString('phone'),
      pan: prefs.getString('pan'),
      registrationtype: prefs.getString('registrationtype'),
      gst: prefs.getString('gst'),
      terms: prefs.getString('terms'),
      townName: prefs.getString('townName'),
      statename: prefs.getString('statename'),
      districtname: prefs.getString('districtname'),
      city: prefs.getString('city'),
      address: prefs.getString('address'),
      zipcode: prefs.getString('zipcode'),
      branch: prefs.getString('branch'),
      salemannumber: prefs.getString('salemannumber'),
      branchlandline: prefs.getString('branchlandline'),
      edpnumber: prefs.getString('edpnumber'),
    );

    lastLogin = prefs.getString('lastLogin');
    debugPrint('Loaded last login from storage: $lastLogin');
    debugPrint('Formatted display: $formattedLastLogin');

    final env = prefs.getString('loginEnvironment');
    if (env != null) {
      envService.setEnvironment(env);
    }
    _onLoginSuccess();
  }

  void _handleLoginFailure(Map<String, dynamic> result) {
    if (result.containsKey('error')) {
      final errorData = result['error'];

      String errorMessage = "Login failed. Please try again.";

      if (errorData is Map<String, dynamic> &&
          errorData.containsKey('message')) {
        errorMessage = errorData['message']?.toString() ?? errorMessage;
      } else if (errorData is String) {
        errorMessage = errorData;
      } else {
        errorMessage = errorData.toString();
      }

      if (errorMessage.toLowerCase().contains('already logged in')) {
        final ctx = Get.context;
        if (ctx != null) {
          _showConfirmationDialog(ctx, errorMessage);
        } else {
          _showErrorSnackBar(errorMessage);
        }
      } else {
        _showErrorSnackBar(errorMessage);
      }
    } else {
      _showErrorSnackBar("Login failed. Please try again.");
    }
  }

  void _showConfirmationDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return CustomAlertDialog(
          title: 'Access Denied',
          message: message.isEmpty ? 'User is already logged in.' : message,
          showOkButton: true,
          onOk: () => Get.back(),
        );
      },
    );
  }

  void _showErrorSnackBar(String message) {
    AppSnackBar.alert(message: message);
  }

  // Getters for the LoginModel fields
  String? get customer_id => employeeModel.customer_id;
  String? get customerName => employeeModel.customerName;
  String? get emailId => employeeModel.emailId;
  String? get phone => employeeModel.phone;
  String? get pan => employeeModel.pan;
  String? get registrationtype => employeeModel.registrationtype;
  String? get gst => employeeModel.gst;
  String? get terms => employeeModel.terms;
  String? get townName => employeeModel.townName;
  String? get statename => employeeModel.statename;
  String? get districtname => employeeModel.districtname;
  String? get city => employeeModel.city;
  String? get address => employeeModel.address;
  String? get zipcode => employeeModel.zipcode;
  String? get branch => employeeModel.branch;
  String? get salemannumber => employeeModel.salemannumber;
  String? get branchlandline => employeeModel.branchlandline;
  String? get edpnumber => employeeModel.edpnumber;
}
