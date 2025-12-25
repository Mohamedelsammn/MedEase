// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/prescriptions_controller.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';
import 'package:medease/view/widgets/home/prescriptions_widget.dart';

class Prescriptions extends StatelessWidget {
  Prescriptions({super.key});
  final controller = Get.put(PrescriptionsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          title: Text_utelites(
            text: "Prescriptions".tr,
            color: Colors.black,
            weight: FontWeight.w500,
            textDecoration: TextDecoration.none,
            size: 24,
          ),
        ),
        body: Obx(() {
          if (controller.prescriptionsList.isEmpty) {
            return Center(
              child: Image.asset(
                "assets/img/roshita.png",
                height: 270,
              ),
            );
          } else {
            return ListView.builder(
                itemCount: controller.prescriptionsList.length,
                itemBuilder: (context, i) {
                  String doctorname =
                      "${controller.prescriptionsList[i]["doctorName"]}";
                    String cat ="${controller.prescriptionsList[i]["doctorSpec"]}";
                  return PrescriptionWidget(
                    patient:
                        "${controller.prescriptionsList[i]["patientName"]}",
                    doctorname:
                        doctorname.tr,
                    date: "${controller.prescriptionsList[i]["date"]}",
                    cat: cat.tr,
                    age: "${controller.prescriptionsList[i]["age"]}",
                    diagnosis:
                        "${controller.prescriptionsList[i]["diagnosis"]}",
                    medicines: controller.prescriptionsList[i]["medicines"],
                  );
                });
          }
        }));
  }
}
