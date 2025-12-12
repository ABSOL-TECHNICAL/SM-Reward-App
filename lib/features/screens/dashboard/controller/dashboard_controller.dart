import 'package:get/get.dart';
import 'package:impal_connect/core/global_widgets/snack_bar.dart';
import 'package:impal_connect/core/services/credentials/customer_environment_controller.dart';
import 'package:impal_connect/core/services/url/customer_portal_restlet_api.dart';
import 'package:impal_connect/features/screens/auth_login/model/login_model.dart';
import 'package:impal_connect/features/screens/dashboard/model/dashboard_model.dart';


class DashboardController extends GetxController {
  late final CustomerPortalRestletApi _restletService;
  late final CustomerEnvironmentServiceController envService;

  /// Login details (passed from LoginController)
  LoginModel? loginModel;

  /// Outstanding API data
  OutstandingCustomerModel? outstandingModel;

  /// Loading flag for outstanding card
  final RxBool isOutstandingLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    envService = Get.find<CustomerEnvironmentServiceController>();
    _restletService = Get.find<CustomerPortalRestletApi>();
  }

  /// Called from outside (Dashboard / after login)
  void setLoginModel(LoginModel model) {
    loginModel = model;
    fetchOutstanding();
  }

  Future<void> fetchOutstanding() async {
    try {
      final String? customerId = loginModel?.customer_id;

      if (customerId == null || customerId.isEmpty) {
        AppSnackBar.alert(message: 'Customer information not available');
        return;
      }

      isOutstandingLoading.value = true;

      final requestBody = {
        "customer_id": customerId,
      };

     
      final scriptId = envService.outstandingDetailsScriptId;

      final result = await _restletService.fetchReportData(
        scriptId,
        requestBody,
      );



      if (result is List && result.isNotEmpty) {
        outstandingModel = OutstandingCustomerModel.fromJson(
          result.first as Map<String, dynamic>,
        );
      } else if (result is Map<String, dynamic>) {
        outstandingModel = OutstandingCustomerModel.fromJson(result);
      } else {
        AppSnackBar.alert(message: 'No outstanding data found');
        return;
      }

      update(); // refresh GetBuilder<DashboardController>

    } catch (e) {
      AppSnackBar.alert(message: 'Failed to fetch outstanding details');
    } finally {
      isOutstandingLoading.value = false;
    }
  }

  /// Helper getters for UI (safe defaults)
  String get overdueAmount => outstandingModel?.above60Days ?? '0.00';
  String get currentDues => outstandingModel?.days0to60 ?? '0.00';

  @override
  void onClose() {
    // dispose resources if needed later
    // debugPrint("DashboardController disposed");
    super.onClose();
  }
}


































