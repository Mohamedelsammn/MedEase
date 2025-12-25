// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medease/logic/controllers/authcontroller.dart';
import 'package:medease/utilis/colors.dart';
import 'package:medease/view/widgets/auth/text_utilites.dart';

class TandC extends StatelessWidget {
  TandC({super.key, required this.ontap});
  final controller = Get.find<AuthController>();

  final Function() ontap;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (_) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              controller.OnTap();
            },
            child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                    color: controller.ontap ? mainColor : white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: controller.ontap ? white : Colors.black)),
                child: controller.ontap
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                      )
                    : const Text("")),
          ),
          const SizedBox(
            width: 10,
          ),
          Text_utelites(
            text: "Agree With ".tr,
            color: Colors.black,
            weight: FontWeight.w500,
            textDecoration: TextDecoration.none,
            size: 15,
          ),
          InkWell(
            onTap: () {
              Get.bottomSheet(
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    color: Colors.white,
                  ),
                  child: ListView(
                    children: [
                      const SizedBox(
                        height: 30,
                      ),
                       Text(
                        "Cancelation Policy".tr,
                        style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Color(0xff0165FC),
                            fontSize: 15),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                       Text(
                        "It is very important to take care of the patient, to follow up with the doctor, but at the same time, it happens that there is a lot of work and pain.  When I live in a small world, we know that there is no need to work on it and use it on the other hand.".tr,
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                       Text(
                        " It is very important for the customer to follow the customer's training, but it is the same time as the work.".tr,
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(
                        height: 25,
                      ),
                       Text(
                        "Term & Condition ".tr,
                        style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Color(0xff0165FC),
                            fontSize: 15),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                       Text(
                        """Appointments: a. The App provides a platform for users ("Patients") to schedule appointments with doctors ("Doctors") listed on the App.  b. The availability of Doctors and appointment slots may vary and are subject to change without notice.
                 c. The App does not guarantee the availability of any specific Doctor or appointment slot.
                
                 User Obligationsa. Patients must provide accurate and up-to-date information during the registration process.
                   b. Patients must not use the App for any fraudulent or illegal activities.
                 c. Patients must comply with all applicable laws and regulations while using the App.
                   d. Patients are responsible for maintaining the confidentiality of their login credentials and are liable for any unauthorized use of their account.
                
                Appointment Booking:
                   Patients can request an appointment with a Doctor through the App
                The Doctor reserves the right to accept or decline appointment requests based on their availability and discretion.
                 Appointment confirmation is subject to the Doctor's acceptance and confirmation through the App.
                  Patients should arrive on time for their appointments and adhere to the Doctor's cancellation and rescheduling policies. Doctor-Patient Relationship:
                   a. The App merely facilitates the appointment booking process and does not establish a doctor-patient relationship between the Patients and the Doctors.
                   b. The diagnosis, treatment, and advice provided by the Doctors are solely their professional responsibility, and Patients should consult their Doctors directly for any medical concerns.
                
                . Privacy and Data Protection:
                   a. The App collects and processes personal information in accordance with its Privacy Policy.
                   b. By using the App, you consent to the Provider's collection, use, and disclosure of personal information as described in the Privacy Policy.
                
                . Intellectual Property:
                   a. All intellectual property rights related to the App, including but not limited to trademarks, logos, and content, belong to the Provider.
                   b. Users are prohibited from using, reproducing, or distributing any content from the App without explicit permission from the Provider.
                
                . Limitation of Liability:
                   a. The Provider shall not be liable for any direct, indirect, incidental, consequential, or punitive damages arising out of your use or inability to use the App.
                   b. The Provider does not guarantee the accuracy, reliability, or completeness of the information provided by the Doctors on the App.
                
                . Modifications and Termination:
                   a. The Provider reserves the right to modify or terminate the App, in whole or in part, at any time without prior notice.
                   b. The Provider may also update or modify these Terms and Conditions at its discretion.
                   c. Continued use of the App after any modifications to the Terms and Conditions constitutes your acceptance of the modified Agreement.
                
                . Governing Law and Dispute Resolution:
                   a. This Agreement shall be governed by and construed in accordance with the laws of [Jurisdiction].
                   b. Any disputes arising out of or relating to this Agreement shall be subject to the exclusive jurisdiction of the courts in [Jurisdiction].
                
                . Entire Agreement:
                    This Agreement constitutes the entire agreement between you and the Provider regarding the use of the App, superseding any prior agreements or understandings.
                
                """.tr,
                        style: const TextStyle(fontSize: 12),
                      ),
                      FloatingActionButton(
                        backgroundColor: mainColor,
                        onPressed: ontap,
                        child:  Text(
                          "Accept".tr,
                          style: const TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            child: Text_utelites(
              text: "Terms & Condition".tr,
              color: mainColor,
              weight: FontWeight.w500,
              textDecoration: TextDecoration.underline,
              size: 15,
            ),
          ),
        ],
      );
    });
  }
}
