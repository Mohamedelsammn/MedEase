import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/splash_controller.dart';
import 'package:typethis/typethis.dart';

// ignore: camel_case_types
class Splash_Screen extends StatelessWidget {
  Splash_Screen({super.key});
  final controller = Get.find<SplashController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      builder: (_) {
        return Scaffold(
            backgroundColor: Colors.white,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset("assets/lottie/splash.json"),
                const SizedBox(
                  height: 30,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TypeThis(
                      string: "MED",
                      showBlinkingCursor: false,
                      speed: 0,
                      style: const TextStyle(
                          color: Color(0xff1C9BE5),
                          fontSize: 40,
                          fontWeight: FontWeight.w900),
                    ),
                    TypeThis(
                      string: "EASE",
                      showBlinkingCursor: false,
                      speed: 700,
                      style: const TextStyle(
                          color: Color(0xff173E9F),
                          fontSize: 40,
                          fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
              ],
            ));
      },
    );
  }
}
