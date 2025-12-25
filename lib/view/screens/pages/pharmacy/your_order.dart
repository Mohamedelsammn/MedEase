import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/tab_controller.dart';
import 'package:medease/utilis/colors.dart';

class YourOrders extends StatelessWidget {
  YourOrders({super.key});

  final controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TabBarController>(
        init: TabBarController(),
        builder: (_) {
          return DefaultTabController(
            length: controller.orderList.length,
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                elevation: 3,
                centerTitle: true,
                title: Text(
                  "My Orders".tr,
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 21,
                      fontWeight: FontWeight.w500),
                ),
                backgroundColor: white,
                bottom: TabBar(
                  indicatorPadding: const EdgeInsets.only(left: 5, right: 5),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: mainColor.withOpacity(.7),
                  indicatorColor: mainColor.withOpacity(.7),
                  indicatorWeight: 5,
                  labelPadding: const EdgeInsets.only(bottom: 7, left: 20),
                  labelStyle: const TextStyle(),
                  tabs: [
                    Text(
                      "Ongoing".tr,
                    ),
                    Text("History".tr),
                  ],
                ),
              ),
              body: TabBarView(children: controller.orderList),
            ),
          );
        });
  }
}
