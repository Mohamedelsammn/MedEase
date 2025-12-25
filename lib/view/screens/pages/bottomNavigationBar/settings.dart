import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/authcontroller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/pharmacy/your_order.dart';
import 'package:medease/view/screens/pages/settings/privacy.dart';
import 'package:medease/view/screens/pages/settings/yourprofile.dart';
import 'package:medease/view/widgets/auth/auth_button.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';
import 'package:medease/view/widgets/home/contact_us_widget.dart';
import 'package:medease/view/widgets/home/language_widget.dart';
import 'package:medease/view/widgets/home/profile_seting.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({super.key});
  final controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Setttings".tr,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            Center(
              child: Obx(() => CircleAvatar(
                  backgroundColor: const Color(0xffd9d9d9),
                  radius: 60,
                  backgroundImage: controller.displayUserPhoto.value.isNotEmpty
                      ? NetworkImage(controller.displayUserPhoto.value)
                      : const NetworkImage(
                          'https://firebasestorage.googleapis.com/v0/b/medeasefinal.appspot.com/o/profiletest.jpg?alt=media&token=105b3a2a-708d-49e4-a3fd-bfaa5d103a76'))),
            ),
            const SizedBox(
              height: 5,
            ),
            Obx(() => Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        controller.displayUsername.value.capitalize!,
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 20),
                      ),
                     
                    ],
                  ),
                )),
            const SizedBox(
              height: 30,
            ),
            ProfileSetting(
              ontap: () {
                Get.to(YourProfile());
              },
              text: "Your Profile".tr,
              img: "assets/img/pro.png",
            ),
            const Divider(
              height: 35,
            ),
            ProfileSetting(
              ontap: () {
                Get.to(YourOrders());
              },
              text: "Pharmacy Orders".tr,
              img: "assets/img/order.png",
            ),
            const Divider(
              height: 35,
            ),
            LanguageWidget(),
            const Divider(
              height: 35,
            ),
            ContactUsWidget(),
            const Divider(
              height: 35,
            ),
            ProfileSetting(
              ontap: () {
                Get.bottomSheet(Container(
                  height: 190,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "Delete Account".tr,
                          style: const TextStyle(
                            color: Color(0xffFF4C40),
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                        ),
                        const Divider(
                          endIndent: 20,
                          indent: 20,
                        ),
                        Text(
                          "Are you sure want to delete account?".tr,
                          style: const TextStyle(
                            color: grey,
                            fontSize: 16,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: MaterialButton(
                                color: white,
                                padding: const EdgeInsets.all(15),
                                shape: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: mainColor),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                onPressed: () {
                                  Get.back();
                                },
                                child: Text_utelites(
                                  text: "Cancel".tr,
                                  color: mainColor,
                                  weight: FontWeight.normal,
                                  textDecoration: TextDecoration.none,
                                  size: 15,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Expanded(
                              child: MaterialButton(
                                color: const Color(0xffFF4C40),
                                padding: const EdgeInsets.all(15),
                                shape: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: Colors.red),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                onPressed: () {
                                  controller.deleteUserAccount();
                                },
                                child: Text_utelites(
                                  text: "Delete".tr,
                                  color: white,
                                  weight: FontWeight.normal,
                                  textDecoration: TextDecoration.none,
                                  size: 15,
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ));
              },
              text: "Delete Account ".tr,
              img: "assets/img/delete.png",
            ),
            const Divider(
              height: 35,
            ),
            ProfileSetting(
              ontap: () {
                Get.to(const PrivacyAndPolicy());
              },
              text: "Privacy Policy".tr,
              img: "assets/img/lock.png",
            ),
            const Divider(
              height: 35,
            ),
            GetBuilder<AuthController>(builder: (_) {
              return ProfileSetting(
                ontap: () {
                  Get.bottomSheet(Container(
                    height: 190,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            "Logout".tr,
                            style: const TextStyle(
                              color: mainColor,
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                          const Divider(
                            endIndent: 20,
                            indent: 20,
                          ),
                          Text(
                            "Are you sure want to logout?".tr,
                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: MaterialButton(
                                  color: white,
                                  padding: const EdgeInsets.all(15),
                                  shape: OutlineInputBorder(
                                    borderSide:
                                        const BorderSide(color: mainColor),
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  onPressed: () {
                                    Get.back();
                                  },
                                  child: Text_utelites(
                                    text: "Cancel".tr,
                                    color: mainColor,
                                    weight: FontWeight.normal,
                                    textDecoration: TextDecoration.none,
                                    size: 15,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Expanded(
                                child: AuthButton(
                                  onPressed: () {
                                    controller.signOutFromApp();
                                  },
                                  text: "Yes, Logout".tr,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ));
                },
                text: "Log Out".tr,
                img: "assets/img/Logout.png",
              );
            })
          ],
        ),
      ),
    );
  }
}
