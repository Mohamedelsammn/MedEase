import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:medease/routes/rouets.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    Future.delayed(const Duration(seconds: 5), () {
      Get.offAllNamed(AppRouets.onborder);
    });

    super.onInit();
  }

  @override
  void onClose() {
       SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
          overlays: SystemUiOverlay.values);
    super.onClose();
  }
}
