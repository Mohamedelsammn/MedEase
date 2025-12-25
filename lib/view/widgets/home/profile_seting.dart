import 'package:flutter/material.dart';
import 'package:medease/utilis/colors.dart';

class ProfileSetting extends StatelessWidget {
  const ProfileSetting(
      {super.key, required this.text, required this.img, required this.ontap});

  final String text;
  final String img;
  final Function() ontap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                img,
                height: 30,
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                text,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 22,
            color: mainColor,
          )
        ],
      ),
    );
  }
}
