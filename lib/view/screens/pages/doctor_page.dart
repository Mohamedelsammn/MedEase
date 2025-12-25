// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/hospital_controller.dart';
import 'package:medease/view/widgets/home/doctor_widget.dart';

class DoctorPage extends StatelessWidget {
  DoctorPage({
    Key? key,
    required this.hospitalName,
    required this.img,
    required this.hospitalID,
    required this.username, required this.location,
  });

  final controllers = Get.put(HospitalController());

  final String hospitalName;
  final String img;
  final String hospitalID;
  final String username;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          CircleAvatar(radius: 20, backgroundImage: NetworkImage(img)),
          const SizedBox(width: 20),
        ],
        elevation: 5,
        centerTitle: true,
        title: Text(
          hospitalName,
          style: const TextStyle(fontSize: 20),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Obx(
          () {
            if (controllers.isLoading.value) {
              // If isLoading is true, show a loading indicator
              return Center(
                child: Lottie.asset("assets/lottie/loading.json", height: 100),
              );
            } else {
              // Otherwise, show the list of doctors
              return ListView.builder(
                itemCount: controllers.doctors.length,
                itemBuilder: (context, i) {
                  return DoctorWidget(
                    hospitalImg: img,
                    location: location,
                    hospitalName: hospitalName,
                    username: username,
                    hospitalID: hospitalID,
                    amount: "${controllers.doctors[i]["amount"]}",
                    time8: "${controllers.doctors[i]["time8"]}",
                    time7: "${controllers.doctors[i]["time7"]}",
                    time6: "${controllers.doctors[i]["time6"]}",
                    time5: "${controllers.doctors[i]["time5"]}",
                    time4: "${controllers.doctors[i]["time4"]}",
                    time3: "${controllers.doctors[i]["time3"]}",
                    time2: "${controllers.doctors[i]["time2"]}",
                    time1: "${controllers.doctors[i]["time1"]}",
                    img: "${controllers.doctors[i]["img"]}",
                    name: "Dr.${controllers.doctors[i]["name"]}",
                    category: "${controllers.doctors[i]["specialization"]}",
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
