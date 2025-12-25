import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:medease/logic/controllers/main_controller.dart';
import 'package:medease/utilis/colors.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});
  final controller = Get.put(MainController());
  

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(
                activeIcon: Image.asset(
                  "assets/img/home.png",
                  height: 30,
                ),
                icon: Image.asset(
                  "assets/img/home1.png",
                  height: 30,
                ),
                label: "Home".tr,
              ),
              BottomNavigationBarItem(
                activeIcon: Image.asset(
                  "assets/img/book.png",
                  height: 30,
                ),
                icon: Image.asset(
                  "assets/img/book1.png",
                  height: 30,
                ),
                label: "Booking".tr,
              ),
              BottomNavigationBarItem(
                activeIcon: Image.asset(
                  "assets/img/pre1.png",
                  height: 30,
                ),
                icon: Image.asset(
                  "assets/img/pre.png",
                  height: 30,
                ),
                label: "Prescriptions".tr,
              ),
              BottomNavigationBarItem(
                activeIcon: Image.asset(
                  "assets/img/phar.png",
                  height: 30,
                ),
                icon: Image.asset(
                  "assets/img/pharmacy.png",
                  height: 30,
                  color: grey,
                ),
                label: "Pharmacy".tr,
              ),
              BottomNavigationBarItem(
                activeIcon: Image.asset(
                  "assets/img/set1.png",
                  height: 30,
                ),
                icon: Image.asset(
                  "assets/img/set.png",
                  height: 30,
                ),
                label: "Settings".tr,
              ),
            ],
            onTap: (value) {
              controller.currentIndex.value = value;
            },
            currentIndex: controller.currentIndex.value,
            selectedItemColor: mainColor,
            unselectedItemColor: grey,
            selectedIconTheme: const IconThemeData(color: mainColor),
            unselectedIconTheme: const IconThemeData(color: grey),
            type: BottomNavigationBarType.fixed,
          ),
          body: IndexedStack(
            index: controller.currentIndex.value,
            children: controller.itemsList,
          ),
        ));
  }
}
