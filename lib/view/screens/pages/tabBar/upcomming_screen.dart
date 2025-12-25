import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/booking_controller.dart';
import 'package:medease/view/widgets/home/upcomming_card.dart';

class UpComming extends StatelessWidget {
  UpComming({Key? key}) : super(key: key);

  final controller = Get.put(BookingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Obx(() {
          final controller = Get.put(BookingController());
          if (controller.isloading.value) {
            return Center(
              child: Lottie.asset("assets/lottie/loading.json", height: 100),
            );
          } else if (controller.booking.isEmpty) {
            return Center(
              child: Image.asset(
                "assets/img/booked.png",
                height: 350,
              ),
            );
          } else {
            return ListView.builder(
              itemCount: controller.booking.length,
              itemBuilder: (context, i) {
                return SizedBox(
                  height: 300,
                  child: UpcommingCard(
                    cancel: () {
                      Get.defaultDialog(
                          backgroundColor: Colors.white,
                          textCancel: "No".tr,
                          textConfirm: "Confirm".tr,
                          buttonColor: const Color.fromRGBO(211, 47, 47, 1),
                          onConfirm: () {
                            if (i >= 0 && i < controller.booking.length) {
                              // Get the bookingId of the item to be removed
                              String bookingId =
                                  controller.booking[i]["bookingId"];
                              controller.booking.removeAt(i);
                              // Delete the corresponding data from Firestore for all hospitals
                              controller.deleteBooking(bookingId, [
                                "hospital1",
                                "hospital2",
                                "hospital3",
                                "hospital4"
                              ]);
                            }
                            Get.back();
                          },
                          content: Column(
                            children: [
                              Lottie.asset("assets/lottie/cancel.json",
                                  height: 120),
                              Text(
                                "Are you sure you want to cancel".tr,
                                style: const TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.bold),
                              )
                            ],
                          ));
                    },
                    time: "${controller.booking[i]["time"]}",
                    hospitalName: "${controller.booking[i]["hospitalName"]}",
                    img: "${controller.booking[i]["img"]}",
                    name: "${controller.booking[i]["doctorName"]}",
                    date: "${controller.booking[i]["day"]}",
                    paymentType: "${controller.booking[i]["paymentType"]}",
                  ),
                );
              },
            );
          }
        }),
      ),
    );
  }
}
