import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/hospital_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/screens/pages/category.dart';

class HospitalCard extends StatelessWidget {
  HospitalCard({
    super.key,
    required this.hospitalName,
    required this.img,
    required this.hospitalID,
    required this.username, required this.location,
  });

  final String hospitalName;
  final String img;
  final String hospitalID;
  final String location;

  final String username;
  final controller = Get.put(HospitalController());
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Call the getDoctors method with the hospitalID
        Get.find<HospitalController>().getDoctors(hospitalID);
        // Navigate to the DoctorPage

        Get.to(() => CategoryScreen(
          location: location,
            hospitalName: hospitalName,
            img: img,
            hospitalID: hospitalID,
            username: username));
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Container(
          padding: const EdgeInsets.all(5),
          height: 143,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow( 
                blurRadius: 2,
                spreadRadius: 0,
                offset: const Offset(0, 3),
                color: Colors.grey.withOpacity(.5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                  height: 97,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.network(
                    img,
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
                  )),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    hospitalName.tr,
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
