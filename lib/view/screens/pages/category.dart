import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/hospital_controller.dart';
import 'package:medease/logic/controllers/main_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/doctor_page.dart';

class CategoryScreen extends StatelessWidget {
  CategoryScreen(
      {super.key,
      required this.hospitalName,
      required this.img,
      required this.hospitalID,
      required this.username, required this.location});

  final String hospitalName;
  final String img;
  final String hospitalID;
  final String location;
  final String username;

  final  controller = Get.put(HospitalController());
  final maincontroller = Get.put(MainController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 95,
        elevation: 1,
        title: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                hospitalName,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 21,
                    fontWeight: FontWeight.w500),
              ),
               Text(
                "Category".tr,
                style: const TextStyle(color: Colors.black, fontSize: 18),
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
          padding: const EdgeInsets.all(15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            controller.getDental(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/1.png",
                                height: 60,
                                // color: mainColor,
                              )),
                        ),
                         Text(
                          "Dentist".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            controller.getCardiology(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/2.png",
                                height: 60,
                                // color: mainColor,
                              )),
                        ),
                         Text(
                          "Cardiolo..".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    Column(
                      children: [
                         InkWell(
                          onTap: () {
                            controller.getOrthopedics(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/3.png",
                                height: 60,
                                // color: mainColor,
                              )),
                        ),
                         Text(
                          "Orthope..".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                         InkWell(
                          onTap: () {
                            controller.getHepatology(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/ellipse.png",
                                height: 70,
                                // color: mainColor,
                              )),
                        ),
                         Text(
                          "Hepatolo..".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    Column(
                      children: [
                         InkWell(
                          onTap: () {
                            controller.getNeurology(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/4.png",
                                height: 60,
                                // color: mainColor,
                              )),
                        ),
                         Text(
                          "Neurolo..".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    Column(
                      children: [
                         InkWell(
                          onTap: () {
                            controller.getUtologist(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/r.png",
                                height: 60,
                                // color: mainColor,
                              )),
                        ),
                         Text(
                          "Utologis..".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            controller.getGostroenterology(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/m.png",
                                height: 60,
                                // color: mainColor,
                              )),
                        ),
                         Text(
                          "Gastroen..".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    Column(
                      children: [
                         InkWell(
                          onTap: () {
                            controller.getPediotric(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/t.png",
                                height: 60,
                                // color: mainColor,
                              )),
                        ),
                         Text(
                          "Pediotric".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    Column(
                      children: [
                       InkWell(
                          onTap: () {
                            controller.getPulmonology(hospitalID);
                            Get.to(DoctorPage(
                              location: location,
                              username: username,
                              hospitalID: hospitalID,
                              hospitalName: hospitalName,
                              img: img,
                            ));
                          },
                          child: CircleAvatar(
                              backgroundColor: BlueColor,
                              radius: 40,
                              child: Image.asset(
                                "assets/img/l.png",
                                height: 60,
                              )),
                        ),
                         Text(
                          "Pulmonology".tr,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                  ],
                ),
              ],
            ),
          )),
    );
  }
}
