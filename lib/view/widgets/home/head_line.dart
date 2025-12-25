import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/utilis/colors.dart';

class HeadLine extends StatelessWidget {
  const HeadLine({super.key, required this.text, required this.ontap});
  final String text;
  final Function() ontap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: const TextStyle(
              color: Colors.black, fontWeight: FontWeight.w500, fontSize: 20),
        ),
        TextButton(
          onPressed: ontap,
          child:  Text(
            "See All".tr,
            style: const TextStyle(
                color: mainColor, fontWeight: FontWeight.w500, fontSize: 14),
          ),
        )
      ],
    );
  }
}
