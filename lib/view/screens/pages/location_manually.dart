// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/view/widgets/auth/auth_text_field.dart';

class Location_Manually extends StatelessWidget {
  const Location_Manually({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(
          "Enter Your Location".tr,
          style: const TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthTextField(
              type: TextInputType.text,
              validator: (){},
              hintText: "King Faisal".tr,
              suffixIcon: Lottie.asset("assets/lottie/search.json",height: 50),
              obscureText: false,
              controller: TextEditingController(),
           
              padding: 15,
            )
          ],
        ),
      ),
    );
  }
}
