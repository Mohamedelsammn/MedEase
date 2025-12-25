// ignore_for_file: unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/model/cart_model.dart';
import 'package:medease/utilis/colors.dart';

class CartWidget extends StatelessWidget {
  CartWidget(
      {super.key,
      required this.cartItem,
      required this.i,
      required this.quantity});
  final CartItem cartItem;
  final int i;
  final int quantity;
  final controller = Get.put(PharmacyController());
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 71,
      margin: const EdgeInsets.only(left: 15,right: 15),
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
                width: 70,
                height: 50,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage("${cartItem.img}"))),
              ),
              const SizedBox(
                width: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${cartItem.name}".tr.capitalize!,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 14),
                  ),
                  Text(
                    "${cartItem.capacty}".tr,
                    style: const TextStyle(color: grey, fontSize: 12),
                  ),
                ],
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 20,
                width: 70,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5), color: BlueColor),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        controller.removeProductFormCart(cartItem);
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 20,
                        width: 21,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: mainColor),
                        child: const Icon(
                          Icons.remove,
                          size: 15,
                          color: white,
                        ),
                      ),
                    ),


                     Text("$quantity",
                     style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold
                     ),),

                     InkWell(
                      onTap: () {
                        controller.addproducttoCart(cartItem);
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 20,
                        width: 21,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: mainColor),
                        child: const Icon(
                          Icons.add,
                          size: 15,
                          color: white,
                        ),
                      ),
                    )
                  ],
                ),
              ),

                   Text("EGP ${controller.productSubtotal[i].toStringAsFixed(2)}",
                   style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: mainColor
                   ),
                   )
            ],
          )
        ],
      ),
    );
  }
}




