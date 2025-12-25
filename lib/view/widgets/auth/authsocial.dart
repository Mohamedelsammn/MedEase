import 'package:flutter/material.dart';

class AuthSocial extends StatelessWidget {
  const AuthSocial({
    super.key,
    required this.onTapGoogle,
    // required this.onTapFacebook,
  });
  final Function() onTapGoogle;
  // final Function() onTapFacebook;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: onTapGoogle,
          child: Container(
            width: 62,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color.fromRGBO(0, 0, 0, 0.23))),
            child: Image.asset("assets/img/google.png"),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        // InkWell(
        //   onTap: onTapFacebook,
        //   child: Container(
        //     height: 70,
        //     width: 60,
        //     decoration: BoxDecoration(
        //         shape: BoxShape.circle,
        //         border: Border.all(color: const Color.fromRGBO(0, 0, 0, 0.23))),
        //     child: Image.asset("assets/img/facebook.png"),
        //   ),
        // )
      ],
    );
  }
}
