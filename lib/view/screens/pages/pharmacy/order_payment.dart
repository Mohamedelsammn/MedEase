import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/main_screen.dart';

class OrderPayment extends StatelessWidget {
  const OrderPayment({
    super.key,
    required this.total,
  });

  final String total;
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        
          title: const Text(
            "Payment",
            style: TextStyle(fontSize: 20),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 30,
              ),
              Image.asset(
                "assets/img/true.png",
                height: 150,
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                "Order Successful!".tr,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 26,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 30,
              ),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Order Date".tr,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 15),
                  ),
                 const Text(
                    "August 24, 2023",
                    style: TextStyle(
                        color: mainColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                   Text(
                    "Total".tr,
                    style:const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 15),
                  ),
                  Text(
                    total,
                    style: const TextStyle(
                        color: mainColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 15),
                  ),
                ],
              )
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding:
              const EdgeInsets.only(left: 20, top: 10, right: 20, bottom: 5),
          height: 70,
          decoration: BoxDecoration(
              color: Colors.grey.withOpacity(.1),
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40), topRight: Radius.circular(40)),
              border: Border.all(color: Colors.grey.withOpacity(.5))),
          child: ElevatedButton(
            style: const ButtonStyle(
                padding: MaterialStatePropertyAll(
                    EdgeInsets.only(top: 10, bottom: 10)),
                backgroundColor: MaterialStatePropertyAll(mainColor)),
            onPressed: () {
              Get.offAll(MainScreen());
              
            },
            child: Text(
              'Back Home'.tr,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ));
  }
}
