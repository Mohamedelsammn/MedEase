import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:medease/utilis/colors.dart';

class OrderDetails extends StatelessWidget {
  final QueryDocumentSnapshot orderDetails;

  const OrderDetails({Key? key, required this.orderDetails}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<dynamic> items = orderDetails["items"];
    DateTime orderDateTime = (orderDetails["timestamp"] as Timestamp).toDate();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Order Details',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order Date'.tr,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.normal),
                ),
                Text(
                  " ${DateFormat('yyyy-MM-dd').format(orderDateTime)}",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.normal, color: grey),
                )
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                var item = items[index];
                int productQuantity = item["quantity"];
                double productSubtotal = item["price"] * productQuantity;
                String name = item["name"];
                String capacity = item["capacity"];
                return Container(
                  height: 71,
                  margin: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.withOpacity(.5)),
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 40,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.contain,
                                    image: NetworkImage(item["img"]))),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                name.tr,
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16),
                              ),
                              Text(
                                capacity.tr,
                                style:
                                    const TextStyle(color: grey, fontSize: 13),
                              ),
                            ],
                          )
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            ' ${item["quantity"]}',
                            style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                          Text(
                            'EGP ${productSubtotal.toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: grey),
                          )
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            height: 105,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.withOpacity(.5)),
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30))),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Price'.tr,
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                    Text(
                      " EGP ${(orderDetails["total"] + 20).toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.black),
                    )
                  ],
                ),
                Text(
                  "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _",
                  style: TextStyle(color: Colors.grey.withOpacity(.2)),
                ),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Status'.tr,
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                    Container(
                      alignment: Alignment.center,
                      height: 21,
                      width: 87,
                      decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(.1),
                          borderRadius: BorderRadius.circular(5)),
                      child: Text(
                        "${orderDetails["state"]}".tr,
                        style: TextStyle(
                            color: orderDetails["state"] == "Canceled"
                                ? Colors.red
                                : Colors.grey.withOpacity(.9)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
