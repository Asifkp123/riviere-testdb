import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../../../../Constants/myColors.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';


class DetailedMapScreenSalesManager extends StatefulWidget {
  final Function(LatLng location, String address)? onLocationPicked;
  final LatLng? initialLocation;
  final String? initialAddress;

  const DetailedMapScreenSalesManager({
    Key? key,
    this.onLocationPicked,
    this.initialLocation,
    this.initialAddress,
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
    target: LatLng(25.2048, 55.2708),
    zoom: 12,
  );

  @override
  void initState() {
    super.initState();
    if (widget.initialLocation != null &&
        (widget.initialLocation!.latitude.abs() > 0.0001 || widget.initialLocation!.longitude.abs() > 0.0001)) {
      _selectedLocation = widget.initialLocation;
      _address = (widget.initialAddress != null && widget.initialAddress!.trim().isNotEmpty)
          ? widget.initialAddress!.trim()
          : '${widget.initialLocation!.latitude.toStringAsFixed(6)}, ${widget.initialLocation!.longitude.toStringAsFixed(6)}';
      _markers = {
        Marker(
          markerId: const MarkerId('selected_location'),
          position: widget.initialLocation!,
          draggable: true,
          onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
          infoWindow: InfoWindow(title: 'Selected Location', snippet: _address),
        ),
      };
    } else if (widget.initialAddress != null && widget.initialAddress!.trim().isNotEmpty) {
      _address = widget.initialAddress!.trim();
      final directCoords = parseLatLngFromUrlOrText(_address);
      if (directCoords != null) {
        _selectedLocation = directCoords;
        _markers = {
          Marker(
            markerId: const MarkerId('selected_location'),
            position: directCoords,
            draggable: true,
            onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
            infoWindow: InfoWindow(title: 'Selected Location', snippet: _address),
          ),
        };
      }
    }
    if (_address.isNotEmpty && !isGoogleMapsUrl(_address)) {
      _searchController.text = _address;
    }
    _initMapLocation();
  }

  Future<void> _initMapLocation() async {
    final bool hasValidInitialLocation = _selectedLocation != null &&
        (_selectedLocation!.latitude.abs() > 0.0001 || _selectedLocation!.longitude.abs() > 0.0001);
    final bool hasInitialAddress = widget.initialAddress != null && widget.initialAddress!.trim().isNotEmpty;

    if (hasValidInitialLocation) {
      _mapControllerSalesManager?.animateCamera(CameraUpdate.newLatLngZoom(_selectedLocation!, 16));
    } else if (hasInitialAddress) {
      final text = widget.initialAddress!.trim();
      final isMapUrl = isGoogleMapsUrl(text) || parseLatLngFromUrlOrText(text) != null;
      if (isMapUrl) {
        if (mounted) setState(() => _isLoading = true);
        try {
          final latLng = await resolveGoogleMapsCoordinates(text);
          if (latLng != null) {
            _selectedLocation = latLng;
            _markers = {
              Marker(
                markerId: const MarkerId('selected_location'),
                position: latLng,
                draggable: true,
                onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
                infoWindow: InfoWindow(title: 'Selected Location', snippet: _address.isNotEmpty ? _address : 'Selected Location'),
              ),
            };
            if (mounted) setState(() {});
            _mapControllerSalesManager?.animateCamera(CameraUpdate.newLatLngZoom(latLng, 16));
          } else {
            debugPrint("⚠️ Extraction returned null for maps URL: $text, ensuring fallback");
            _ensureFallbackLocation();
          }
        } catch (e) {
          debugPrint("Error in _initMapLocation for maps URL: $e");
          _ensureFallbackLocation();
        } finally {
          if (mounted) {
            setState(() {
              _isLoading = false;
              _ensureFallbackLocation();
            });
          }
        }
      } else {
        await _searchLocation(text);
      }
    } else {
      _ensureFallbackLocation();
    }
  }

  void _ensureFallbackLocation() {
    if (_selectedLocation == null && mounted) {
      const fallback = LatLng(25.2048, 55.2708);
      _selectedLocation = fallback;
      _markers = {
        Marker(
          markerId: const MarkerId('selected_location'),
          position: fallback,
          draggable: true,
          onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
          infoWindow: InfoWindow(
            title: 'Selected Location',
            snippet: _address.isNotEmpty ? _address : 'Please pick or confirm location',
          ),
        ),
      };
      _mapControllerSalesManager?.moveCamera(CameraUpdate.newLatLngZoom(fallback, 12));
    }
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
          _ensureFallbackLocation();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnackBar('Location permissions are permanently denied');
        _ensureFallbackLocation();
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(accuracy: LocationAccuracy.bestForNavigation),
        desiredAccuracy: LocationAccuracy.bestForNavigation,
      );

      final LatLng location = LatLng(position.latitude, position.longitude);
      await _updateSelectedLocation(location);
      _mapControllerSalesManager?.animateCamera(CameraUpdate.newLatLngZoom(location, 15));
    } catch (e) {
      _showSnackBar('Error getting location');
      _ensureFallbackLocation();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _updateSelectedLocation(LatLng location) async {
    _selectedLocation = location;

    _markers = {
      Marker(
        markerId: const MarkerId('selected_location'),
        position: location,
        draggable: true,
        onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
        infoWindow: InfoWindow(title: 'Selected Location', snippet: _address.isNotEmpty ? _address : 'Selected Location'),
      ),
    };
    if (mounted) setState(() {});
    _mapControllerSalesManager?.animateCamera(CameraUpdate.newLatLngZoom(location, 16));

    String? resolvedName;

    // 1. Check registered building in BUILDINGS collection near coordinates
    try {
      final bQuery = await FirebaseFirestore.instance.collection('BUILDINGS').limit(100).get();
      double minDistance = double.infinity;
      for (var doc in bQuery.docs) {
        final bData = doc.data();
        double? bLat;
        double? bLng;
        if (bData['LATITUDE'] is num) bLat = (bData['LATITUDE'] as num).toDouble();
        else if (bData['LATITUDE'] is String) bLat = double.tryParse(bData['LATITUDE']);
        if (bData['LONGITUDE'] is num) bLng = (bData['LONGITUDE'] as num).toDouble();
        else if (bData['LONGITUDE'] is String) bLng = double.tryParse(bData['LONGITUDE']);

        if (bLat != null && bLng != null) {
          final latDiff = (bLat - location.latitude).abs();
          final lngDiff = (bLng - location.longitude).abs();
          if (latDiff < 0.003 && lngDiff < 0.003) {
            final dist = latDiff * latDiff + lngDiff * lngDiff;
            if (dist < minDistance) {
              minDistance = dist;
              resolvedName = bData['BUILDING_NAME']?.toString() ?? bData['BUILDING_LOCATION']?.toString() ?? bData['LOCATION']?.toString();
            }
          }
        }
      }
    } catch (e) {
      debugPrint('Error querying nearby registered building: $e');
    }

    // 2. If no registered building nearby, try placemark reverse geocoding
    if (resolvedName == null || resolvedName.trim().isEmpty) {
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          final parts = [
            if (place.name?.isNotEmpty ?? false) place.name,
            if ((place.street?.isNotEmpty ?? false) && place.street != place.name) place.street,
            if (place.subLocality?.isNotEmpty ?? false) place.subLocality,
            if (place.locality?.isNotEmpty ?? false) place.locality,
            if (place.administrativeArea?.isNotEmpty ?? false) place.administrativeArea,
          ].where((e) => e != null && e.trim().isNotEmpty && !RegExp(r'^-?\d+\.\d+$').hasMatch(e.trim())).toSet().toList();

          if (parts.isNotEmpty) {
            resolvedName = parts.join(', ');
          }
        }
      } catch (e) {
        debugPrint('Error getting placemark address: $e');
      }
    }

