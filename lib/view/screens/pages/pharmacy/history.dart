// ignore_for_file: avoid_types_as_parameter_names

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/pharmacy/order_details.dart';

class History extends StatelessWidget {
  const History({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final PharmacyController controller = Get.find<PharmacyController>();

    return Scaffold(
      backgroundColor: Colors.white,
      // floatingActionButton: FloatingActionButton(onPressed: (){},
      // child: Icon(Icons.delete,color: Colors.red,),
      // ),
      body: Obx(() {
        if (controller.historyList.isNotEmpty) {
          return ListView.builder(
            itemCount: controller.historyList.length,
            itemBuilder: (context, index) {
              return OrderItem(orderDetails: controller.historyList[index]);
            },
          );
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

class OrderItem extends StatelessWidget {
  final QueryDocumentSnapshot orderDetails;

  const OrderItem({Key? key, required this.orderDetails}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    DateTime orderDateTime = (orderDetails["timestamp"] as Timestamp).toDate();
    // Extracting the list of items from orderDetails
    List<dynamic> items = orderDetails["items"];
    // Calculating the total quantity of items
    int totalQuantity =
        items.fold<int>(0, (sum, item) => sum + (item["quantity"] ?? 0) as int);

    // Constructing the "3 items" text with capacity

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(10),
      height: 145,
      
      decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.grey.withOpacity(.5)),
          boxShadow: [
            BoxShadow(
                blurRadius: 7,
                color: Colors.grey.withOpacity(.2),
                offset: const Offset(0, 3))
          ]),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    alignment: Alignment.center,
                    height: 21,
                    width: 87,
                    decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(.2),
                        borderRadius: BorderRadius.circular(5)),
                    child: Text(
                      "${orderDetails["state"]}".tr,
                      style: TextStyle(
                          color: orderDetails["state"] == "Canceled"
                              ? Colors.red
                              : Colors.grey[900]),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Row(
                    children: [
                       Text("items ".tr),
                      Text("$totalQuantity"),
                     
                    ],
                  ),
                ],
              ),
              Text(
                " ${DateFormat('yyyy-MM-dd').format(orderDateTime)}",
                style: const TextStyle(
                    fontSize: 14, color: grey, fontWeight: FontWeight.w500),
              )
            ],
          ),
          const Divider(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
                "Total Price".tr,
                style: const TextStyle(color: Colors.black, fontSize: 16),
              ),
              Text(
                "EGP ${(orderDetails["total"] + 20.toDouble()).toStringAsFixed(2)}",
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 16),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: MaterialButton(
                  height: 40,
                  onPressed: () {
                    Get.to(OrderDetails(orderDetails: orderDetails));
                  },
                  elevation: 0,
                  textColor: mainColor,
                  color: const Color.fromRGBO(1, 101, 252, 0.15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    "view details".tr,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
