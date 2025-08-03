// ignore_for_file: deprecated_member_use

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackOrderController extends GetxController {
  Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
  Rx<LatLng> currentLocation = const LatLng(37.7749, -122.4194).obs;
  Rx<LatLng> orderLocation = const LatLng(37.7858, -122.4064).obs;
  Rx<LatLng> destination = const LatLng(37.7928, -122.3964).obs;

  RxList<Map<String, dynamic>> orderSteps = <Map<String, dynamic>>[
    {
      "status": "Packing",
      "address": "2336 Jack Warren Rd, Delta Junction, Alaska",
      "isCompleted": true
    },
    {
      "status": "Picked",
      "address": "2417 Tongass Ave 111, Ketchikan, Alaska",
      "isCompleted": true
    },
    {
      "status": "In Transit",
      "address": "16 Rr 2, Ketchikan, Alaska",
      "isCompleted": true
    },
    {
      "status": "Delivered",
      "address": "16 Rr 2, Ketchikan, Alaska",
      "isCompleted": false
    },
  ].obs;

  @override
  void onInit() {
    super.onInit();
    _getUserLocation();
  }

  Future<void> _getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error("Location services are disabled.");
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error("Location permissions are denied.");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          "Location permissions are permanently denied. Please enable them in settings.");
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    currentLocation.value = LatLng(position.latitude, position.longitude);
  }

  void onMapCreated(GoogleMapController controller) {
    mapController.value = controller;
  }

  Set<Marker> getMarkers() {
    return {
      Marker(
        markerId: const MarkerId("currentLocation"),
        position: currentLocation.value,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        infoWindow: const InfoWindow(title: "You"),
      ),
      Marker(
        markerId: const MarkerId("orderLocation"),
        position: orderLocation.value,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRose),
        infoWindow: const InfoWindow(title: "Your Order"),
      ),
      Marker(
        markerId: const MarkerId("destination"),
        position: destination.value,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: const InfoWindow(title: "Destination"),
      ),
    };
  }
}
