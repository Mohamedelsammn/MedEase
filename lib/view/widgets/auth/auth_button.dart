import 'package:flutter/material.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({super.key, required this.onPressed, required this.text});
  final Function()? onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      color: mainColor,
      padding: const EdgeInsets.all(10),
      shape: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(25),

      ),
        onPressed: onPressed,
        child: Text_utelites(
          text: text,
          color: white,
          weight: FontWeight.normal,
          textDecoration: TextDecoration.none,
          size: 20,
        ));
  }
}
