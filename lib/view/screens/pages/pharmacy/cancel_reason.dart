import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/pharmacy_controller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

enum SingingCharacter { schedule, weather, travel, others }

class CancelReason extends StatefulWidget {
  const CancelReason({super.key});

  @override
  State<CancelReason> createState() => _CancelReasonState();
}

class _CancelReasonState extends State<CancelReason> {
  SingingCharacter? _character = SingingCharacter.schedule;
  final controller = Get.put(PharmacyController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text_utelites(
            text: "Cancel Booking",
            color: Colors.black,
            weight: FontWeight.w500,
            textDecoration: TextDecoration.none,
            size: 20,
          ),
        ),
        body: Container(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 20,
              ),
              const Text(
                "Please select the reason for cancellations:",
                style: TextStyle(fontSize: 14),
              ),
              ListTile(
                title: const Text(
                  'Schedule change',
                  style: TextStyle(fontSize: 15),
                ),
                horizontalTitleGap: 1,
                leading: Radio<SingingCharacter>(
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: SingingCharacter.schedule,
                  groupValue: _character,
                  onChanged: (SingingCharacter? value) {
                    setState(() {
                      _character = value;
                    });
                  },
                ),
              ),
              ListTile(
                horizontalTitleGap: 1,
                title: const Text('Weather conditions',
                    style: TextStyle(fontSize: 15)),
                leading: Radio<SingingCharacter>(
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: SingingCharacter.weather,
                  groupValue: _character,
                  onChanged: (SingingCharacter? value) {
                    setState(() {
                      _character = value;
                    });
                  },
                ),
              ),
              ListTile(
                horizontalTitleGap: 1,
                title:
                    const Text('Travel delays', style: TextStyle(fontSize: 15)),
                leading: Radio<SingingCharacter>(
                  materialTapTargetSize: MaterialTapTargetSize.padded,
                  value: SingingCharacter.travel,
                  groupValue: _character,
                  onChanged: (SingingCharacter? value) {
                    setState(() {
                      _character = value;
                    });
                  },
                ),
              ),
              ListTile(
                horizontalTitleGap: 1,
                // minVerticalPadding: .1,
                title: const Text('Others', style: TextStyle(fontSize: 15)),
                leading: Radio<SingingCharacter>(
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  // splashRadius: 30,
                  value: SingingCharacter.others,
                  groupValue: _character,
                  onChanged: (SingingCharacter? value) {
                    setState(() {
                      _character = value;
                    });
                  },
                ),
              ),
              const Divider(
                endIndent: 20,
                indent: 20,
                height: 100,
              ),
              const Text("Others "),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                      // hintText: "Enter your reason",
                      contentPadding: const EdgeInsets.only(bottom: 150),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            BorderSide(color: Colors.grey.withOpacity(.1)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            BorderSide(color: Colors.grey.withOpacity(.5)),
                      )),
                ),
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
              
            },
            child: const Text(
              'Cancel Appointment',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ));
  }
}
