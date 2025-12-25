import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/utilis/colors.dart';

class SearchHome extends StatelessWidget {
  SearchHome({super.key});
  final controllers = Get.put(PharmacyController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PharmacyController>(
        init: PharmacyController(),
        builder: (_) {
          return TextField(
            controller: controllers.searchcontroller,
            onChanged: (searchName) {
              controllers.addSearchToList(searchName);
            },
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            decoration: InputDecoration(
                filled: true,
                fillColor: const Color.fromRGBO(113, 113, 113, 0.04),
                contentPadding: const EdgeInsets.only(top: 10, bottom: 20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.withOpacity(.2)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: mainColor),
                ),
                hintText: "What You Looking For?".tr,
                hintStyle: const TextStyle(
                  fontSize: 16,
                  color: grey,
                  fontWeight: FontWeight.normal
                ),
                suffixIcon: IconButton(
                  
                    onPressed: () { 
                      controllers.clearSearch();
                    },
                    icon:Image.asset("assets/img/close.png",
                    height: 25,)),
                prefixIcon: Image.asset(
                  "assets/img/search.png",
                  cacheHeight: 30,
                  color: mainColor,
                )),
          );
        });
  }
}