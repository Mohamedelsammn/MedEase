import 'package:flutter/material.dart';
import 'package:medease/utilis/colors.dart';

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Expanded(
            child: Divider(
          endIndent: 10,
          indent: 30,
          color: grey,
        )),
        Text(
          text,
          style: const TextStyle(
            color: grey,
            fontSize: 13,
          ),
        ),

         const Expanded(
            child: Divider(
          endIndent: 30,
          indent: 10,
          color: grey,
        )),
      ],
    );
  }
}
