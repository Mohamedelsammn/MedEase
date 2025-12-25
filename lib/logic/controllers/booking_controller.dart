// ignore_for_file: avoid_print


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BookingController extends GetxController {
  RxString selectedDay = RxString('');
  RxList<String> weekdays = <String>[].obs;

  void setSelectedDay(String day) {
    selectedDay.value = day;
  }

  Future<void> updateWeekdays() async {
    try {
      final DateTime now = DateTime.now();
      final List<String> generatedWeekdays = List.generate(7, (index) {
        final currentDate = now.add(Duration(days: index));
        return DateFormat.E().format(currentDate);
      });

      // Clear the existing list of weekdays
      weekdays.clear();
      // Add the generated weekdays to the list
      weekdays.addAll(generatedWeekdays);
    } catch (e) {
      print('Error updating weekdays: $e');
    }
  }

  // Function to check if the selected time slot is available
  Future<bool> isTimeSlotAvailable(String hospitalID, String selectedDay,
      String selectedTime, String doctorname) async {
    try {
      // Reference to the booking collection of the specified hospital document
      CollectionReference bookingCollection = FirebaseFirestore.instance
          .collection('hospitals')
          .doc(hospitalID)
          .collection('booking');

      // Query to check if any booking exists for the selected day and time
      QuerySnapshot querySnapshot = await bookingCollection
          .where('doctorName', isEqualTo: doctorname)
          .where('time', isEqualTo: selectedTime)
          .where("day", isEqualTo: selectedDay)
          .where("status", isEqualTo: "booked")
          .get();

      // If any document is found, the time slot is already booked
      return querySnapshot.docs.isEmpty;
    } catch (e) {
      print('Error checking time slot availability: $e');
      return false;
    }
  }
     var isLoadings = false.obs;
  // Function to add booking with doctor's name, user's name (if signed in), time, and hospital ID
  Future<void> addBooking(
    String doctorName,
    String time,
    String img,
    String hospitalID,
    String hospitalname,
    String paymentType,
    String amount,
    String category,
  ) async {
    isLoadings.value = true;
    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // Check if the selected time slot is available
        bool isAvailable = await isTimeSlotAvailable(
          hospitalID,
          selectedDay.value,
          time,
          doctorName,
        );

        if (isAvailable) {
          // Reference to the booking collection of the specified hospital document
          CollectionReference bookingCollection = FirebaseFirestore.instance
              .collection('hospitals')
              .doc(hospitalID)
              .collection('booking');

          DocumentReference bookingRef = await bookingCollection.add({
            'hospitalName': hospitalname,
            'doctorName': doctorName,
            'userName': user.displayName,
            'userId': user.uid, // Add user ID to the booking
            'time': time,
            'img': img,
            'day': selectedDay.value,
            'paymentType': paymentType,
            'amount': amount, // Add the amount to the booking
            'status': 'booked',
            "category": category
          });

          String bookingId = bookingRef.id;
          await bookingRef.update({'bookingId': bookingId});

          print(
              'Booking added successfully: $doctorName at $time on ${selectedDay.value} by ${user.displayName}');

          getBooking(hospitalID);
          getCancel(hospitalID);
              isLoadings.value = false;
        } else {
              isLoadings.value = false;
          print('Error: The selected time slot is already booked');
          Get.snackbar("sxsx", "xsxsxsxsx");
        }
      } else {
            isLoadings.value = false;
        print('Error: User is not signed in');
      }
    } catch (e) {
      print('Error adding booking: $e');
    }
  }

  RxBool isloading = true.obs;

  RxList booking = [].obs;

  void getBooking(String hospitalID) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // Fetch documents from the "booking" collection of the specified hospital and user
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection("hospitals")
            .doc(hospitalID)
            .collection("booking")
            .where('userId', isEqualTo: user.uid)
            .where('status', isEqualTo: 'booked') // Filter by user ID
            .get();

        // Clear the existing list of bookings

        // Add the retrieved documents to the bookings list
        booking.addAll(querySnapshot.docs);
        isloading.value = false;
      } else {
        print("Error: User is not signed in");
      }
    } catch (e) {
      print("Error fetching bookings: $e");
    }
  }

  //================================================================

  RxList cancels = [].obs;
  void getCancel(String hospitalID) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // Fetch documents from the "booking" collection of the specified hospital and user
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection("hospitals")
            .doc(hospitalID)
            .collection("booking")
            .where('userId', isEqualTo: user.uid)
            .where('status', isEqualTo: 'deleted') // Filter by user ID
            .get();

        // Add the retrieved documents to the bookings list

        cancels.addAll(querySnapshot.docs);

        isloading.value = false;
      } else {
        print("Error: User is not signed in");
      }
    } catch (e) {
      print("Error fetching bookings: $e");
    }
  }

  RxList complete = [].obs;
  void getComplete(String hospitalID) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // Fetch documents from the "booking" collection of the specified hospital and user
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection("hospitals")
            .doc(hospitalID)
            .collection("booking")
            .where('userId', isEqualTo: user.uid)
            .where('status', isEqualTo: 'complete') // Filter by user ID
            .get();

        // Add the retrieved documents to the bookings list

        complete.addAll(querySnapshot.docs);

        isloading.value = false;
      } else {
        print("Error: User is not signed in");
      }
    } catch (e) {
      print("Error fetching bookings: $e");
    }
  }

  Future<void> deleteBooking(String bookingId, List<String> hospitalIDs) async {
    try {
      for (String hospitalID in hospitalIDs) {
        DocumentReference bookingDocRef = FirebaseFirestore.instance
            .collection('hospitals')
            .doc(hospitalID)
            .collection('booking')
            .doc(bookingId);

        // Check if the booking document exists before attempting to delete
        DocumentSnapshot bookingSnapshot = await bookingDocRef.get();
        if (bookingSnapshot.exists) {
          // Delete the booking document
          await bookingDocRef.update({'status': 'deleted'});
          print("Booking deleted successfully from hospital: $hospitalID");
          // Update the cancellations list
          getCancel(hospitalID);
        } else {
          print(
              "Booking with ID $bookingId not found in hospital: $hospitalID");
        }
      }
    } catch (e) {
      print("Error deleting booking: $e");
    }
  }

  RxList time = [].obs;

  RxString selectedTime = RxString('');

  void setSelectedTime(String timee) {
    selectedTime.value = timee;
  }

  @override
  @override
  void onInit() {
    updateWeekdays(); // Update weekdays list
    // Set selected day for each hospital
    setSelectedDay("hospital1");
    setSelectedDay("hospital2");
    setSelectedDay("hospital3");
    setSelectedDay("hospital4");

    // Fetch bookings and cancellations for each hospital
    getBooking("hospital1");
    getBooking("hospital2");
    getBooking("hospital3");
    getBooking("hospital4");

    getCancel("hospital1");
    getCancel("hospital2");
    getCancel("hospital3");
    getCancel("hospital4");

    getComplete("hospital1");
    getComplete("hospital2");
    getComplete("hospital3");
    getComplete("hospital4");

    super.onInit();
  }
}
