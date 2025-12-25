import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/main_screen.dart';

class PaymentCredit extends StatelessWidget {
  const PaymentCredit(
      {super.key,
      required this.name,
      required this.img,
      required this.doctorName,
      required this.username,
      required this.time,
      required this.date, required this.amount});

  final String name;
  final String img;
  final String doctorName;
  final String username;
  final String time;
  final String date;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title:  Text(
            "Payment".tr,
            style: const TextStyle(fontSize: 20),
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
                "Payment Successful!".tr,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 26,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 10,
              ),
               Text(
                "Your process Pending until payment is made ".tr,
                style: const TextStyle(
                    color: grey, fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                doctorName.tr,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 40,
              ),
              const Divider(),
              const SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.person,
                            color: mainColor,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            username,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.list_alt,
                            color: mainColor,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            date,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      )
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Row(
                        children: [
                          const Icon(
                            Icons.monetization_on,
                            color: mainColor,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                          amount  ,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.timer,
                            color: mainColor,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            time,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      )
                    ],
                  )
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
          child: 
           
              ElevatedButton(
                style: const ButtonStyle(
                    padding: MaterialStatePropertyAll(
                        EdgeInsets.only(top: 10, bottom: 10)),
                    backgroundColor: MaterialStatePropertyAll(mainColor)),
                onPressed: () {
                    Get.offAll(MainScreen());
                },
                child:  Text(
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
