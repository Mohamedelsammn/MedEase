// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/location_controller.dart';
import 'package:medease/routes/rouets.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/main_screen.dart';
import 'package:medease/view/screens/pages/try.dart';
import 'package:medease/view/widgets/auth/auth_button.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

class Location_Screen extends StatelessWidget {
  Location_Screen({super.key});

  final controller = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: [
        TextButton(
          onPressed: () {
            Get.offAllNamed(Routes.MainScreen);
          },
          child: Text_utelites(
            text: "Skip".tr,
            color: mainColor,
            weight: FontWeight.normal,
            textDecoration: TextDecoration.none,
            size: 18,
          ),
        ),
      ]),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            const SizedBox(
              height: 70,
            ),
            Lottie.asset("assets/lottie/lod4.json", height: 200),
            const SizedBox(
              height: 20,
            ),
            Center(
              child: Text(
                "Whats Your Location?".tr,
                style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 28),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Text_utelites(
              text:
                  "We Need To Know Your Location In Order To \nSuggest Nearby Hospital."
                      .tr,
              color: grey,
              weight: FontWeight.normal,
              textDecoration: TextDecoration.none,
              size: 14,
            ),
            const SizedBox(
              height: 30,
            ),
            Obx(() => controller.isLoading.value
              ?  MaterialButton(
                                        color: Colors.white,
                                        padding: const EdgeInsets.only(top: 5,bottom: 5),
                                        shape: OutlineInputBorder(
                                          borderSide: const BorderSide(color: Colors.blueGrey),
                                          borderRadius:
                                              BorderRadius.circular(25),
                                        ),
                                        onPressed: () {},
                                        child: Lottie.asset("assets/lottie/loadingLocation.json",height: 35))
                                    
                : AuthButton(
                    onPressed: () async {
                      // Update isLoading to true before starting the location update
                      controller.isLoading.value = true;
                      // Check if location permission is granted
                      if (await controller.updatePosition()) {
                        // Navigate to main screen if permission is granted
                        Get.offAll(MainScreen());
                      } else {
                        // Show default dialog if permission is denied
                        Get.defaultDialog(
                          title: "Location Permission Required",
                          middleText:
                              "Please enable location permission to proceed.",
                          textConfirm: "OK",
                          confirmTextColor: Colors.white,
                          onConfirm: () async {
                            // Request location permission again
                            bool permissionGranted =
                                await controller.updatePosition();
                            if (permissionGranted) {
                              // If permission granted after pressing "OK", navigate to main screen
                              Get.offAll(MainScreen());
                            }
                            // Reset isLoading when dialog is closed
                            controller.isLoading.value = false;
                            Get.back();
                          },
                        );
                      }
                    },
                    text: "Allow Location Access".tr,
                  )),
            const SizedBox(
              height: 20,
            ),
            TextButton(
              onPressed: () async{
                LatLng? selectedLocation = await Get.to(Try(
                                  initialLocation: LatLng(
                                      controller.latitude.value, controller.longitude.value),
                                ));
                                if (selectedLocation != null) {
                                  controller
                                      .latitude(selectedLocation.latitude);
                                  controller
                                      .longitude(selectedLocation.longitude);
                                }
              },
              child: Text_utelites(
                text: "Enter Location Manually".tr,
                color: mainColor,
                weight: FontWeight.w500,
                textDecoration: TextDecoration.none,
                size: 16,
              ),
            )
          ],
        ),
      ),
    );
  }
}
