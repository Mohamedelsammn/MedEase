import 'package:flutter/material.dart';
import 'package:medease/utilis/colors.dart';

class ClinicCategory extends StatelessWidget {
  const ClinicCategory({super.key, required this.img, required this.clinic, required this.ontap});
  final String img;
  final String clinic;
  final Function () ontap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Column(
        children: [
          Container(
            height: 75,
            decoration: const BoxDecoration(
              color: BlueColor,
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              img,
              cacheHeight: 60,
              // color: mainColor,
            ),
          ),
          const SizedBox(height: 10,),
          Text(
            clinic,
            style: const TextStyle(
                color: Colors.black, fontSize: 14, fontWeight: FontWeight.w700),
          )
        ],
      ),
    );
  }
}
