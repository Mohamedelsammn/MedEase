import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
import 'package:medease/view/widgets/auth/text_utilites.dart';

// ignore: camel_case_types, must_be_immutable
class Login_Screen extends StatelessWidget {
  Login_Screen({super.key});

  final controller = Get.find<AuthController>();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
    final langController = Get.put(LanguageController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Scaffold(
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
                      head: "Sign In ".tr,
                      title: "Hi! Welcome Back, You've Been Missed".tr),
                  const SizedBox(
                    height: 30,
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
                    type: TextInputType.emailAddress,
                    validator: (value) {
                      if (!RegExp(validatEmail).hasMatch(value)) {
                        return "Enter valid email".tr;
                      } else {
                        return null;
                      }
                    },
                    padding: 15,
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
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                          onPressed: () {
                            if (emailcontroller.text.isEmpty) {
                                Get.snackbar(
                                  "Alert", "Enter your email address first");
                            } else {
                            
                                  controller.resetPassword(emailcontroller.text);
                            }
                          },
                          child: Text_utelites(
                            text: "Forget Password?".tr,
                            color: mainColor,
                            weight: FontWeight.w500,
                            textDecoration: TextDecoration.underline,
                            size: 15,
                          ))
                    ],
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              GetBuilder<AuthController>(builder: (_) {
                return AuthButton(
                    onPressed: () {
                      if (formkey.currentState!.validate()) {
                        String email = emailcontroller.text.trim();
                        String password = passwordcontroller.text;
                        controller.logInUsingFirebase(
                          email: email,
                          password: password,
                        );
                      }
                    },
                    text: "Sign In".tr);
              }),
              const SizedBox(
                height: 40,
              ),
              AuthDivider(
                text: "Or Sign In With".tr,
              ),
              const SizedBox(
                height: 20,
              ),
              GetBuilder<AuthController>(builder: (_) {
                return AuthSocial(
                  onTapGoogle: () {
                    controller.googleSignin();
                  },
                );
              }),
              const SizedBox(
                height: 20,
              ),
              AuthNavigator(
                text: "Don't Have An Account? ".tr,
                navigator: "Sign Up".tr,
                onTap: () {
                  Get.offAllNamed(AppRouets.signup);
                },
              )
            ],
          ),
        ),
      ),
    ));
  }
}
