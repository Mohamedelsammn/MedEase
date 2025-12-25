import 'package:flutter/material.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text_utelites(
          text: "Notification",
          color: Colors.black,
          weight: FontWeight.w500,
          textDecoration: TextDecoration.none,
          size: 24,
        ),
      ),
      body: Center(
        child: Image.asset(
          "assets/img/notifications.png",
          height: 350,
        ),
      ),
    );
  }
}