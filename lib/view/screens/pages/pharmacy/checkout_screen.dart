// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:medease/logic/controllers/location_controller.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/pharmacy/order_payment.dart';
import 'package:medease/view/screens/pages/try.dart';
import 'package:medease/view/widgets/auth/auth_text_field.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';
import 'package:medease/view/widgets/home/card_textfield.dart';

// ignore: must_be_immutable
class CheckOut extends StatelessWidget {
  CheckOut({
    super.key,
    required this.total,
    required this.totalwithtax,
  });

  final controller = Get.put(PharmacyController());

  TextEditingController building = TextEditingController();
  TextEditingController apt = TextEditingController();
  TextEditingController floor = TextEditingController();
  TextEditingController street = TextEditingController();

  final formkey = GlobalKey<FormState>();
  final form = GlobalKey<FormState>();
  final String total;
  final String totalwithtax;

  final locationController = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text_utelites(
            text: "CheckOut",
            color: Colors.black,
            weight: FontWeight.w500,
            textDecoration: TextDecoration.none,
            size: 24,
          ),
          centerTitle: true,
        ),
        body: Container(
          padding: const EdgeInsets.all(15),
          child: Form(
            key: form,
            child: ListView(
              children: [
                Column(
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    GetBuilder<LocationController>(
                      init: LocationController(),
                      builder: (_) {
                        return Container(
                          padding: const EdgeInsets.only(left: 10),
                          height: 38,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            border:
                                Border.all(color: mainColor.withOpacity(.5)),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/img/map.png",
                                      height: 25,
                                    ),
                                    const SizedBox(width: 5),
                                    const Text(
                                      "Delivers to ",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                    // Use Expanded for the address text

                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        child: Text(
                                          _.address.value,
                                          style: const TextStyle(
                                              color: grey, fontSize: 13),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          // textScaleFactor: 5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: () async {
                                  LatLng? selectedLocation = await Get.to(Try(
                                    initialLocation: LatLng(
                                        _.latitude.value, _.longitude.value),
                                  ));
                                  if (selectedLocation != null) {
                                    locationController
                                        .latitude(selectedLocation.latitude);
                                    locationController
                                        .longitude(selectedLocation.longitude);
                                  }
                                },
                                child: Text(
                                  "Change".tr,
                                  style: const TextStyle(
                                    color: mainColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                  ),
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    AuthTextField(
                      type: TextInputType.number,
                      hintText: "Building No".tr,
                      suffixIcon: const Text(""),
                      obscureText: false,
                      controller: building,
                      padding: 10,
                      validator: (value) {
                        if (value.toString().isEmpty) {
                          return "Enter the Building No".tr;
                        }
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            child: AuthTextField(
                          type: TextInputType.number,
                          hintText: "Apt.no".tr,
                          suffixIcon: const Text(""),
                          obscureText: false,
                          controller: apt,
                          padding: 10,
                          validator: (value) {
                            if (value.toString().isEmpty) {
                              return "Enter the Apt. no".tr;
                            }
                          },
                        )),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                            child: AuthTextField(
                          type: TextInputType.number,
                          hintText: "Floor".tr,
                          suffixIcon: const Text(""),
                          obscureText: false,
                          controller: floor,
                          padding: 10,
                          validator: (value) {
                            if (value.toString().isEmpty) {
                              return "Enter the Floor Name".tr;
                            }
                          },
                        ))
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    AuthTextField(
                      type: TextInputType.text,
                      hintText: "More Details (Optional)".tr,
                      suffixIcon: const Text(""),
                      obscureText: false,
                      controller: street,
                      padding: 10,
                      validator: (value) {},
                    ),
                    const SizedBox(height: 30),
                    const Divider(),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Subtotal".tr,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 16),
                        ),
                        Text(
                          "EGP ${controller.total.toStringAsFixed(2)}",
                          style:
                              const TextStyle(color: mainColor, fontSize: 16),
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
                          "Shipping Charges".tr,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 16),
                        ),
                        const Text(
                          "EGP 20",
                          style: TextStyle(color: mainColor, fontSize: 16),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Divider(
                      color: Colors.grey.withOpacity(.3),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total".tr,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 18),
                        ),
                        Text(
                          totalwithtax,
                          style:
                              const TextStyle(color: mainColor, fontSize: 18),
                        )
                      ],
                    ),
                    const Divider(),
                    const SizedBox(height: 20),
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
                                            FilteringTextInputFormatter
                                                .digitsOnly,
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
                                          controller: TextEditingController(),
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
                                              return "Enter Card Holder Name"
                                                  .tr;
                                            }
                                          },
                                          controller: TextEditingController(),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: CardTExtField(
                                                keyboardType:
                                                    TextInputType.datetime,
                                                inputFormatters: [
                                                  _ExpiryDateInputFormatter(),
                                                  LengthLimitingTextInputFormatter(
                                                      5), //
                                                ],
                                                header: "Expiry Date".tr,
                                                hintText: "02/30",
                                                validator: (value) {
                                                  if (value.toString().length <
                                                      4) {
                                                    return "Enter Expiry Date"
                                                        .tr;
                                                  }
                                                },
                                                controller:
                                                    TextEditingController(),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Expanded(
                                              child: CardTExtField(
                                                keyboardType:
                                                    TextInputType.number,
                                                inputFormatters: [
                                                  LengthLimitingTextInputFormatter(
                                                      3),
                                                ],
                                                header: "CVV".tr,
                                                hintText: "000",
                                                validator: (value) {
                                                  if (value.toString().length <
                                                      3) {
                                                    return "Enter CVV";
                                                  }
                                                },
                                                controller:
                                                    TextEditingController(),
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
                                            borderRadius:
                                                BorderRadius.circular(25),
                                            borderSide: BorderSide.none,
                                          ),
                                          onPressed: () async {
                                            if (formkey.currentState!
                                                .validate()) {}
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
                                style: const TextStyle(
                                    color: mainColor, fontSize: 15),
                              ),
                            ),
                          ],
                        )
                      ],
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
            child: Obx(() => controller.isLoading.value
                ? MaterialButton(
                    color: Colors.white,
                    padding: const EdgeInsets.only(top: 5, bottom: 5),
                    shape: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    onPressed: () {},
                    child: Lottie.asset("assets/lottie/loadingLocation.json",
                        height: 35))
                : ElevatedButton(
                    style: const ButtonStyle(
                      backgroundColor: MaterialStatePropertyAll(mainColor),
                    ),
                    onPressed: () async {
                      if (form.currentState!.validate()) {
                        double latitude = locationController.latitude.value;
                        double longitude = locationController.longitude.value;
                        bool checkoutSuccess = await controller.checkout(
                          building.text,
                          apt.text,
                          floor.text,
                          longitude,
                          latitude,
                        );
                        if (checkoutSuccess) {
                          Get.offAll(OrderPayment(total: totalwithtax));
                        } else {}
                      }
                    },
                    child: Text(
                      'Pay Cash'.tr,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ))));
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
