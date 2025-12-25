// Your Pharmacy_Page code here...
// ignore_for_file: use_key_in_widget_constructors, avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/location_controller.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/model/cart_model.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/pharmacy/cart_page.dart';
import 'package:medease/view/screens/pages/pharmacy/your_order.dart';
import 'package:medease/view/widgets/home/home_search.dart';
import 'package:badges/badges.dart' as badges;

class PharmacyPage extends StatelessWidget {
  PharmacyPage({Key? key});

  final cartcontroller = Get.put(PharmacyController());
  final locationController = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.withOpacity(.05),
      appBar: AppBar(
      scrolledUnderElevation: 0,

        elevation: 0,
        toolbarHeight: 70,
        backgroundColor: Colors.grey.withOpacity(.0),
        title: Text(
          "Pharmacy".tr,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        leading: Obx(() {
          final cartcontroller = Get.find<PharmacyController>();
          return Container(
            height: 30,
            alignment: Alignment.center,
            margin: const EdgeInsets.only(left: 10),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.withOpacity(.5))),
            child: badges.Badge(
                onTap: () {},
                position: badges.BadgePosition.topEnd(top: 0, end: 3),
                badgeAnimation: const badges.BadgeAnimation.slide(
                  disappearanceFadeAnimationDuration:
                      Duration(milliseconds: 200),
                ),
                badgeStyle: const badges.BadgeStyle(
                  // padding: EdgeInsets.all(5),
                  badgeColor: Colors.red,
                ),
                badgeContent: Text(
                  cartcontroller.ongoingList.length.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 8),
                ),
                child: IconButton(
                  onPressed: () {
                    Get.to(YourOrders());
                  },
                  icon: Image.asset(
                    "assets/img/orders.png",
                    height: 20,
                    // color: Colors.black,
                  ),
                )),
          );
        }),
        actions: [
          Obx(() {
            final cartcontroller = Get.find<PharmacyController>();
            return Container(
              height: 40,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.withOpacity(.5))),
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
                  cartcontroller.quantity().toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
                child: IconButton(
                  icon: Image.asset(
                    "assets/img/cart1.png",
                    height: 20,
                  ),
                  onPressed: () {
                    Get.to(CartPage());
                  },
                ),
              ),
            );
          })
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchHome(),
              const SizedBox(height: 20),
              // Display the address only if it's available
              Obx(() {
                if (locationController.address.value.isNotEmpty) {
                  return Text(
                    locationController.address.value,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                    maxLines: 1,
                  );
                } else {
                  return const SizedBox
                      .shrink(); // Return an empty SizedBox if address is not available
                }
              }),
              const SizedBox(height: 20),
              Obx(() {
                return cartcontroller.searchList.isEmpty &&
                        cartcontroller.searchcontroller.text.isNotEmpty
                    ? Center(child: Image.asset("assets/img/searchempty.png"))
                    : SizedBox(
                        height: 570,
                        child: GridView.builder(
                          scrollDirection: Axis.vertical,
                          itemCount: cartcontroller.searchList.isEmpty
                              ? cartcontroller.pharmacyList.length
                              : cartcontroller.searchList.length,
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 200,
                            mainAxisSpacing: 30.0,
                            crossAxisSpacing: 16.0,
                            childAspectRatio: .9,
                          ),
                          itemBuilder: (context, i) {
                            if (cartcontroller.searchList.isEmpty) {
                              final product = cartcontroller.pharmacyList[i];
                              final cartItem = CartItem(
                                quantity: product["quantity"],
                                id: product.id,
                                name: product["name"],
                                img: product["img"],
                                price: product["price"],
                                capacty: product["capacity"],
                              );
                              return cartiteme(
                                cartItem: cartItem,
                                name: cartItem.name,
                                img: cartItem.img,
                                price: cartItem.price,
                                capacty: cartItem.capacty,
                              );
                            } else {
                              final product = cartcontroller.searchList[i];
                              final cartItem = CartItem(
                                quantity: product["quantity"],
                                id: product.id,
                                name: product["name"],
                                img: product["img"],
                                price: product["price"],
                                capacty: product["capacity"],
                              );
                              return cartiteme(
                                cartItem: cartItem,
                                name: cartItem.name,
                                img: cartItem.img,
                                price: cartItem.price,
                                capacty: cartItem.capacty,
                              );
                            }
                          },
                        ),
                      );
              }),
              Obx(() {
                final cartcontroller = Get.find<PharmacyController>();
                if (cartcontroller.ongoingList.isNotEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Cannot add order while there are ongoing orders',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 13,
                      ),
                    ),
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      'You can add  order now'.tr,
                      style: TextStyle(
                        color: Colors.green[900],
                        fontSize: 15,
                      ),
                    ),
                  );
                }
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget cartiteme({
    required String name,
    required double price,
    required String img,
    required String capacty,
    required CartItem cartItem,
  }) {
    return Obx(() {
      final cartcontroller = Get.find<PharmacyController>();
      final hasOngoingOrders = cartcontroller.ongoingList.isNotEmpty;
      final quantity = cartItem.quantity;

      // Check if the quantity is 0
      final isOutOfStock = quantity == 0;

      return Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.withOpacity(.3)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.network(
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }
                  return Center(
                    child: CircularProgressIndicator(
                      color: mainColor,
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
                img,
                height: 60,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 15,right: 10),
              child: Text(
                name.tr.capitalize!,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,right: 10),
              child: Text(
                capacty.tr,
                style: const TextStyle(
                  color: grey,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "EGP ${price.toString()}",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                InkWell(
                  onTap: () {
                    if (!hasOngoingOrders) {
                      // Only allow adding to cart if there are no ongoing orders
                      if (!isOutOfStock) {
                        cartcontroller.addproducttoCart(cartItem);
                      } else {
                        print('Cannot add item to cart: Out of stock.');
                        Get.snackbar(
                          "Error",
                          "Cannot add item to cart: Out of stock.",
                        );
                      }
                    } else {
                      print('Cannot add item to cart: Ongoing orders exist.');
                      Get.snackbar(
                        "Error",
                        "Cannot add item to cart: Ongoing orders exist.",
                      );
                    }
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 30,
                    width: 80,
                    decoration: BoxDecoration(
                        color: hasOngoingOrders || isOutOfStock
                            ? Colors.grey.withOpacity(.3)
                            : const Color.fromRGBO(1, 101, 252, 0.21),
                        borderRadius: BorderRadius.circular(5)),
                    child: Text(
                      isOutOfStock ? "Sold Out".tr : "Add".tr,
                      style: TextStyle(
                          color: hasOngoingOrders || isOutOfStock
                              ? grey
                              : mainColor),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      );
    });
  }
}

