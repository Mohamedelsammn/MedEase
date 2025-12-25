import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/utilis/colors.dart';

class CompeletCard extends StatelessWidget {
  const CompeletCard({super.key, required this.img});
   final String img;

  @override
  Widget build(BuildContext context) {
    return Card(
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
             Text(
              "Aug 25, 2024 - 10:00 aM".tr,
              style:
                  const TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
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
                  child: Image.asset(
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
                      "Dr. semman ali".tr,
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
                          "Dar Al Fouad Hospital, 26th of July Corridor, ".tr,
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
                            text:  TextSpan(children: [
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
                    onPressed: () {},
                    color: const Color.fromRGBO(1, 101, 252, 0.15),
                    shape: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none),
                    child:  Text(
                      "Cancel".tr,
                      style: const TextStyle(color: mainColor),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: MaterialButton(
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    elevation: 0,
                    onPressed: () {},
                    color: mainColor,
                    shape: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none),
                    child:  Text(
                      "Add Review".tr,
                      style: const TextStyle(color: white),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
