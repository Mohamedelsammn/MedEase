// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationController extends GetxController {
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;
  var address = "".obs;
  var isLoading = false.obs;
  var isLocationPermissionDeniedOnce = false.obs;
 List<Placemark> placemarks=[];
  Future<bool> updatePosition() async {
    isLoading.value = true; // Set loading to true when updating position
    Position? position = await _determinePosition();

    if (position != null) {
     placemarks  =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        // Extract country from the Placemark and assign it to the address variablea
        address.value = "${place.country} ${place.street} ${place.locality}";
        

        print(
            place); // Optional: Print the entire Placemark object for debugging
        update(); // Trigger UI update
        isLoading.value =
            false; // Set loading to false when position update completes
        return true; // Location update successful
      } else {
        // Handle case where no placemark is available
        address.value = "Unknown";
        isLoading.value = false; // Set loading to false
        return false; // Location update failed
      }
    } else {
      // Handle case where position is null (location services disabled)
      address.value = "Location services disabled";
      isLoading.value = false; // Set loading to false
      return false; // Location update failed
    }
  }

  Future<Position?> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return null; // Location services are disabled
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Set the flag to true to indicate that location permissions are denied once
      isLocationPermissionDeniedOnce.value = true;

      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return null; // Location permissions are denied
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return null; // Location permissions are permanently denied
    }

    return await Geolocator.getCurrentPosition();
  }

  void openLocationSettings() {
    // Implement method to open location settings
  }

  checkLocationService() {
    // Implement method to check location service
  }
}
