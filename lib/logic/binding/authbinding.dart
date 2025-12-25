import 'package:get/get.dart';
import 'package:medease/logic/controllers/authcontroller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController());
  }
}
