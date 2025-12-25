import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/prescriptions_details.dart';

class PrescriptionWidget extends StatelessWidget {
  const PrescriptionWidget(
      {super.key,
      required this.doctorname,
      required this.date,
      required this.cat,
      required this.age,
      required this.diagnosis,
      required this.medicines, required this.patient});

  final String doctorname;
  final String date;
  final String cat;
  final String age;
  final String diagnosis;
  final List<dynamic> medicines;
  final String patient;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      child: Container(
        padding: const EdgeInsets.all(12),
        height: 125,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
            border: Border.all(color: Colors.grey.withOpacity(.5))),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  doctorname,
                  style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16),
                ),
                Text(
                  DateFormat('MMMM dd, yyyy')
                      .format(DateFormat('MM/dd/yyyy').parse(date)),
                  style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 15),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  cat,
                  style: const TextStyle(
                      color: grey, fontWeight: FontWeight.w500, fontSize: 16),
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
              children: [
                Expanded(
                    child: MaterialButton(
                      elevation: 0,
                  onPressed: () {
                    Get.to(PrescriptionsDetails(
                      patient: patient,
                      doctorname: doctorname.tr.capitalize!,
                      date: date,
                      cat: cat.tr..capitalize!,
                      age: age,
                      diagnosis: diagnosis,
                      medicines: medicines,
                    ));
                  },
                  child:  Text(
                    "View Details".tr,
                    style: const TextStyle(
                        color: mainColor,
                        fontWeight: FontWeight.normal,
                        fontSize: 13),
                  ),
                  color: const Color.fromRGBO(1, 101, 252, 0.15),
                ))
              ],
            )
          ],
        ),
      ),
    );
  }
}
