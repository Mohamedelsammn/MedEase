import 'package:flutter/material.dart';

import 'package:medease/utilis/colors.dart';

class OngingWidget extends StatelessWidget {
  const OngingWidget({
    super.key,
    required this.name,
    required this.img,
    required this.capacity,
    required this.price, required this.quantity, required this.subtotal,
  });

  final String name;
  final String img;
  final String capacity;
  final String price;
   final int quantity; // Quantity of the product
  final double subtotal;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 71,
      margin: const EdgeInsets.only(left: 15, right: 15,bottom: 20),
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
                        fit: BoxFit.cover, image: NetworkImage(img))),
              ),
              const SizedBox(
                width: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 14),
                  ),
                  Text(
                    capacity,
                    style: const TextStyle(color: grey, fontSize: 12),
                  ),
                ],
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "EGP ${subtotal.toStringAsFixed(2)}",
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: mainColor),
              )
            ],
          )
        ],
      ),
    );
  }
}
