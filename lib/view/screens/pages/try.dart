// ignore_for_file: use_key_in_widget_constructors

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
class Try extends StatefulWidget {
  final LatLng initialLocation; // Add initialLocation parameter

  const Try({Key? key, required this.initialLocation}) : super(key: key);

  @override
  State<Try> createState() => _TryState();
}

class _TryState extends State<Try> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  late LatLng _selectedLocation; // Initialize with provided initial location

  @override
  void initState() {
    super.initState();
    _selectedLocation = widget.initialLocation;
  }

  // Function to handle map tap event
  void _onMapTapped(LatLng latLng) {
    setState(() {
      _selectedLocation = latLng;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Location")),
      body: SizedBox(
        height: double.infinity,
        child: GoogleMap(
          mapType: MapType.normal,
          initialCameraPosition: CameraPosition(
            target: _selectedLocation,
            zoom: 14.4746,
          ),
          onMapCreated: (GoogleMapController controller) {
            _controller.complete(controller);
          },
          // Handle tap events on the map
          onTap: _onMapTapped,
          markers: {
            Marker(
              markerId: const MarkerId('selected-location'),
              position: _selectedLocation,
            ),
          },
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 40),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: FloatingActionButton(
            
            onPressed: () {
              // Pass the selected location back to the previous page
              Navigator.of(context).pop(_selectedLocation);
            },
            child: const Icon(Icons.check),
          ),
        ),
      ),
    );
  }
}
