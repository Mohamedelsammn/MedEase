// ignore_for_file: must_be_immutable, use_key_in_widget_constructors

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:medease/logic/controllers/authcontroller.dart';

import 'package:medease/utilis/colors.dart';
import 'package:medease/view/widgets/auth/auth_button.dart';
import 'package:medease/view/widgets/auth/auth_gender.dart';
import 'package:medease/view/widgets/auth/auth_text_field.dart';
import 'package:medease/view/widgets/auth/head_line.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

class CompleteProfile extends StatelessWidget {
  CompleteProfile({Key? key});

  TextEditingController namecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController gendercontroller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  final controller = Get.put(AuthController());

  final ImagePicker _picker = ImagePicker();

  void _getImage(ImageSource source) async {
    final XFile? pickedImage = await _picker.pickImage(source: source);
    if (pickedImage != null) {
      // Upload the image to Firebase Storage
      final imageUrl =
          await controller.uploadProfileImage(File(pickedImage.path));
      if (imageUrl != null) {
        // Update the profile photo in Firestore
        await controller.updateProfilePhoto(imageUrl);
      }
    }
  }

  void _getImageOptions() {
    showModalBottomSheet(
      context: Get.context!,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.camera_enhance_sharp),
                title: const Text('Camera'),
                onTap: () {
                  _getImage(ImageSource.camera); // Open camera
                  Get.back(); // Close the bottom sheet
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  _getImage(ImageSource.gallery); // Open gallery
                  Get.back(); // Close the bottom sheet
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formkey,
        child: Container(
          padding: const EdgeInsets.all(15),
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  HeadLineAuth(
                    head: "Complete Your Profile".tr,
                    title:
                        "Don't Worry, Only You Can See Your Personal\n Data. No One Else Can Able To See It."
                            .tr,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Obx(() => CircleAvatar(
                            backgroundColor: const Color(0xffd9d9d9),
                            radius: 70,
                            backgroundImage: controller
                                    .displayUserPhoto.value.isNotEmpty
                                ? NetworkImage(
                                    controller.displayUserPhoto.value)
                                : const NetworkImage(
                                    'https://firebasestorage.googleapis.com/v0/b/medeasefinal.appspot.com/o/profiletest.jpg?alt=media&token=105b3a2a-708d-49e4-a3fd-bfaa5d103a76'))),
                        InkWell(
                          onTap: () {
                            _getImageOptions();
                          },
                          child: const CircleAvatar(
                            backgroundColor: Color(0xff0165FC),
                            radius: 17,
                            child: Icon(
                              Icons.camera_enhance_outlined,
                              color: Colors.white,
                              size: 19,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 60,
                  ),
                  Text_utelites(
                    text: "Phone Number".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(height: 10),
                  IntlPhoneField(
                    controller: phonecontroller,
                    // initialValue: "", // Set initial value to empty string
                    onTap: () => FocusScope.of(context).unfocus(),
                    showCountryFlag: false,
                    dropdownIconPosition: IconPosition.leading,

                    dropdownDecoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(10)),

                    decoration: InputDecoration(
                      errorBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(
                          color: grey,
                        ),
                      ),
                      hintText: "| Enter Phone Number".tr,
                      hintStyle: const TextStyle(
                        color: Color.fromRGBO(0, 0, 0, .30),
                      ),
                      contentPadding: const EdgeInsets.all(15),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: grey),
                      ),
                    ),

                    // onChanged: (phoneNumber) {
                    //   formkey.currentState
                    //       ?.validate(); // Manually trigger validation
                    // },
                    // You can use onChanged or onSaved, depending on when you want to validate
                    // onSaved: (phoneNumber) {
                    //   formkey.currentState?.validate(); // Manually trigger validation
                    // },,
                    validator: (PhoneNumber? phoneNumber) {
                      if (phoneNumber == null || phoneNumber.number.isEmpty) {
                        return "Phone Number is empty";
                      } else {
                        return null;
                      }
                    },
                  ),
                  Text_utelites(
                    text: "Gender".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(height: 10),
                  AuthGender(
                    onChanged: (value) {
                      // Trigger the form validation when the gender is selected
                      formkey.currentState?.validate();
                      controller.gendercontroller.text = value;
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Choose a gender";
                      } else {
                        return null;
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  Text_utelites(
                    text: "Age".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(height: 10),
                  AuthTextField(
                    type: TextInputType.number,
                    controller: agecontroller,
                    hintText: "20",
                    obscureText: false,
                    padding: 10,
                    suffixIcon: const Text(""),
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter Your Age";
                      } else {
                        null;
                      }
                    },
                  )
                ],
              ),
              const SizedBox(
                height: 40,
              ),
              AuthButton(
                onPressed: () {
                  // Check if the form is valid
                  if (formkey.currentState!.validate()) {
                    // Proceed only if the form is valid
                    String phoneNumber = phonecontroller.text.trim();
                    String gender = controller.gendercontroller
                        .text; // Get gender from AuthGender widget
                    String age =
                        agecontroller.text; // Get age from AuthTextField widget
                    controller.savePhoneNumber(phoneNumber, gender, age);
                  }
                },
                text: "Complete Profile".tr,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