    // 3. Fallback to Nominatim if still no resolved name
    if (resolvedName == null || resolvedName.trim().isEmpty) {
      try {
        final url = 'https://nominatim.openstreetmap.org/reverse?format=json&lat=${location.latitude}&lon=${location.longitude}&zoom=18&addressdetails=1';
        final response = await http.get(Uri.parse(url), headers: {'User-Agent': 'RiviereApp/1.0'});
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          if (data['address'] is Map) {
            final addr = data['address'] as Map;
            final parts = [
              if (addr['building'] != null) addr['building'],
              if (addr['amenity'] != null) addr['amenity'],
              if (addr['road'] != null || addr['pedestrian'] != null) (addr['road'] ?? addr['pedestrian']),
              if (addr['suburb'] != null || addr['neighbourhood'] != null) (addr['suburb'] ?? addr['neighbourhood']),
              if (addr['city'] != null || addr['town'] != null || addr['village'] != null) (addr['city'] ?? addr['town'] ?? addr['village']),
            ].where((e) => e != null && e.toString().trim().isNotEmpty).map((e) => e.toString().trim()).toList();
            if (parts.isNotEmpty) {
              resolvedName = parts.toSet().join(', ');
            } else if (data['display_name'] != null) {
              resolvedName = data['display_name'].toString().trim();
            }
          }
        }
      } catch (e) {
        debugPrint('Error Nominatim reverse geocoding: $e');
      }
    }

    if (resolvedName != null && resolvedName.trim().isNotEmpty) {
      _address = resolvedName.trim();
    } else if (_address.isEmpty || RegExp(r'^-?\d+\.\d+,\s*-?\d+\.\d+$').hasMatch(_address.trim())) {
      _address = '${location.latitude.toStringAsFixed(6)}, ${location.longitude.toStringAsFixed(6)}';
    }
    if (_address.isNotEmpty && _address != 'Selected Location') {
      _searchController.text = _address;
    }

    if (!mounted) return;
    setState(() {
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
  }

  Future<void> _searchLocation(String query) async {
    if (query.isEmpty) {
      _ensureFallbackLocation();
      return;
    }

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
      } else {
        _ensureFallbackLocation();
      }
    } catch (e) {
      debugPrint('Error searching location: $e');
      _ensureFallbackLocation();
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
            initialCameraPosition: _selectedLocation != null
                ? CameraPosition(target: _selectedLocation!, zoom: 16)
                : _defaultPosition,
            onMapCreated: (controller) {
              _mapControllerSalesManager = controller;
              if (_selectedLocation != null) {
                _mapControllerSalesManager?.animateCamera(CameraUpdate.newLatLngZoom(_selectedLocation!, 16));
              }
            },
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
