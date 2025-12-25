// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/authcontroller.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/logic/controllers/tab_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/bottomNavigationBar/settings.dart';
import 'package:medease/view/screens/pages/pharmacy/cart_page.dart';
import 'package:badges/badges.dart' as badges;

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(TabBarController());
  final authcontroller = Get.put(AuthController());
  final pharmacyController = Get.put(PharmacyController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DefaultTabController(
        length: controller.hospitalTapList.length,
        child: Scaffold(
          backgroundColor: const Color.fromRGBO(255, 255, 255, 0.97),
          appBar: AppBar(
            leadingWidth: 170,
            elevation: 3,
            title: Row(
              children: [
                InkWell(
                  onTap: () {
                    Get.to(SettingScreen());
                  },
                  child: CircleAvatar(
                      radius: 25,
                      backgroundImage: authcontroller
                              .displayUserPhoto.value.isNotEmpty
                          ? NetworkImage(authcontroller.displayUserPhoto.value)
                          : const NetworkImage(
                              'https://firebasestorage.googleapis.com/v0/b/medeasefinal.appspot.com/o/profiletest.jpg?alt=media&token=105b3a2a-708d-49e4-a3fd-bfaa5d103a76')),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  " Hi,\n ${authcontroller.displayUsername} ".tr.capitalize!,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            actions: [
              pharmacyController.productMap.isEmpty
                  ?Container()
                  : Container(
                      height: 40,
                      margin:const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: Colors.grey.withOpacity(.5))),
                      child: badges.Badge(
                        onTap: () {},
                        position: badges.BadgePosition.topEnd(top: 0, end: 3),
                        badgeAnimation: const badges.BadgeAnimation.slide(
                          disappearanceFadeAnimationDuration:
                              Duration(milliseconds: 200),
                        ),
                        badgeStyle: const badges.BadgeStyle(
                          badgeColor: Colors.red,
                        ),
                        badgeContent: Text(
                          pharmacyController.quantity().toString(),
                          style: const TextStyle(
                              color: Colors.white, fontSize: 10),
                        ),
                        child: IconButton(
                          icon: Image.asset("assets/img/cart1.png"),
                          onPressed: () {
                            Get.to(CartPage());
                          },
                        ),
                      ),
                    ),
            ],
            backgroundColor: white,
            bottom: TabBar(
               indicatorSize: TabBarIndicatorSize.tab,
              labelColor: mainColor.withOpacity(.7),
              indicatorColor: mainColor.withOpacity(.7),
              indicatorWeight: 5,
              labelPadding: const EdgeInsets.only(bottom: 7),
              labelStyle: const TextStyle(),
              tabs: [
                Text("Available".tr),
                Text("Unavailable".tr),
              ],
            ),
          ),
          body: TabBarView(
            children: controller.hospitalTapList),
        ),
      ),
    );
  }
}
