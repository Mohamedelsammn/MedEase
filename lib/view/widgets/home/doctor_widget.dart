import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/bookings.dart';

class DoctorWidget extends StatelessWidget {
  const DoctorWidget({
    super.key,
    required this.name,
    required this.category,
    required this.img,
    required this.hospitalID,
    required this.username,
    required this.hospitalName,
    required this.time1,
    required this.time2,
    required this.time3,
    required this.time4,
    required this.time5,
    required this.time6,
    required this.time7,
    required this.time8,
    required this.amount,
    required this.location, required this.hospitalImg,
  });
  final String img;
  final String name;
  final String category;
  final String hospitalID;
  final String username;
  final String hospitalName;
  final String time1;
  final String time2;
  final String time3;
  final String time4;
  final String time5;
  final String time6;
  final String time7;
  final String time8;
  final String amount;
  final String location;
  final String hospitalImg;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Container(
        height: 140,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          border: Border.all(
            color: const Color.fromARGB(255, 131, 198, 252).withOpacity(.5),
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade200,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        height: 70,
                        width: 70,
                        child: Image.network(
                          img,
                          fit: BoxFit.fitHeight,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }
                            return Center(
                              child: CircularProgressIndicator(
                                color: mainColor,
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                        )),
                    const SizedBox(
                      width: 7,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name.tr,
                          style: const TextStyle(
                            fontSize: 18,
                            color: mainColor,
                          ),
                        ),
                        Text(
                          category.tr,
                          style: const TextStyle(fontSize: 15, color: grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: MaterialButton(
                    height: 40,
                    onPressed: () {
                      Get.to(Booking(
                        hospitalImg: hospitalImg,
                        location: location,
                        amount: amount,
                        time8: time8,
                        time7: time7,
                        time6: time6,
                        time5: time5,
                        time4: time4,
                        time3: time3,
                        time2: time2,
                        time1: time1,
                        hospitalName: hospitalName,
                        userName: username,
                        hospitalID: hospitalID,
                        doctorName: name,
                        img: img,
                        category: category,
                      ));
                    },
                    elevation: 0,
                    textColor: mainColor,
                    color: const Color.fromRGBO(1, 101, 252, 0.15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("Book Appointment".tr),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
