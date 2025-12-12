import 'package:impal_connect/features/screens/auth_login/controller/login_controller.dart';
import 'package:get/get.dart';


class LoginBinding extends Bindings {
  @override
  void dependencies() async {
    Get.put<LoginController>(LoginController(), permanent: true);
  }
}
