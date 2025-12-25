// ignore_for_file: must_be_immutable, non_constant_identifier_names, avoid_unnecessary_containers

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/location_controller.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/widgets/home/ongoing_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class Ongoing extends StatelessWidget {
  Ongoing({Key? key}) : super(key: key);

  final controller = Get.put(PharmacyController());
  final locationController = Get.put(LocationController());
  String PhoneNum = "01007037486";

  Future<void> _refresh() async {
    // Refresh logic here
    controller.getOngoing(); // For example, load ongoing orders again
  }

  @override
  Widget build(BuildContext context) {
    if (controller.ongoingList.isEmpty) {
      return Center(
        child: Image.asset(
          "assets/img/history.png",
          height: 270,
        ),
      );
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.startCancelTimer();
      });
      return Scaffold(
        body: RefreshIndicator(
          onRefresh: _refresh,
          child: Container(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                GetBuilder<LocationController>(
                  init: LocationController(),
                  builder: (_) {
                    return Container(
                      padding: const EdgeInsets.only(left: 10),
                      height: 38,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        border: Border.all(color: mainColor.withOpacity(.5)),
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/img/map.png",
                                  height: 25,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  "Delivers to".tr,
                                  style:const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  ),
                                ),
                                // Use Expanded for the address text

                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    child: Text(
                                      _.address.value,
                                      style: const TextStyle(
                                          color: grey, fontSize: 13),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      // textScaleFactor: 5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: Obx(
                    () {
                      return controller.ongoingList.isEmpty
                          ? Center(
                              child: Image.asset(
                              "assets/img/ongoing.png",
                            ))
                          : ListView.builder(
                              itemCount: controller.ongoingList.length,
                              itemBuilder: (context, i) {
                                List<dynamic> items =
                                    controller.ongoingList[i]["items"];
                                return Column(
                                  children: items.map((item) {
                                    String productCapacity = item["capacity"];
                                    String productName = item["name"];
                                    String productImg = item["img"];
                                    String productPrice =
                                        item["price"].toStringAsFixed(2);
                                    int productQuantity = item["quantity"];
                                    double productSubtotal =
                                        double.parse(productPrice) *
                                            productQuantity;
                                    return OngingWidget(
                                      name: productName.tr,
                                      img: productImg,
                                      price: productPrice,
                                      capacity: productCapacity.tr,
                                      quantity: productQuantity,
                                      subtotal: productSubtotal,
                                    );
                                  }).toList(),
                                );
                              },
                            );
                    },
                  ),
                ),
                Obx(() {
                  if (controller.ongoingList.isNotEmpty) {
                    double total = controller.ongoingList[0]['total'];
                    return Column(children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Subtotal".tr,
                            style:const TextStyle(color: Colors.black, fontSize: 16),
                          ),
                          Text(
                            "EGP ${total.toStringAsFixed(2)}",
                            style:
                                const TextStyle(color: mainColor, fontSize: 16),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Shipping Charges".tr,
                            style: const TextStyle(color: Colors.black, fontSize: 16),
                          ),
                         const Text(
                            "EGP 20",
                            style: TextStyle(color: mainColor, fontSize: 16),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Divider(
                        color: Colors.grey.withOpacity(.3),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total".tr,
                            style: const TextStyle(color: Colors.black, fontSize: 18),
                          ),
                          Text(
                            (total + 20).toStringAsFixed(2),
                            style:
                                const TextStyle(color: mainColor, fontSize: 18),
                          )
                        ],
                      ),
                      const Divider(
                        height: 30,
                      ),
                      Row(
                        children: [
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            "Delivery No.".tr,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          InkWell(
                            onTap: () async {
                              final Call = "tel: $PhoneNum";
                              // ignore: deprecated_member_use
                              if (await canLaunch(Call)) {
                                // ignore: deprecated_member_use
                                await launch(Call);
                              }
                            },
                            child: const Icon(
                              Icons.phone_in_talk_rounded,
                              color: mainColor,
                            ),
                          ),
                        ],
                      )
                    ]);
                  } else {
                    return Container();
                  }
                }),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Color(0xffE34949),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Obx(() {
                      return Text(
                        controller.canCancelOrder.isTrue
                            ? "Warning, you can only cancel the order within 3 min!"
                                .tr
                            : "Order cancellation time exceeded!".tr,
                        style: TextStyle(
                            color: controller.canCancelOrder.isTrue
                                ? grey
                                : Colors.red,
                            fontSize: 13),
                      );
                    }),
                  ],
                )
              ],
            ),
          ),
        ),
        bottomNavigationBar: Obx(() {
          if (controller.ongoingList.isNotEmpty) {
            return Container(
                height: 70,
                padding: const EdgeInsets.only(
                    left: 20, top: 15, right: 20, bottom: 10),
                decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(.1),
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40)),
                    border: Border.all(color: Colors.grey.withOpacity(.5))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: MaterialButton(
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: controller.canCancelOrder.isTrue
                                ? BorderSide.none
                                : BorderSide(
                                    color: Colors.grey.withOpacity(.8))),
                        padding: const EdgeInsets.only(top: 10, bottom: 10),
                        color: controller.canCancelOrder.isTrue
                            ? Colors.red
                            : Colors
                                .grey, // Change button color based on canCancelOrder value
                        onPressed: controller.canCancelOrder.isTrue
                            ? () {
                                DocumentSnapshot orderDoc =
                                    controller.ongoingList[0];
                                controller.markOrderAsCancel(orderDoc);
                              }
                            : null, // Disable button if canCancelOrder is false
                        child: Text(
                          "Cancel".tr,
                          style: TextStyle(
                              color: controller.canCancelOrder.isTrue
                                  ? Colors.white
                                  : Colors.grey,
                              fontSize: 18,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                  ],
                ));
          } else {
            return Center(
              child: Image.asset(
                "assets/img/history.png",
                height: 270,
              ),
            );
          }
        }),
      );
    }
  }
}
