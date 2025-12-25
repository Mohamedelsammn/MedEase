// ignore_for_file: camel_case_types, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/tab_controller.dart';
import 'package:medease/utilis/colors.dart';

class Booking_Page extends StatelessWidget {
  Booking_Page({super.key});
  final controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DefaultTabController(
        length: controller.tabs.length,
        child: Scaffold(
          backgroundColor: const Color.fromRGBO(255, 255, 255, 0.97),
          appBar: AppBar(
            elevation: 3,
            centerTitle: true,
            title:  Text(
              "My Bookings".tr,
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 21,
                  fontWeight: FontWeight.w500),
            ),
            backgroundColor: white,
            bottom: TabBar(
              labelColor: mainColor.withOpacity(.7),
              indicatorColor: mainColor.withOpacity(.7),
              indicatorWeight: 5,
              labelPadding: const EdgeInsets.only(bottom: 7),
              labelStyle: const TextStyle(),
              tabs: [
                 Text(
                  "Upcomming".tr,
                ),
                 Text("Completed".tr),
                 Text("Canceled".tr),
              ],
            ),
          ),
          body: TabBarView(children: controller.tabs),
        ),
      ),
    );
  }
}
