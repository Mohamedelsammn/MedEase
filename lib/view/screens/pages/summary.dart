// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/booking_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/payment_cash.dart';
import 'package:medease/view/screens/pages/payment_credit.dart';
import 'package:medease/view/widgets/home/card_textfield.dart';
import 'package:url_launcher/url_launcher.dart';

class Summary extends StatelessWidget {
  Summary({
    Key? key,
    required this.doctorName,
    required this.category,
    required this.img,
    required this.formattedTime,
    required this.selectedDay,
    required this.hospitalID,
    required this.userName,
    required this.hospitalName,
    required this.amount,
    required this.location,
  }) : super(key: key);

  final String doctorName;
  final String category;
  final String img;
  final String formattedTime;
  final String selectedDay;
  final String hospitalID;
  final String userName;
  final String hospitalName;
  final String amount;
  final String location;
  final TextEditingController name = TextEditingController();
  final TextEditingController cvv = TextEditingController();
  final TextEditingController number = TextEditingController();
  final TextEditingController expiryDate = TextEditingController();

  final formkey = GlobalKey<FormState>();

  final BookingController _bookingController = Get.put(BookingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Review Summary'.tr,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 21),
          ),
          centerTitle: true,
        ),
        body: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: grey.withOpacity(.2)),
                      image: DecorationImage(image: NetworkImage(img)),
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
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Date & Hour".tr,
                    style: const TextStyle(color: grey, fontSize: 17),
                  ),
                  Text(
                    "$selectedDay | ${formattedTime.tr} ",
                    style: const TextStyle(color: Colors.black, fontSize: 17),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Duration".tr,
                    style: const TextStyle(color: grey, fontSize: 17),
                  ),
                  Text(
                    "30 Minutes".tr,
                    style: const TextStyle(color: Colors.black, fontSize: 17),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Booking For".tr,
                    style: const TextStyle(color: grey, fontSize: 17),
                  ),
                  Text(
                    userName,
                    style: const TextStyle(color: Colors.black, fontSize: 17),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Amount ".tr,
                    style: const TextStyle(color: grey, fontSize: 17),
                  ),
                  Text(
                    amount,
                    style: const TextStyle(color: Colors.black, fontSize: 17),
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              const Divider(),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        "assets/img/v.png",
                        height: 25,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      InkWell(
                        onTap: () {
                          Get.bottomSheet(Container(
                            padding: const EdgeInsets.all(15),
                            height: 550,
                            decoration: const BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                      blurRadius: 7,
                                      color: BlueColor,
                                      offset: Offset(0, 3),
                                      spreadRadius: 3)
                                ],
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(30),
                                  topRight: Radius.circular(30),
                                )),
                            child: Form(
                              key: formkey,
                              child: ListView(
                                children: [
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Center(
                                    child: Text(
                                      "Add Card".tr,
                                      style: const TextStyle(
                                          color: mainColor,
                                          fontSize: 22,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  CardTExtField(
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      _CardNumberInputFormatter(),
                                      LengthLimitingTextInputFormatter(
                                          19), // Limit to 16 digits
                                    ],
                                    header: "Card Number ".tr,
                                    hintText: "xxxx xxxx xxxx xxxx",
                                    validator: (value) {
                                      if (value.toString().length < 19) {
                                        return "Enter Card Number".tr;
                                      }
                                    },
                                    controller: number,
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  CardTExtField(
                                    keyboardType: TextInputType.name,
                                    inputFormatters: const [],
                                    header: "Card Holder Name".tr,
                                    hintText: "Mostafa Mahmoud".tr,
                                    validator: (value) {
                                      if (value.toString().isEmpty) {
                                        return "Enter Card Holder Name".tr;
                                      }
                                    },
                                    controller: name,
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: CardTExtField(
                                          keyboardType: TextInputType.datetime,
                                          inputFormatters: [
                                            _ExpiryDateInputFormatter(),
                                            LengthLimitingTextInputFormatter(
                                                5), //
                                          ],
                                          header: "Expiry Date".tr,
                                          hintText: "02/30",
                                          validator: (value) {
                                            if (value.toString().length < 4) {
                                              return "Enter Expiry Date".tr;
                                            }
                                          },
                                          controller: expiryDate,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Expanded(
                                        child: CardTExtField(
                                          keyboardType: TextInputType.number,
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(3),
                                          ],
                                          header: "CVV".tr,
                                          hintText: "000",
                                          validator: (value) {
                                            if (value.toString().length < 3) {
                                              return "Enter CVV";
                                            }
                                          },
                                          controller: cvv,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 40,
                                  ),
                                  MaterialButton(
                                    color: mainColor,
                                    shape: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(25),
                                      borderSide: BorderSide.none,
                                    ),
                                    onPressed: () async {
                                      if (formkey.currentState!.validate()) {
                                        bool isBooked = await _bookingController
                                            .isTimeSlotAvailable(
                                          hospitalID,
                                          selectedDay,
                                          formattedTime,
                                          doctorName,
                                        );

                                        if (isBooked) {
                                          String paymentType =
                                              "Cash".tr; // Default to Cash
                                          if (name.text.isNotEmpty) {
                                            paymentType = "Visa".tr;
                                          }
                                          _bookingController.addBooking(
                                              doctorName,
                                              formattedTime,
                                              img,
                                              hospitalID,
                                              hospitalName,
                                              paymentType,
                                              amount,
                                              category);

                                          Get.offAll(PaymentCredit(
                                            amount: amount,
                                            name: doctorName,
                                            img: img,
                                            date: selectedDay,
                                            time: formattedTime,
                                            doctorName: doctorName,
                                            username: userName,
                                          ));
                                        } else {
                                          Get.snackbar(
                                            '',
                                            '',
                                            titleText: Column(
                                              children: [
                                                Lottie.asset(
                                                    "assets/lottie/errorTime.json",
                                                    height: 90),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                Text(
                                                  "This time is already booked"
                                                      .tr,
                                                  style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.red[900]),
                                                )
                                              ],
                                            ),
                                            backgroundColor: Colors.white54,
                                            colorText: Colors.white,
                                            snackPosition: SnackPosition.TOP,
                                          );
                                        }
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Text(
                                        'Pay Now'.tr,
                                        style: const TextStyle(
                                          color: white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ));
                        },
                        child: Text(
                          "Change".tr,
                          style:
                              const TextStyle(color: mainColor, fontSize: 15),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: Obx(() {
          if (_bookingController.booking.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              child:
              
              
               MaterialButton(
                color: grey,
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                onPressed: () {
                  Get.snackbar("Alert",
                      "you must complete your appointment in hospital");
                },
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Pay Cash'.tr,
                  style: const TextStyle(
                    color: white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          } else {
            return Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              child: 
            _bookingController.isLoadings.value?

            MaterialButton(
                    color: Colors.white,
                    padding: const EdgeInsets.only(top: 5, bottom: 5),
                    shape: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    onPressed: () {},
                    child: Lottie.asset("assets/lottie/loadingLocation.json",
                        height: 35)):
              MaterialButton(
                color: mainColor,
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                onPressed: () async {
                  bool isBooked = await _bookingController.isTimeSlotAvailable(
                    hospitalID,
                    selectedDay,
                    formattedTime,
                    doctorName,
                  );

                  if (isBooked) {
                    String paymentType = "Cash".tr; // Default to Cash
                    if (name.text.isNotEmpty) {
                      paymentType = "Cash".tr;
                    }

                    _bookingController.addBooking(
                        doctorName,
                        formattedTime,
                        img,
                        hospitalID,
                        hospitalName,
                        paymentType,
                        amount,
                        category);

                    Get.offAll(Payment(
                      amount: amount,
                      name: doctorName,
                      img: img,
                      date: selectedDay,
                      time: formattedTime,
                      doctorName: doctorName,
                      username: userName,
                    ));
                  } else {
                    Get.snackbar(
                      '',
                      '',
                      titleText: Column(
                        children: [
                          Lottie.asset("assets/lottie/errorTime.json",
                              height: 90),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            "This time is already booked".tr,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.red[900]),
                          )
                        ],
                      ),
                      backgroundColor: Colors.white54,
                      colorText: Colors.white,
                      snackPosition: SnackPosition.TOP,
                    );
                  }
                },
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Pay Cash'.tr,
                  style: const TextStyle(
                    color: white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }
        }));
  }
}

class _CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    // Remove all non-digits
    final newText = text.replaceAll(RegExp(r'\D'), '');

    // Insert spaces after every four characters
    var newTextWithSpaces = '';
    for (var i = 0; i < newText.length; i += 4) {
      final end = i + 4;
      if (end <= newText.length) {
        if (i > 0) newTextWithSpaces += ' ';
        newTextWithSpaces += newText.substring(i, end);
      } else {
        if (i > 0) newTextWithSpaces += ' ';
        newTextWithSpaces += newText.substring(i);
      }
    }

    return TextEditingValue(
      text: newTextWithSpaces,
      selection: TextSelection.collapsed(offset: newTextWithSpaces.length),
    );
  }
}

class _ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    // Remove all non-digits
    final newText = text.replaceAll(RegExp(r'\D'), '');

    // Add a slash after the first two characters if they are numbers
    if (newText.length > 2) {
      return TextEditingValue(
        text: '${newText.substring(0, 2)}/${newText.substring(2)}',
        selection: TextSelection.collapsed(offset: newText.length + 1),
      );
    } else {
      return TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
    }
  }
}
