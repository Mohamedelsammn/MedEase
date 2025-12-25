// ignore_for_file: avoid_print, unnecessary_null_comparison, avoid_function_literals_in_foreach_calls

import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:medease/model/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class PharmacyController extends GetxController {
  RxList<CartItem> cartItems = <CartItem>[].obs;
  RxList pharmacyList = <QueryDocumentSnapshot>[].obs;

  void getProductes() async {
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection("pharmacy ").get();

      pharmacyList.addAll(querySnapshot.docs);
    } catch (e) {
      print("$e Error: to get products ");
    }
  }

  var productMap = {}.obs;
  var searchList = [].obs;
   var isLoading = false.obs;
  TextEditingController searchcontroller = TextEditingController();
  
  Future<bool> checkout(String buildingNo, String apt, String floor,
      double latitude, double longitude) async {
        isLoading.value = true;
    final user = FirebaseAuth.instance.currentUser;
    final userId = user?.uid;
    final userName = user?.displayName;

    if (userId != null && userName != null) {
      CollectionReference ordersCollection =
          FirebaseFirestore.instance.collection('orders');
      CollectionReference deliverymenCollection =
          FirebaseFirestore.instance.collection('deliverymen');
      CollectionReference usersCollection =
          FirebaseFirestore.instance.collection('users');

      DocumentSnapshot userDoc = await usersCollection.doc(userId).get();
      String? userPhoneNumber = userDoc['phoneNumber'];

      // Create the order data
      Map<String, dynamic> orderData = {
        'userId': userId,
        'userName': userName,
        'userPhoneNumber': userPhoneNumber,
        'timestamp': FieldValue.serverTimestamp(),
        'items': [],
        'state': 'Ongoing',
        'BuildingNo': buildingNo,
        'aptno': apt,
        "floor": floor,
        'latitude_longitude': GeoPoint(latitude, longitude),
      };

      bool canCheckout = true;

      // Loop through each product in the cart
      for (var cartItem in productMap.keys) {
        int quantityToAdd = productMap[cartItem];
        int updatedQuantity = cartItem.quantity - quantityToAdd;

        if (updatedQuantity < 0) {
          print('Error: Insufficient stock for ${cartItem.name}');
          Get.snackbar("Error",
              "Insufficient stock for ${cartItem.name}, max available: ${cartItem.quantity}");
          canCheckout = false;
          break;
        }

        // Update the quantity in Firestore
        await FirebaseFirestore.instance
            .collection("pharmacy ")
            .doc(cartItem.id)
            .update({'quantity': updatedQuantity});

        // Add the product to the order
        orderData['items'].add({
          'name': cartItem.name,
          'img': cartItem.img,
          'price': cartItem.price,
          'capacity': cartItem.capacty,
          'quantity': quantityToAdd,
        });
      }

      if (canCheckout) {
        // Proceed with the checkout only if canCheckout is true
        orderData['subtotal'] = productSubtotal; // Add subtotal to order data
        orderData['total'] = total; // Add total to order data

        // Add the order to the orders collection
        DocumentReference orderRef = await ordersCollection.add(orderData);
        // Set the orderId attribute to the document ID
        await orderRef.update({'orderId': orderRef.id});

        // Increment the order count for the assigned deliveryman and assign the order to a deliveryman
        QuerySnapshot deliverymenSnapshot = await deliverymenCollection.get();
        DocumentSnapshot? selectedDeliveryman;
        for (var deliverymanDoc in deliverymenSnapshot.docs) {
          if (deliverymanDoc.exists) {
            Map<String, dynamic>? data =
                deliverymanDoc.data() as Map<String, dynamic>?;

            int orderCount = data?['orderCount'] ?? 0;

            if (orderCount < 2) {
              selectedDeliveryman = deliverymanDoc;
              // Update the deliveryman document
              await deliverymanDoc.reference
                  .update({'orderCount': orderCount + 1});
              // break; // Exit the loop if an available deliveryman is found
            }
          }
        }

        // If no available deliveryman with fewer than 5 orders found, assign to the next available deliveryman
        if (selectedDeliveryman == null) {
          selectedDeliveryman = deliverymenSnapshot.docs.first;
          await selectedDeliveryman.reference.update({'orderCount': 1});
        }

        // Add the order to the selected deliveryman's orders subcollection
        await selectedDeliveryman.reference
            .collection('orders')
            .doc(orderRef.id)
            .set({
          'orderId': orderRef.id,
          'timestamp': FieldValue.serverTimestamp(),
        });

        clearAllProduct();
        saveCart();
        // Clear the product map after making an order
        if (ongoingList.isEmpty) {
          canCancelOrder.value = true;
          cancelTimerIfNotCancelled(); // Cancel the previous timer if any
          startCancelTimerIfRequired(); // Start the timer for the new order
        }
    isLoading.value = false;
        return true; // Return true if checkout was successful
      } else {
            isLoading.value = false;
        return false; // Return false if checkout failed
      }
    } else {
      print('Error: User information not available');
          isLoading.value = false;
      return false; // Return false if user information is not available
    }
  }

  void addtocart(List<dynamic> medicines) {
    // Loop through each medicine in the prescription
    for (var medicine in medicines) {
      // Check if the medicine exists in the pharmacy list
      var matchingMedicine = pharmacyList.firstWhere(
        (pharmacyMedicine) => pharmacyMedicine.id == medicine['medicineId'],
        // orElse: () => null,
      );

      if (matchingMedicine != null) {
        // Create a CartItem object from the matching medicine
        CartItem cartItem = CartItem(
          id: matchingMedicine.id,
          name: matchingMedicine['name'],
          img: matchingMedicine['img'],
          price: matchingMedicine['price'],
          capacty: matchingMedicine['capacity'], // Corrected field name
          quantity: 1, // Default quantity is 1
        );

        // Add the cartItem to the cart
        addproducttoCart(cartItem);
        saveCart();
      }
    }
  }

  void addproducttoCart(CartItem cartItem) {
    if (ongoingList.isNotEmpty) {
      // Check if there are ongoing orders
      // If there are ongoing orders, prevent adding products to the cart
      return;
    }
    if (productMap.containsKey(cartItem)) {
      productMap[cartItem] += 1;
    } else {
      productMap[cartItem] = 1;

      print(productMap.entries
          .map((e) => e.key.price * e.value)
          .toList()
          .reduce((value, element) => value + element)
          .toStringAsFixed(2));
    }
    saveCart();
  }

  get productSubtotal =>
      productMap.entries.map((e) => e.key.price * e.value).toList();
  get total => productMap.entries
      .map((e) => e.key.price * e.value)
      .toList()
      .reduce((value, element) => value + element);

  void removeProductFormCart(CartItem cartItems) {
    if (productMap.containsKey(cartItems) && productMap[cartItems] == 1) {
      productMap.removeWhere((key, value) => key == cartItems);
    } else {
      productMap[cartItems] -= 1;
    }
    saveCart();
  }

  void removeIteme(CartItem cartItems) {
    productMap.removeWhere((key, value) => key == cartItems);
    saveCart();
  }

  void clearAllProduct() {
    productMap.clear();
  }

  int quantity() {
    if (productMap.isEmpty) {
      return 0;
    } else {
      return productMap.entries
          .map((e) => e.value)
          .toList()
          .reduce((value, element) => value + element);
    }
  }

  //search logic
  void addSearchToList(String searchName) {
    searchList.value = pharmacyList
        .where((search) =>
            search["name"].toLowerCase().contains(searchName.toLowerCase()))
        .toList();
    update();
  }

  void clearSearch() {
    searchcontroller.clear();
    addSearchToList("");
  }

  //timer
  Timer? cancelTimer;
  RxBool canCancelOrder = true.obs;
  void startCancelTimerIfRequired() {
    // Check if there are ongoing orders and if the timer is not already running
    if (ongoingList.isNotEmpty && canCancelOrder.isTrue) {
      // Start the timer only if it's not already running
      if (cancelTimer == null || !cancelTimer!.isActive) {
        startCancelTimer();
      }
    }
  }

  void startCancelTimer() async {
    // Retrieve the previous timer state from GetStorage
    final box = GetStorage();
    final bool? timerActive = box.read('cancelTimer');

    // If timer was active, start it again
    if (timerActive != null && timerActive) {
      startTimerFromGetStorage();
    } else {
      // If timer was not active, start a new one
      const cancelDuration = Duration(minutes: 3);
      if (cancelTimer == null || !cancelTimer!.isActive) {
        // Only start a new timer if one is not already active
        cancelTimer = Timer(cancelDuration, () {
          canCancelOrder.value = false;
          update();
        });
        // Save the timer state when starting a new timer
        saveTimerState();
      }
    }
  }

  // Start the cancel timer from GetStorage
  void startTimerFromGetStorage() {
    final box = GetStorage();
    final int? startTime = box.read('cancelTimerStartTime');

    if (startTime != null) {
      final int currentTime = DateTime.now().millisecondsSinceEpoch;
      final int elapsedTime = currentTime - startTime;
      const int timerDuration = 300 * 1000; // 10 seconds in milliseconds

      // Calculate the remaining time for the timer
      final int remainingTime = timerDuration - elapsedTime;

      if (remainingTime > 0) {
        cancelTimer = Timer(Duration(milliseconds: remainingTime), () {
          canCancelOrder.value = false;
          update();
        });
      } else {
        // If the remaining time is negative, cancel the timer
        canCancelOrder.value = false;
        update();
      }
    }
  }

  // Save the cancel timer state in GetStorage
  void saveTimerState() {
    final box = GetStorage();
    final bool timerActive = canCancelOrder.value;

    if (timerActive) {
      // If the timer is active, save the start time
      final int startTime = DateTime.now().millisecondsSinceEpoch;
      box.write('cancelTimerStartTime', startTime);
      box.write('cancelTimer', true);
    } else {
      // If the timer is not active, clear the saved state
      box.remove('cancelTimerStartTime');
      box.remove('cancelTimer');
    }
  }

  // Cancel the timer if not cancelled
  void cancelTimerIfNotCancelled() {
    cancelTimer?.cancel();
    // Save the timer state when cancelling
    saveTimerState();
  }

  @override
  void onInit() {
    clearAllProduct();
    getHistory();
    getProductes();
    getOngoing();
    quantity();
    loadCart();
    super.onInit();
  }

  var ongoingList = [].obs;
  var historyList = [].obs;

  void getHistory() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection("orders")
            .where('userId', isEqualTo: user.uid)
            .where("state", whereIn: ["Canceled", "Delivered"])
            // .where("state", isEqualTo: "done")
            .get();

        historyList.assignAll(querySnapshot.docs);
      }
    } catch (e) {
      print("$e Error: to get products");
    }
  }

  void getOngoing() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection("orders")
            .where('userId', isEqualTo: user.uid)
            .where("state", isEqualTo: "Ongoing")
            .get();

        ongoingList.assignAll(querySnapshot.docs);
      }
    } catch (e) {
      print("$e Error: to get products");
    }
  }

  //save the productMap to shared preferences
  Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = productMap.map((key, value) {
      return MapEntry(jsonEncode(key.toMap()), value);
    });
    await prefs.setString('cart', jsonEncode(cartData));
  }

  //load the productMap from shared preferences
  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString('cart');
    if (cartJson != null) {
      Map<String, dynamic> cartData = jsonDecode(cartJson);
      cartData.forEach((key, value) {
        productMap[CartItem.fromMap(jsonDecode(key))] = value;
      });
    }
    update();
  }

  Future<void> markOrderAsDone(DocumentSnapshot orderDoc) async {
    try {
      await orderDoc.reference.update({'state': 'Delivered'});
      // Update the local list to reflect the change in state
      getOngoing();
      getHistory();
      // Trigger an update of the UI
      update();
    } catch (e) {
      print("$e Error: to mark order as done");
    }
  }

  Future<void> markOrderAsCancel(DocumentSnapshot orderDoc) async {
    try {
      await orderDoc.reference.update({'state': 'Canceled'});
      // Update the local list to reflect the change in state
      getOngoing();
      getHistory();
      // Trigger an update of the UI
      update();
    } catch (e) {
      print("$e Error: to mark order as done");
    }
  }
}
