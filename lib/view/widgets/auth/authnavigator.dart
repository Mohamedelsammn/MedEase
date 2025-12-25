import 'package:flutter/material.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

class AuthNavigator extends StatelessWidget {
  const AuthNavigator({super.key, required this.text, required this.navigator, required this.onTap});
  final String text;
  final String navigator;
  final Function () onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
         Text_utelites(
          text: text,
          color: Colors.black,
          weight: FontWeight.w500,
          textDecoration: TextDecoration.none,
          size: 15,
        ),
         InkWell(
          onTap: onTap,
           child: Text_utelites(
            text: navigator,
            color: mainColor,
            weight: FontWeight.w500,
            textDecoration: TextDecoration.underline,
            size: 15,
                   ),
         ),
      ],
    );
  }
}
