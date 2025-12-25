import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:intl/intl.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';

import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/pharmacy/cart_page.dart';

class PrescriptionsDetails extends StatelessWidget {
  PrescriptionsDetails({
    Key? key,
    required this.doctorname,
    required this.date,
    required this.cat,
    required this.age,
    required this.diagnosis,
    required this.medicines,
    required this.patient, // Add this parameter
  }) : super(key: key);

  final String doctorname;
  final String date;
  final String cat;
  final String age;
  final String diagnosis;
  final List<dynamic> medicines;
  final String patient;

  final controller = Get.put(PharmacyController());

  // Medicines list

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title:  Text(
            "Prescriptions Details".tr,
            style:const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: 20,
            ),
          ),
        ),
        body: Container(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    doctorname,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    DateFormat('MMMM dd, yyyy')
                        .format(DateFormat('MM/dd/yyyy').parse(date)),
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    cat.tr,
                    style: const TextStyle(
                      color: grey,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "Age: ".tr,
                        style: const TextStyle(color: Colors.black, fontSize: 15),
                      ),
                        Text(
                        age,
                        style: const TextStyle(color: Colors.black, fontSize: 15),
                      ),
                    ],
                  )
                ],
              ),
              Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Patient: ".tr,
                    style: const TextStyle(color: Colors.black, fontSize: 15),
                  ),
                   Text(
                    patient.capitalize!,
                    style: const TextStyle(color: Colors.black, fontSize: 15),
                  )
                ],
              ),
              const Divider(
                height: 30,
              ),
              Text(
                "Diagnosis :".tr,
                style: const TextStyle(
                  color: mainColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                diagnosis.capitalize!,
                style: const TextStyle(
                  color: grey,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
              const Divider(
                height: 30,
              ),
              Text(
                "Medicine :".tr,
                style: const TextStyle(
                  color: mainColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: medicines.length,
                  itemBuilder: (context, index) {
                    var medicine = medicines[index];
                    String name = medicine['name'];
                    String capacity = medicine['capacity'];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Colors.blueGrey.withOpacity(.3))),
                      child: Row(
                        children: [
                          Container(
                              width: 80,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.network(
                                medicine['img'] ?? '',
                              ) // Placeholder icon
                              ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      name.tr.capitalize!,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      capacity.tr,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                          color: grey),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  medicine['repeating'] ?? 'Repeating Info',
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Obx(
          () => Container(
              height: 70,
              padding: const EdgeInsets.only(
                  left: 20, top: 15, right: 20, bottom: 10),
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                border: Border.all(color: Colors.grey.withOpacity(.5)),
              ),
              child: controller.productMap.isEmpty
                  ? ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: mainColor,
                      ),
                      onPressed: () {
                        controller.addtocart(medicines);
                        Get.snackbar(
                            "successfully ", "the producta added to cart");
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           Text(
                            "Add To Cart".tr,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Image.asset(
                            "assets/img/addtocart.png",
                            height: 20,
                          )
                        ],
                      ),
                    )
                  : ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: mainColor,
                      ),
                      onPressed: () {
                        Get.to(CartPage());
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           Text(
                            "Go To Cart".tr,
                            style:const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Image.asset(
                            "assets/img/addtocart.png",
                            height: 20,
                          )
                        ],
                      ),
                    )),
        ));
  }
}
