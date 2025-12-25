// ignore_for_file: must_be_immutable, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/utilis/colors.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsWidget extends StatelessWidget {
  ContactUsWidget({super.key});

  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  final Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: 'mohamedelmahdy997@gmail.com',
  );

  String PhoneNum = "01007037486";
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(
              "assets/img/email.png",
              height: 30,
            ),
            const SizedBox(
              width: 10,
            ),
             Text(
              "Contact Us".tr,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 18,
              ),
            ),
          ],
        ),
        Container(
            width: 120,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: mainColor,
                )),
            child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
              hint:  Text(
                "Select".tr,
                style: const TextStyle(
                    color: mainColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
              onChanged: (value) {},
              borderRadius: BorderRadius.circular(13),
              iconSize: 25,
              icon: const Icon(
                Icons.arrow_drop_down,
                color: mainColor,
              ),
              items: [
                DropdownMenuItem(
                    value: "Email",
                    onTap: () {
                      launchUrl(emailLaunchUri);
                    },
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/img/google.png",
                          height: 20,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        const Text(
                          "Gmail",
                          style: TextStyle(
                              color: mainColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                      ],
                    )),
                DropdownMenuItem(
                    onTap: () async {
                      final Call = "tel: $PhoneNum";
                      // ignore: deprecated_member_use
                      if (await canLaunch(Call)) {
                        // ignore: deprecated_member_use
                        await launch(Call);
                      }
                    },
                    value: "Phone",
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/img/call.png",
                          height: 30,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          "Call".tr,
                          style: const TextStyle(
                              color: mainColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                      ],
                    ))
              ],
            ))),
      ],
    );
  }
}
