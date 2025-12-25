import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/languager_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/utilis/string.dart';

class LanguageWidget extends StatelessWidget {
  LanguageWidget({super.key});

  final controller = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
        init: LanguageController(),
        builder: (_) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Row(
            children: [
            Image.asset("assets/img/lang.png",
            height: 30,),
              const SizedBox(width: 10,),
              Text(
                "Language".tr,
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
                    border: Border.all(color: mainColor,)),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                      borderRadius: BorderRadius.circular(13),
                      iconSize: 25,
                      icon: const Icon(Icons.arrow_drop_down,
                      color: mainColor,),
                      items: [
                        DropdownMenuItem(
                            value: ene,
                            child: const Text(
                              "English",
                              style: TextStyle(
                                color: mainColor,
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            )),
                        DropdownMenuItem(
                            value: ara,
                            child: Text(
                              "Arabic".tr,
                              style: const TextStyle(
                                 color: mainColor,
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ))
                      ],
                      value: controller.langLocal,
                      onChanged: (value) {
                        controller.changeLanguage(value!);
                        Get.updateLocale(Locale(value));
                      }),
                ),
              )
            ],
          );
        });
  }
}
