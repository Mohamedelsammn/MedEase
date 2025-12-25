import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/tab_controller.dart';
import 'package:medease/utilis/colors.dart';

class UpcommingCard extends StatelessWidget {
  UpcommingCard(
      {super.key,
      required this.img,
      required this.name,
      required this.date,
      required this.hospitalName,
      required this.paymentType,
      required this.cancel,
      required this.time});
  final String img;
  final String name;
  final String date;
  final String hospitalName;
  final String paymentType;
  final Function() cancel;
  final String time;

  final controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50),
      child: Card(
        elevation: 0,
        shape: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: grey.withOpacity(.1))),
        color: white,
        child: Container(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [ 
                      Text(
                        date.tr,
                        style: const TextStyle(
                            color: Colors.black, fontWeight: FontWeight.w500),
                      ),
                      Text(
                        " / ${time.tr}",
                        style: const TextStyle(
                            color: Colors.black, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Text(
                    paymentType.tr,
                    style: const TextStyle(
                        color: mainColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 15),
                  )
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              Divider(
                color: Colors.grey.withOpacity(.4),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10)),
                    child: Image.network(
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) {
                          return child;
                        }
                        return Center(
                          child: CircularProgressIndicator(
                            color: mainColor,
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      img,
                      height: 90,
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name.tr,
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/img/map.png",
                            height: 20,
                            color: mainColor,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            hospitalName.tr,
                            style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.normal,
                                fontSize: 10),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/img/id.png",
                            height: 20,
                            color: mainColor,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          RichText(
                              text: TextSpan(children: [
                            TextSpan(
                                text: "Booking ID:".tr,
                                style: const TextStyle(
                                    color: grey,
                                    fontSize: 10,
                                    fontWeight: FontWeight.normal)),
                            TextSpan(
                                text: "#DR123C482U".tr,
                                style: const TextStyle(
                                    color: mainColor,
                                    fontSize: 10,
                                    fontWeight: FontWeight.normal)),
                          ]))
                        ],
                      ),
                    ],
                  )
                ],
              ),
              Divider(
                color: Colors.grey.withOpacity(.4),
              ),
              Row(
                children: [
                  Expanded(
                    child: MaterialButton(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      elevation: 0,
                      onPressed: cancel,
                      color: const Color.fromRGBO(1, 101, 252, 0.15),
                      shape: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none),
                      child: Text(
                        "Cancel".tr,
                        style: const TextStyle(color: mainColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
