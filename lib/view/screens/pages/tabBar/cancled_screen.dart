import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/booking_controller.dart';
import 'package:medease/view/widgets/home/cancel_cards.dart';

class Cancled extends StatelessWidget {
  Cancled({Key? key}) : super(key: key);

  final controller = Get.put(BookingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Obx(() {
          final controller = Get.find<BookingController>();
          if (controller.isloading.value) {
            return Center(
              child: Lottie.asset("assets/lottie/loading.json", height: 100),
            );
          } else if (controller.cancels.isEmpty) {
            return Center(
              child: Image.asset(
                "assets/img/booked.png",
                height: 350,
              ),
            );
          } else {
            return ListView.builder(
              itemCount: controller.cancels.length,
              itemBuilder: (context, i) {
                return SizedBox(
                  height: 250,
                  child: CancelCard(
                    ontap: () {},
                    bookinId: "${controller.cancels[i]["bookingId"]}",
                    time: "${controller.cancels[i]["time"]}",
                    hospitalName: "${controller.cancels[i]["hospitalName"]}",
                    img: "${controller.cancels[i]["img"]}",
                    name: "${controller.cancels[i]["doctorName"]}",
                    date: "${controller.cancels[i]["day"]}",
                    paymentType: "${controller.cancels[i]["paymentType"]}",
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
