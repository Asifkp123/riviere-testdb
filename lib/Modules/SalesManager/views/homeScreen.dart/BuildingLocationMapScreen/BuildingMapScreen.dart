import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

import '../../../../../Constants/myColors.dart';


class DetailedMapScreenSalesManager extends StatefulWidget {
  final Function(LatLng location, String address)? onLocationPicked;

  const DetailedMapScreenSalesManager({
    Key? key,
    this.onLocationPicked
  }) : super(key: key);

  @override
  State<DetailedMapScreenSalesManager> createState() => _DetailedMapScreenStateSalesManager();
}

class _DetailedMapScreenStateSalesManager extends State<DetailedMapScreenSalesManager> {
  GoogleMapController? _mapControllerSalesManager;
  final TextEditingController _searchController = TextEditingController();
  LatLng? _selectedLocation;
  String _address = '';
  Set<Marker> _markers = {};
  bool _isLoading = false;

  static const CameraPosition _defaultPosition = CameraPosition(
    target: LatLng(0, 0),
    zoom: 2,
  );

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _mapControllerSalesManager?.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showSnackBar('Location permissions are denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnackBar('Location permissions are permanently denied');
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(accuracy:LocationAccuracy.bestForNavigation),
        desiredAccuracy: LocationAccuracy.bestForNavigation,

      );

      final LatLng location = LatLng(position.latitude, position.longitude);
      await _updateSelectedLocation(location);
      _mapControllerSalesManager?.animateCamera(CameraUpdate.newLatLngZoom(location, 15));
    } catch (e) {
      // _showSnackBar('Error getting location: $e');
      _showSnackBar('Error getting location');
    } finally {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updateSelectedLocation(LatLng location) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        _address = [
          // if (place.street?.isNotEmpty ?? false) place.street,
          if (place.subLocality?.isNotEmpty ?? false) place.subLocality,
          if (place.locality?.isNotEmpty ?? false) place.locality,
          if (place.postalCode?.isNotEmpty ?? false) place.postalCode,
          if (place.country?.isNotEmpty ?? false) place.country,
        ].where((e) => e != null).join(', ');
      }

      if (!mounted) return;
      setState(() {
        _selectedLocation = location;
        _markers = {
          Marker(
            markerId: const MarkerId('selected_location'),
            position: location,
            draggable: true,
            onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
            infoWindow: InfoWindow(title: 'Selected Location', snippet: _address),
          ),
        };
      });
    } catch (e) {
      _showSnackBar('Error getting address: $e');
    }
  }

  Future<void> _searchLocation(String query) async {
    if (query.isEmpty) return;

    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isNotEmpty) {
        final location = LatLng(
          locations.first.latitude,
          locations.first.longitude,
        );
        await _updateSelectedLocation(location);
        _mapControllerSalesManager?.animateCamera(CameraUpdate.newLatLngZoom(location, 15));
      }
    } catch (e) {
      _showSnackBar('Error searching location: $e');
    } finally {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _showConfirmationDialog() async {
    if (_selectedLocation == null) {
      _showSnackBar('Please select a location first');
      return;
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        final dialogContext = context;
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        'Confirm Location',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.home, size: 20, color: Colors.grey),
                          const SizedBox(width: 10),
                          Text(
                            'Address',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _address,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const Divider(height: 20),
                      Row(
                        children: [
                          const Icon(Icons.gps_fixed, size: 20, color: Colors.grey),
                          const SizedBox(width: 10),
                          Text(
                            'Coordinates',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Lat: ${_selectedLocation!.latitude.toStringAsFixed(6)}\n'
                            'Lng: ${_selectedLocation!.longitude.toStringAsFixed(6)}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(
                              color: violet3F9D,
                            ),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color:violet3F9D,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          backgroundColor: violet3F9D,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          // Close dialog
                          Navigator.pop(dialogContext);
                          // Send selection back + close the map page
                          final pickedLocation = _selectedLocation!;
                          final pickedAddress = _address;
                          widget.onLocationPicked?.call(pickedLocation, pickedAddress);
                          // Pop the map screen safely AFTER dialog closes to avoid deactivated ancestor errors
                          Future.microtask(() {
                            if (!mounted) return;
                            Navigator.of(this.context).maybePop();
                          });
                        },
                        child: const Text(
                          'Confirm',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: _defaultPosition,
            onMapCreated: (controller) => _mapControllerSalesManager = controller,
            markers: _markers,
            onTap: _updateSelectedLocation,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: true,
            mapToolbarEnabled: true,
            compassEnabled: true,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Card(
                    elevation: 4,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              decoration: const InputDecoration(
                                hintText: 'Search location',
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 16),
                              ),
                              onSubmitted: _searchLocation,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.search),
                            onPressed: () => _searchLocation(_searchController.text),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_selectedLocation != null)
            Positioned(
              bottom: 16,
              left: 30,
              right: 50,
              child: Container(
                decoration: BoxDecoration(
                  // Add shadow behind the button
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _showConfirmationDialog,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // Primary button color
                    foregroundColor: Colors.white, // Text color
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0, // Remove default button elevation since we have custom shadow
                  ),
                  child: const Text(
                    'Pick This Location',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          if (_isLoading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
          Positioned(
            right: 16,
            bottom: _selectedLocation != null ? 120 : 16,
            child: FloatingActionButton(
              backgroundColor: violet3F9D,
              onPressed: _getCurrentLocation,
              child: const Icon(Icons.my_location,color: Colors.white,),
            ),
          ),
        ],
      ),
    );
  }
}
