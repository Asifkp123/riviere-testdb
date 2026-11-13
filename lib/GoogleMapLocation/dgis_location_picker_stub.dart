import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;
import 'locationPicker.dart';

class DgisDetailedMapScreen extends StatelessWidget {
  final Function(LatLng location, String address, String streetName)? onLocationPicked;
  final LatLng? initialLocation;
  final String? initialAddress;

  const DgisDetailedMapScreen({
    super.key,
    this.onLocationPicked,
    this.initialLocation,
    this.initialAddress,
  });

  @override
  Widget build(BuildContext context) {
    // 2GIS native mobile SDK (dgis_mobile_sdk_map) uses dart:ffi and is only available on Android & iOS.
    // On Web platforms, fall back gracefully to Google Maps.
    return DetailedMapScreen(
      initialLocation: initialLocation,
      initialAddress: initialAddress,
      onLocationPicked: onLocationPicked,
    );
  }
}

