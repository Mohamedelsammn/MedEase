// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/booking_controller.dart';
import 'package:medease/logic/controllers/prescriptions_controller.dart';
import 'package:medease/view/screens/pages/prescriptions_details.dart';
import 'package:medease/view/widgets/home/cancel_card.dart';

class Completed extends StatelessWidget {
  Completed({Key? key});

  final controller = Get.put(BookingController());
  Future<void> _refresh() async {
    controller.complete;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: Container(
          padding: const EdgeInsets.all(15),
          child: Obx(() {
            final controller = Get.find<BookingController>();
            if (controller.isloading.value) {
              return Center(
                child: Lottie.asset("assets/lottie/loading.json", height: 100),
              );
            } else if (controller.complete.isEmpty) {
              return RefreshIndicator(
                onRefresh: _refresh,
                child: Center(
                  child: Image.asset(
                    "assets/img/compeleted.png",
                    height: 220,
                  ),
                ),
              );
            } else {
              return ListView.builder(
                itemCount: controller.complete.length,
                itemBuilder: (context, i) {
                  return SizedBox(
                    height: 250,
                    child: CompleteCard(
                      ontap: () => _showPrescriptionDetails(
                        controller.complete[i]["bookingId"],
                      ),
                      bookinId: "${controller.complete[i]["bookingId"]}",
                      time: "${controller.complete[i]["time"]}",
                      hospitalName: "${controller.complete[i]["hospitalName"]}",
                      img: "${controller.complete[i]["img"]}",
                      name: "${controller.complete[i]["doctorName"]}",
                      date: "${controller.complete[i]["day"]}",
                      paymentType: "${controller.complete[i]["paymentType"]}",
                    ),
                  );
                },
              );
            }
          }),
        ),
      ),
    );
  }

  void _showPrescriptionDetails(String bookingId) async {
    // Get the prescriptions list
    var prescriptionsList =
        Get.find<PrescriptionsController>().prescriptionsList;

    // Search for the prescription with the appointmentId equal to bookingId
    var prescription = prescriptionsList.firstWhere(
      (prescription) => prescription["appointmentId"] == bookingId,
      orElse: () => null,
    );

    if (prescription != null) {
      String name = prescription["doctorName"];
      Get.to(
        PrescriptionsDetails(
          doctorname: name.tr,
          date: prescription["date"],
          cat: prescription["doctorSpec"],
          age: prescription["age"],
          diagnosis: prescription["diagnosis"],
          medicines: prescription["medicines"],
          patient: prescription["patientName"],
        ),
      );
    } else {
      Get.snackbar("Error", "Prescription not found");
    }
  }
}
