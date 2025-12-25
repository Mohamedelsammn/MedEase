import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class PrescriptionsController extends GetxController {
  var prescriptionsList = [].obs;

  void getPrescriptions() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection("prescriptions")
            .where("patientId", isEqualTo: user.uid)
            .get();
        prescriptionsList.assignAll(querySnapshot.docs);
      }
    } catch (e) {
      "Error: $e";
    }
  }

  @override
  void onInit() {
    getPrescriptions();
    super.onInit();
  }
}
