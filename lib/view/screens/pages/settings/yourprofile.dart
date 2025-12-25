// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medease/logic/controllers/authcontroller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/widgets/auth/auth_gender.dart';
import 'package:medease/view/widgets/auth/auth_text_field.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

// ignore: must_be_immutable
class YourProfile extends StatelessWidget {
  YourProfile({Key? key}) : super(key: key);

  final AuthController controller = AuthController();
  final formkey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNumController = TextEditingController();
  TextEditingController emailController = TextEditingController();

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
      appBar: AppBar(
        automaticallyImplyLeading: true,
        
        centerTitle: true,
        title: Text(
          "Your Profile".tr,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Form(
        key: formkey,
        child: Container(
          padding: const EdgeInsets.all(15),
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Obx(() {
                          return CircleAvatar(
                            backgroundColor: const Color(0xffd9d9d9),
                            radius: 60,
                            backgroundImage: controller
                                    .displayUserPhoto.value.isNotEmpty
                                ? NetworkImage(
                                    controller.displayUserPhoto.value)
                                : const NetworkImage(
                                    'https://firebasestorage.googleapis.com/v0/b/medeasefinal.appspot.com/o/profiletest.jpg?alt=media&token=105b3a2a-708d-49e4-a3fd-bfaa5d103a76'),
                          );
                        }),
                        InkWell(
                          onTap: () {
                            _getImageOptions();
                          },
                          child: const CircleAvatar(
                            backgroundColor: Color(0xff0165FC),
                            radius: 15,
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
                  const SizedBox(height: 30),
                  Text_utelites(
                    text: "Name".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(height: 10),
                  AuthTextField(
                    type: TextInputType.text,
                    hintText: "Name".tr,
                    suffixIcon: const Text(""),
                    obscureText: false,
                    controller: controller.namecontroller,
                    padding: 10,
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter Your Name";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  Text_utelites(
                    text: "Phone Number".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(height: 10),
                  AuthTextField(
                    type: TextInputType.number,
                    hintText: "Phone Number".tr,
                    suffixIcon: const Text(""),
                    obscureText: false,
                    controller: controller.phonecontroller,
                    padding: 10,
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter Your Number";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  Text_utelites(
                    text: "Email".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(height: 10),
                  AuthTextField(
                    type: TextInputType.text,
                    hintText: controller.userProfile?.email ?? "",
                    suffixIcon: const Text(""),
                    obscureText: false,
                    controller: controller.emailcontroller,
                    padding: 10,
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter Valid Email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  Text_utelites(
                    text: "Password".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(height: 10),
                  AuthTextField(
                    type: TextInputType.text,
                    hintText: "*********************",
                    suffixIcon: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Change".tr,
                          style: const TextStyle(color: mainColor),
                        )),
                    obscureText: false,
                    controller: TextEditingController(),
                    padding: 10,
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return "Enter Valid Password";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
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
                      controller.gendercontroller.text = value;
                    },
                    onChangedGender: (value) {
                      // Handle gender selection here
                      // For example, you can print the selected gender
                      print("Selected Gender: $value");
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 70,
        padding:
            const EdgeInsets.only(left: 20, top: 15, right: 20, bottom: 10),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(.1),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
          border: Border.all(color: Colors.grey.withOpacity(.5)),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: mainColor,
          ),
          onPressed: () {
            if (formkey.currentState!.validate()) {
              controller.updateProfile(
                newName: controller.namecontroller.text,
                newPhoneNumber: controller.phonecontroller.text,
                newEmail: controller.emailcontroller.text.isNotEmpty
                    ? controller.emailcontroller.text
                    : null,
                newGender: controller.gendercontroller.text.isNotEmpty
                    ? controller.gendercontroller.text
                    : null,
              );
            } else {
              Get.snackbar("Error", "Fill all form fields");
            }
          },
          child: Text(
            'Update Profile'.tr,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
