// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/hospital_controller.dart';
import 'package:medease/view/widgets/home/hospital_card.dart';

class Available extends StatelessWidget {
  Available({Key? key});

  final HospitalController controller = Get.put(HospitalController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(247, 245, 245, 0.969),
      body: Obx(
        () => Container(
          padding: const EdgeInsets.all(10),
          child: controller.isLoading.value
              ? Center(
                  child: Lottie.asset(
                    "assets/lottie/loading.json",
                    height: 100,
                  ),
                )
              : ListView.builder(
                padding:const EdgeInsets.only(top: 10),
                  itemCount: controller.data.length,
                  itemBuilder: (context, i) {
                    String hospitalID = controller.data[i].id;
                    String name =
                        controller.userName.value; // Get the hospital ID
                    String hospitalName = controller.data[i]["name"];

                    return HospitalCard(
                      location: "${controller.data[i]["location"]}",
                      username: name,
                      hospitalID: hospitalID,
                      hospitalName:
                          hospitalName.tr, // Translate hospital name here
                      img: "${controller.data[i]["img"]}",
                    );
                  },
                ),
        ),
      ),
    );
  }
}
