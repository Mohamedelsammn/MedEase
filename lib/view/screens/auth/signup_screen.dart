import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/authcontroller.dart';
import 'package:medease/logic/controllers/languager_controller.dart';
import 'package:medease/routes/rouets.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/utilis/string.dart';
import 'package:medease/view/widgets/auth/auth_button.dart';
import 'package:medease/view/widgets/auth/auth_text_field.dart';
import 'package:medease/view/widgets/auth/authnavigator.dart';
import 'package:medease/view/widgets/auth/authsocial.dart';
import 'package:medease/view/widgets/auth/divider.dart';
import 'package:medease/view/widgets/auth/head_line.dart';
import 'package:medease/view/widgets/auth/tAndc.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

// ignore: must_be_immutable, camel_case_types
class SignUp_Screen extends StatelessWidget {
  SignUp_Screen({super.key});

  final controller = Get.find<AuthController>();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  final langController = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       actions: [
          GetBuilder<LanguageController>(
            init: LanguageController(),
            builder: (_) {
              final langController = Get.find<LanguageController>();
              String buttonText = langController.getCurrentLanguage() == 'ar' ? 'English' : 'Arabic';
              String newLanguage = langController.getCurrentLanguage() == 'ar' ? 'en' : 'ar';

              return TextButton(
                  onPressed: () {
                    langController.changeLanguage(newLanguage);
                  },
                  child: Text(
                    buttonText.tr,
                    style: const TextStyle(color: mainColor, fontSize: 15),
                  ));
            },
          ),
        ],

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
                  HeadLineAuth(
                    head: "Create Account ".tr,
                    title:
                        "Fill Your Information Below Or Register With Your\n Social Account",
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Text_utelites(
                    text: "Name".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  AuthTextField(
                    type: TextInputType.text,
                    validator: (value) {
                      if (value.toString().length <= 2 ||
                          !RegExp(validatName).hasMatch(value)) {
                        return "Enter valid name".tr;
                      } else {
                        return null;
                      }
                    },
                    padding: 14,
                    controller: namecontroller,
                    obscureText: false,
                    hintText: "Name".tr,
                    suffixIcon: const Text(""),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text_utelites(
                    text: "Email".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  AuthTextField(
                    type: TextInputType.text,
                    validator: (value) {
                      if (!RegExp(validatEmail).hasMatch(value)) {
                        return "Enter valid email".tr;
                      } else {
                        return null;
                      }
                    },
                    padding: 14,
                    controller: emailcontroller,
                    obscureText: false,
                    hintText: "Example@gmail.com".tr,
                    suffixIcon: const Text(""),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text_utelites(
                    text: "Password".tr,
                    color: Colors.black,
                    weight: FontWeight.normal,
                    textDecoration: TextDecoration.none,
                    size: 15,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  GetBuilder<AuthController>(
                    builder: (_) {
                      return AuthTextField(
                          type: TextInputType.text,
                          validator: (value) {
                            if (value.toString().length < 6) {
                              return "Password Should be upper 6 chracters ".tr;
                            } else {
                              return null;
                            }
                          },
                          padding: 14,
                          controller: passwordcontroller,
                          obscureText: controller.inclick ? false : true,
                          hintText: "***********",
                          suffixIcon: InkWell(
                            onTap: () {
                              controller.inClick();
                            },
                            child: Icon(
                              controller.inclick
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ));
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TandC(
                    ontap: () {
                      controller.OnTap();
                      Get.back();
                    },
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              GetBuilder<AuthController>(builder: (_) {
                return FadeInUp(
                  duration: const Duration(seconds: 1),
                  child: AuthButton(
                      onPressed: () {
                        if (controller.ontap == false) {
                          Get.snackbar(
                            "",
                            "",
                            titleText: Column(
                              children: [
                                Lottie.asset("assets/lottie/checkbox.json",
                                    height: 90),
                                const Text(
                                  "Please Accept The Policy",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                            snackPosition: SnackPosition.TOP,
                          );
                        } else if (formkey.currentState!.validate()) {
                          String email = emailcontroller.text.trim();
                          String password = passwordcontroller.text;
                          String name = namecontroller.text.trim();
                          controller.signUpUsingFirebase(
                              name: name, email: email, password: password);
                          controller.ontap == true;
                        }
                      },
                      text: "Sign Up".tr),
                );
              }),
              const SizedBox(
                height: 40,
              ),
              AuthDivider(
                text: "Or Sign UP With".tr,
              ),
              const SizedBox(
                height: 20,
              ),
              GetBuilder<AuthController>(builder: (_) {
                return AuthSocial(
                  onTapGoogle: () {
                    controller.googleSignUP();
                  },
                );
              }),
              const SizedBox(
                height: 20,
              ),
              AuthNavigator(
                text: "Already Have Account? ".tr,
                navigator: "Sign In".tr,
                onTap: () {
                  Get.offAllNamed(
                    AppRouets.login,
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
