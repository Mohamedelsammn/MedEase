// ignore_for_file: avoid_print, avoid_function_literals_in_foreach_calls

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';


class HospitalController extends GetxController {
  // RxList to store hospitals data
  RxList data = <QueryDocumentSnapshot>[].obs;

  // RxList to store doctors data
  RxList doctor = <QueryDocumentSnapshot>[].obs;
  RxList doctors = <QueryDocumentSnapshot>[].obs;
  RxList heart = <QueryDocumentSnapshot>[].obs;
  RxBool isLoading = true.obs;

  RxString userName = RxString('');

  // Method to fetch hospitals data
  void getHospital() async {
    try {
      // Fetch all documents from the "hospital" collection
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection('hospitals').get();

      // Add the retrieved documents to the data list
      data.addAll(querySnapshot.docs);
     

      isLoading.value = false;
    } catch (e) {
      print("Error fetching hospitals: $e");
    }
  }


  // Method to fetch doctors data for a specific hospital
  void getDoctors(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .get();

      doctor.clear();

      // Add the retrieved documents to the doctor list
      doctor.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

//================================================================

  void getCardiology(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Cardiology")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  //getOrthopedics

  void getOrthopedics(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Orthopedics")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  //getNeurology

  void getNeurology(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Neurology")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  //getGostroenterology

  void getGostroenterology(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Gostroenterology")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  //getUtologist

  void getUtologist(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Utologist")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  //getPulmonology

  void getPulmonology(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Pulmonology")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  //getHepatology

  void getHepatology(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Hepatology")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  //getPediotric

  void getPediotric(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Pediotric")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  void getDental(String hospitalID) async {
    try {
      // Fetch documents from the "doctor" collection of the specified hospital
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("hospitals")
          .doc(hospitalID)
          .collection("doctors")
          .where("specialization", isEqualTo: "Dental")
          .get();

      // Clear the existing list of doctors
      doctors.clear();

      // Add the retrieved documents to the doctor list
      doctors.addAll(querySnapshot.docs);
      isLoading.value = false;
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  void getCurrentUserName() {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      userName.value = user.displayName ?? '';
    }
  }

  @override
  void onInit() {
   
    // Fetch hospitals data and initialize doctors data for each hospital
    getHospital();

    getDental("hospital1");
    getDental("hospital2");
    getDental("hospital3");
    getDental("hospital4");

    getCardiology("hospital1");
    getCardiology("hospital2");
    getCardiology("hospital3");
    getCardiology("hospital4");

    getGostroenterology("hospital1");
    getGostroenterology("hospital2");
    getGostroenterology("hospital3");
    getGostroenterology("hospital4");

    getHepatology("hospital1");
    getHepatology("hospital2");
    getHepatology("hospital3");
    getHepatology("hospital4");

    //5

    getNeurology("hospital1");
    getNeurology("hospital2");
    getNeurology("hospital3");
    getNeurology("hospital4");

    //6
    getOrthopedics("hospital1");
    getOrthopedics("hospital2");
    getOrthopedics("hospital3");
    getOrthopedics("hospital4");

    //7
    getPediotric("hospital1");
    getPediotric("hospital2");
    getPediotric("hospital3");
    getPediotric("hospital4");

    //8

    getPulmonology("hospital1");
    getPulmonology("hospital2");
    getPulmonology("hospital3");
    getPulmonology("hospital4");

    //9

    getUtologist("hospital1");
    getUtologist("hospital2");
    getUtologist("hospital3");
    getUtologist("hospital4");

    getDoctors("hospital1");
    getDoctors("hospital2");
    getDoctors("hospital3");
    getDoctors("hospital4");
    getCurrentUserName();
    super.onInit();
  }
}

  // to get data from the database and make
  // FirebaseFirestore.instance
  // .collection('users')
  // .where('age', isGreaterThan: 20)
  // .get()
  // .then(...);


