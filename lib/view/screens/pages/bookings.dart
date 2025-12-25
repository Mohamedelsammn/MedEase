// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/booking_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/summary.dart';
import 'package:url_launcher/url_launcher.dart';

class Booking extends StatelessWidget {
  final BookingController _bookingController = Get.put(BookingController());

  final String doctorName;
  final String category;
  final String img;
  final String hospitalID;
  final String userName;
  final String hospitalName;
  final String time1;
  final String time2;
  final String time3;
  final String time4;
  final String time5;
  final String time6;
  final String time7;
  final String time8;
  final String amount;
  final String location;
  final String hospitalImg;

  Booking({
    super.key,
    required this.doctorName,
    required this.img,
    required this.category,
    required this.hospitalID,
    required this.userName,
    required this.hospitalName,
    required this.time1,
    required this.time2,
    required this.time3,
    required this.time4,
    required this.time5,
    required this.time6,
    required this.time7,
    required this.time8,
    required this.amount,
    required this.location, required this.hospitalImg,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
         CircleAvatar(radius: 20, backgroundImage: NetworkImage(hospitalImg)),
          const SizedBox(width: 20),
        ],
        title: Text(
          'Book Appointment'.tr,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 21),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: grey.withOpacity(.2)),
                      image: DecorationImage(
                          fit: BoxFit.fitHeight, image: NetworkImage(img)),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctorName.tr,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        category.tr,
                        style: const TextStyle(fontSize: 15, color: grey),
                      ),
                      InkWell(
                        onTap: () {
                          String googleMapsUrl =
                              "https://www.google.com/maps/search/?api=1&query=$location";

                          // Open Google Maps using the URL
                          launch(googleMapsUrl);
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.location_on_rounded,
                              color: mainColor,
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width / 2,
                              child: Text(
                                maxLines: 1,
                                location,
                                style: const TextStyle(
                                  color: mainColor,
                                  fontSize: 12,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              const Divider(),
              const SizedBox(
                height: 10,
              ),
              Text(
                "About".tr,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              Text(
                "dr semman ali is a highly skilled and dedicated dentist who is committed to providing exceptional dental care to his patient. with years of experience in the field. dr/ ali processes the expertise and knowledge necessary to offer a wide range of dental services and treatments"
                    .tr,
                style: const TextStyle(color: grey, fontSize: 14),
              ),
              const SizedBox(
                height: 10,
              ),
              // Text(
              //   "book appointment".tr,
              //   style: const TextStyle(
              //     fontSize: 30,
              //     color: grey,
              //     fontWeight: FontWeight.w500,
              //   ),
              // ),
              const SizedBox(
                height: 30,
              ),
              Text(
                "Day".tr,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 30,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(bottom: 10, top: 5),
                child: Row(
                  children: List.generate(7, (index) {
                    String weekday = DateTime.now()
                        .add(Duration(days: index))
                        .toString()
                        .split(' '.tr)[0];
                    String capitalizedWeekday =
                        weekday[0].toUpperCase() + weekday.substring(1).tr;
                    return Obx(() => Container(
                          margin: const EdgeInsets.only(right: 10),
                          child: MaterialButton(
                            padding: const EdgeInsets.only(
                                left: 20, right: 20, top: 10, bottom: 10),
                            onPressed: () async {
                              _bookingController.setSelectedDay(
                                  capitalizedWeekday); // Set selected day in controller
                            },
                            // Change button color based on selected day
                            shape: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: _bookingController
                                            .selectedDay.value ==
                                        capitalizedWeekday
                                    ? BorderSide.none
                                    : BorderSide(
                                        color: Colors.grey.withOpacity(.5))),
                            color: _bookingController.selectedDay.value ==
                                    capitalizedWeekday
                                ? mainColor
                                : Colors.white,
                            child: Column(
                              children: [
                                Text(
                                  capitalizedWeekday.tr,
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: _bookingController
                                                  .selectedDay.value ==
                                              capitalizedWeekday
                                          ? Colors.white60
                                          : grey),
                                ),
                                Text(
                                  _bookingController.weekdays[index].tr,
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: _bookingController
                                                  .selectedDay.value ==
                                              capitalizedWeekday
                                          ? Colors.white
                                          : Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ));
                  }),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Time".tr,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 30),
              Obx(
                () => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      MaterialButton(
                        elevation: 0,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color:
                                  _bookingController.selectedTime.value == time1
                                      ? mainColor
                                      : Colors.grey.withOpacity(.5),
                            )),
                        padding: const EdgeInsets.all(12),
                        onPressed: () {
                          _bookingController.setSelectedTime(
                              time1); // Update selected time in controller
                        },
                        color: _bookingController.selectedTime.value == time1
                            ? mainColor
                            : Colors.white,
                        child: Text(
                          time1.tr,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color:
                                  _bookingController.selectedTime.value == time1
                                      ? white
                                      : Colors.black),
                        ),
                      ),
                      const SizedBox(width: 10),
                      MaterialButton(
                        elevation: 0,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color:
                                  _bookingController.selectedTime.value == time2
                                      ? mainColor
                                      : Colors.grey.withOpacity(.5),
                            )),
                        padding: const EdgeInsets.all(12),
                        onPressed: () {
                          _bookingController.setSelectedTime(
                              time2); // Update selected time in controller
                        },
                        color: _bookingController.selectedTime.value == time2
                            ? mainColor
                            : Colors.white,
                        child: Text(
                          time2.tr,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color:
                                  _bookingController.selectedTime.value == time2
                                      ? white
                                      : Colors.black),
                        ),
                      ),
                      const SizedBox(width: 10),
                      MaterialButton(
                        elevation: 0,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color:
                                  _bookingController.selectedTime.value == time3
                                      ? mainColor
                                      : Colors.grey.withOpacity(.5),
                            )),
                        padding: const EdgeInsets.all(12),
                        onPressed: () {
                          _bookingController.setSelectedTime(
                              time3); // Update selected time in controller
                        },
                        color: _bookingController.selectedTime.value == time3
                            ? mainColor
                            : Colors.white,
                        child: Text(
                          time3.tr,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color:
                                  _bookingController.selectedTime.value == time3
                                      ? white
                                      : Colors.black),
                        ),
                      ),
                      const SizedBox(width: 10),
                      MaterialButton(
                        elevation: 0,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color:
                                  _bookingController.selectedTime.value == time4
                                      ? mainColor
                                      : Colors.grey.withOpacity(.5),
                            )),
                        padding: const EdgeInsets.all(12),
                        onPressed: () {
                          _bookingController.setSelectedTime(
                              time4); // Update selected time in controller
                        },
                        color: _bookingController.selectedTime.value == time4
                            ? mainColor
                            : Colors.white,
                        child: Text(
                          time4.tr,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color:
                                  _bookingController.selectedTime.value == time4
                                      ? white
                                      : Colors.black),
                        ),
                      ),
                      const SizedBox(width: 10),
                      MaterialButton(
                        elevation: 0,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color:
                                  _bookingController.selectedTime.value == time5
                                      ? mainColor
                                      : Colors.grey.withOpacity(.5),
                            )),
                        padding: const EdgeInsets.all(12),
                        onPressed: () {
                          _bookingController.setSelectedTime(
                              time5); // Update selected time in controller
                        },
                        color: _bookingController.selectedTime.value == time5
                            ? mainColor
                            : Colors.white,
                        child: Text(
                          time5.tr,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color:
                                  _bookingController.selectedTime.value == time5
                                      ? white
                                      : Colors.black),
                        ),
                      ),
                      const SizedBox(width: 10),
                      MaterialButton(
                        elevation: 0,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color:
                                  _bookingController.selectedTime.value == time6
                                      ? mainColor
                                      : Colors.grey.withOpacity(.5),
                            )),
                        padding: const EdgeInsets.all(12),
                        onPressed: () {
                          _bookingController.setSelectedTime(
                              time6); // Update selected time in controller
                        },
                        color: _bookingController.selectedTime.value == time6
                            ? mainColor
                            : Colors.white,
                        child: Text(
                          time6.tr,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color:
                                  _bookingController.selectedTime.value == time6
                                      ? white
                                      : Colors.black),
                        ),
                      ),
                      const SizedBox(width: 10),
                      MaterialButton(
                        elevation: 0,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color:
                                  _bookingController.selectedTime.value == time7
                                      ? mainColor
                                      : Colors.grey.withOpacity(.5),
                            )),
                        padding: const EdgeInsets.all(12),
                        onPressed: () {
                          _bookingController.setSelectedTime(
                              time7); // Update selected time in controller
                        },
                        color: _bookingController.selectedTime.value == time7
                            ? mainColor
                            : Colors.white,
                        child: Text(
                          time7.tr,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color:
                                  _bookingController.selectedTime.value == time7
                                      ? white
                                      : Colors.black),
                        ),
                      ),
                      const SizedBox(width: 10),
                      MaterialButton(
                        elevation: 0,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color:
                                  _bookingController.selectedTime.value == time8
                                      ? mainColor
                                      : Colors.grey.withOpacity(.5),
                            )),
                        padding: const EdgeInsets.all(12),
                        onPressed: () {
                          _bookingController.setSelectedTime(
                              time8); // Update selected time in controller
                        },
                        color: _bookingController.selectedTime.value == time8
                            ? mainColor
                            : Colors.white,
                        child: Text(
                          time8.tr,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color:
                                  _bookingController.selectedTime.value == time8
                                      ? white
                                      : Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 70,
        padding: const EdgeInsets.only(left: 20, top: 10, right: 20, bottom: 5),
        decoration: BoxDecoration(
            color: Colors.grey.withOpacity(.1),
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40), topRight: Radius.circular(40)),
            border: Border.all(color: Colors.grey.withOpacity(.5))),
        child: ElevatedButton(
          style: const ButtonStyle(
              backgroundColor: MaterialStatePropertyAll(mainColor)),
          onPressed: () async {
            if (_bookingController.selectedDay.value.isEmpty) {
              // Show Snackbar with error message
              Get.snackbar(
                'Error'.tr,
                'Please select a day before booking.'.tr,
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            } else if (_bookingController.selectedTime.value.isEmpty) {
              Get.snackbar(
                'Error'.tr,
                'Please select a time before booking.'.tr,
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            } else {
              Get.to(Summary(
                location: location,
                amount: amount,
                hospitalName: hospitalName,
                userName: userName,
                hospitalID: hospitalID,
                category: category,
                doctorName: doctorName,
                formattedTime: _bookingController.selectedTime.value,
                img: img,
                selectedDay: _bookingController.selectedDay.value,
              ));
            }
          },
          child: Text(
            'Book Appointment'.tr,
            style: const TextStyle(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }
}
