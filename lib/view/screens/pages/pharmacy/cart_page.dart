// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/location_controller.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/pharmacy/checkout_screen.dart';
import 'package:medease/view/widgets/auth/auth_button.dart';
import 'package:medease/view/widgets/home/cart_widget.dart';

class CartPage extends StatelessWidget {
  CartPage({Key? key});

  final controller = Get.put(PharmacyController());
  final locationcontroller = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title:  Text(
          "Cart".tr,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: Obx(
        () {
          if (controller.productMap.isEmpty) {
            return Center(
              child: Image.asset(
                "assets/img/cart.png",
                height: 350,
              ),
            );
          } else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 500,
                  child: ListView.separated(
                    itemBuilder: (context, i) {
                      final cartItem = controller.productMap.keys.toList()[i];
                      final quantity = controller.productMap.values.toList()[i];
                      return Slidable(
                        endActionPane: ActionPane(
                          motion: const BehindMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (context) {
                                controller.removeIteme(cartItem);
                              },
                              backgroundColor: Colors.red,
                              icon: Icons.delete,
                              label: "Delete",
                            )
                          ],
                        ),
                        child: CartWidget(
                          quantity: quantity,
                          i: i,
                          cartItem: cartItem,
                        ),
                      );
                    },
                    itemCount: controller.productMap.length,
                    separatorBuilder: (context, i) => const SizedBox(
                      height: 20,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.grey.withOpacity(.5),
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    child: ListView(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                             Text(
                              "Total".tr,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "EGP ${controller.total.toStringAsFixed(2)}",
                              style: const TextStyle(
                                color: mainColor,
                                fontSize: 18,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Obx(
                                () => locationcontroller.isLoading.value
                                    ? MaterialButton(
                                        color: Colors.white,
                                        padding: const EdgeInsets.only(
                                            top: 5, bottom: 5),
                                        shape: OutlineInputBorder(
                                          borderSide: const BorderSide(
                                              color: Colors.blueGrey),
                                          borderRadius:
                                              BorderRadius.circular(25),
                                        ),
                                        onPressed: () {},
                                        child: Lottie.asset(
                                            "assets/lottie/loadingLocation.json",
                                            height: 35))
                                    : AuthButton(
                                        onPressed: () async {
                                          locationcontroller.isLoading.value =
                                              true;
                                          // Check if location permission is already granted
                                          bool isLocationEnabled =
                                              await locationcontroller
                                                  .updatePosition();
                                          if (isLocationEnabled) {
                                            // Location permission is already granted, navigate to checkout screen
                                            Get.to(
                                              CheckOut(
                                                total:
                                                    "EGP ${controller.total}",
                                                totalwithtax:
                                                    "EGP ${(controller.total + 20.00).toStringAsFixed(2)}",
                                              ),
                                            );
                                          } else {
                                            // Location permission is not granted, show bottom sheet
                                            Get.bottomSheet(
                                              Container(
                                                padding:
                                                    const EdgeInsets.all(20),
                                                height: 472,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                    color: Colors.grey
                                                        .withOpacity(.5),
                                                  ),
                                                  borderRadius:
                                                      const BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(20),
                                                    topRight:
                                                        Radius.circular(20),
                                                  ),
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    Image.asset(
                                                      "assets/img/location.png",
                                                      height: 156,
                                                    ),
                                                    const Text(
                                                      "Whats Your Location?",
                                                      style: TextStyle(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 28,
                                                      ),
                                                    ),
                                                    const Text(
                                                      "We need to know your location in order to suggest nearby services.",
                                                      style: TextStyle(
                                                        color: grey,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: AuthButton(
                                                            onPressed:
                                                                () async {
                                                              // Request location permission
                                                              bool
                                                                  permissionGranted =
                                                                  await locationcontroller
                                                                      .updatePosition();
                                                              if (permissionGranted) {
                                                                // If permission is granted after requesting, navigate to checkout screen
                                                                Get.to(
                                                                  CheckOut(
                                                                    total:
                                                                        "EGP ${controller.total}",
                                                                    totalwithtax:
                                                                        "EGP ${(controller.total + 20.00).toStringAsFixed(2)}",
                                                                  ),
                                                                );
                                                              } else {
                                                                // Location permission denied
                                                                Get.defaultDialog(
                                                                  title:
                                                                      "Location Permission Required",
                                                                  middleText:
                                                                      "Please enable location permission to proceed.",
                                                                  textConfirm:
                                                                      "OK",
                                                                  confirmTextColor:
                                                                      Colors
                                                                          .white,
                                                                  onConfirm:
                                                                      () {
                                                                    Get.back();
                                                                  },
                                                                );
                                                              }
                                                            },
                                                            text:
                                                                "Allow Location Access",
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                        text: "Checkout".tr,
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
