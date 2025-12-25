import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:medease/logic/controllers/unavilablecontroller.dart';

import 'package:medease/view/widgets/home/unavalable_widget.dart';
// import 'package:medease/view/widgets/home/hospital_card_busy.dart';

class BusyHospitals extends StatelessWidget {
  BusyHospitals({super.key});
    final controller = Get.put(UnavilableController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(247, 245, 245, 0.969),
      body: Container(
          padding: const EdgeInsets.all(15),
          child:GetBuilder<UnavilableController>(
          builder: (controller) {
            return ListView.builder(
               padding:const EdgeInsets.only(top: 10),
              itemExtent: 160,
              itemCount: controller.unavilableHospital.length,
              itemBuilder: (context, i) {
                return InkWell(
                  onTap: () {},
                  child: UnavalablieWidget(
                      model: controller.unavilableHospital[i]),
                );
              },
            );
          },
        )
          
          
          
           )
    );
  }
}
