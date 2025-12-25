// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/routes/rouets.dart';

// ignore: camel_case_types
class Onborder_Screen extends StatelessWidget {
  final Color kDarkBlueColor = const Color(0xFF0165FC);

  const Onborder_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return OnBoardingSlider(
      
      finishButtonText: "Let's Get Started".tr,
      finishButtonStyle: FinishButtonStyle(
        shape: OutlineInputBorder(
            borderRadius: BorderRadius.circular(90),
            borderSide: BorderSide.none),
        backgroundColor: kDarkBlueColor,
      ),
      skipTextButton: Text(
        'Skip'.tr,
        style: TextStyle(
          fontSize: 19,
          color: kDarkBlueColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      controllerColor: kDarkBlueColor,
      totalPage: 3,
      headerBackgroundColor: Colors.white,
      pageBackgroundColor: Colors.white,

      background: [
        Lottie.asset("assets/lottie/page1.json", height: 400),
        Lottie.asset("assets/lottie/page2.json", height: 400),
        Lottie.asset("assets/lottie/page3.json", height: 400),
      ],
      onFinish: () {
        Get.offAllNamed(AppRouets.signup);
      },
      speed: 1.5,
      pageBodies: [
        Container(
          
          alignment: Alignment.center,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
               SizedBox(
                height: 480
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Discover '.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 32.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Experienced '.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: kDarkBlueColor,
                      fontSize: 32.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                'Doctor'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: kDarkBlueColor,
                  fontSize: 32.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
               Text(
                'Book Appointments Effortlessly And\n Manage Your Health Journy'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black26,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Container(
          alignment: Alignment.center,
          width: double.infinity,
          // padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const SizedBox(
                height: 480,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Effortless '.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 28.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Appointment '.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: kDarkBlueColor,
                      fontSize: 28.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                'Booking'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: kDarkBlueColor,
                  fontSize: 32.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
               SizedBox(
                height:  20
              ),
               Text(
                'Book Appointments  Effortlessly And\n Manage Your Health Journy'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black26,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Container(
          alignment: Alignment.center,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
               SizedBox(
                  height: 480
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "YOUR ".tr,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 22,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w700),
                  ),
                  Text(
                    "ULTIMATE DOCTOR".tr,
                    style: TextStyle(
                        color: Color(0XFF0165FC),
                        fontSize: 22,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              Text(
                textAlign: TextAlign.center,
                "APPOINTMENT BOOKING APP".tr,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 21,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w700),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                child: Text(
                  textAlign: TextAlign.center,
                  "BOOK APPOINTMENTS EFFORTLESSLY \nAND MANAGE YOUR HEALTH JOURNY".tr,
                  style: TextStyle(
                      color: Color.fromRGBO(0, 0, 0, 0.42),
                      fontSize: 13,
                      height: 0,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold),
                ),
              ),
             
            ],
          ),
        ),
      ],
    );
  }
}
