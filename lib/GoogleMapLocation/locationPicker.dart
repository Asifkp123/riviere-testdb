import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../Constants/myColors.dart';
import 'map_utils.dart';

class DetailedMapScreen extends StatefulWidget {
  final Function(LatLng location, String address, String streetName)? onLocationPicked;
  final LatLng? initialLocation;
  final String? initialAddress;

  const DetailedMapScreen({
    Key? key,
    this.onLocationPicked,
    this.initialLocation,
    this.initialAddress,
  }) : super(key: key);

  @override
  State<DetailedMapScreen> createState() => _DetailedMapScreenState();
}

class _DetailedMapScreenState extends State<DetailedMapScreen> {
  GoogleMapController? _mapController;
  final TextEditingController _searchController = TextEditingController();
  LatLng? _selectedLocation;
  String _address = '';
  String streetName = '';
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
      _markers = {
        Marker(
          markerId: const MarkerId('selected_location'),
          position: widget.initialLocation!,
          draggable: true,
          onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
          infoWindow: InfoWindow(
            title: 'Selected Location',
            snippet: widget.initialAddress ?? '${widget.initialLocation!.latitude}, ${widget.initialLocation!.longitude}',
          ),
        ),
      };
      if (widget.initialAddress != null && widget.initialAddress!.isNotEmpty) {
        _address = widget.initialAddress!;
        _searchController.text = widget.initialAddress!;
      }
    }
    _initializeLocation();
  }

  Future<void> _initializeLocation() async {
    final bool hasValidInitialLocation = widget.initialLocation != null &&
        (widget.initialLocation!.latitude.abs() > 0.0001 || widget.initialLocation!.longitude.abs() > 0.0001);
    final bool hasInitialAddress = widget.initialAddress != null && widget.initialAddress!.trim().isNotEmpty;

    if (hasValidInitialLocation) {
      await _updateSelectedLocation(widget.initialLocation!);
    } else if (hasInitialAddress) {
      final target = widget.initialAddress!.trim();
      final isMapUrl = isGoogleMapsUrl(target) || parseLatLngFromUrlOrText(target) != null;
      if (isMapUrl) {
        await _extractLocationFromUrl(target);
      } else {
        await _searchLocation(target);
      }
    } else {
      await _getCurrentLocation();
    }
  }

  Future<void> _extractLocationFromUrl(String urlString) async {
    debugPrint("🗺️ _extractLocationFromUrl: $urlString");
    if (!mounted) return;
    setState(() => _isLoading = true);

    try {
      final LatLng? extractedLatLng = await resolveGoogleMapsCoordinates(urlString);
      if (!mounted) return;

      if (extractedLatLng != null) {
        debugPrint("✅ Successfully extracted LatLng: $extractedLatLng");
        await _updateSelectedLocation(extractedLatLng);
      } else if (widget.initialLocation != null &&
          (widget.initialLocation!.latitude.abs() > 0.0001 || widget.initialLocation!.longitude.abs() > 0.0001)) {
        debugPrint("⚠️ Extraction returned null, falling back to initialLocation: ${widget.initialLocation}");
        await _updateSelectedLocation(widget.initialLocation!);
      } else {
        debugPrint("⚠️ Extraction returned null, getting device location...");
        await _getCurrentLocation();
      }
    } catch (e) {
      if (!mounted) return;
      debugPrint("Error in _extractLocationFromUrl: $e");
      if (widget.initialLocation != null &&
          (widget.initialLocation!.latitude.abs() > 0.0001 || widget.initialLocation!.longitude.abs() > 0.0001)) {
        await _updateSelectedLocation(widget.initialLocation!);
      } else {
        await _getCurrentLocation();
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
          if (_selectedLocation == null) {
            const fallback = LatLng(25.2048, 55.2708);
            _selectedLocation = fallback;
            _markers = {
              Marker(
                markerId: const MarkerId('selected_location'),
                position: fallback,
                draggable: true,
                onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
                infoWindow: const InfoWindow(title: 'Selected Location'),
              ),
            };
            _mapController?.moveCamera(CameraUpdate.newLatLngZoom(fallback, 12));
            _showSnackBar('Could not extract coordinates from link. Please tap on map to pick location.', context);
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _mapController?.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (!mounted) return;
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (!mounted) return;
        if (permission == LocationPermission.denied) {
          _showSnackBar('Location permissions are denied', context);
          _ensureFallbackLocation();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnackBar('Location permissions are permanently denied', context);
        _ensureFallbackLocation();
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(accuracy: LocationAccuracy.high),
        desiredAccuracy: LocationAccuracy.high,
      );
      if (!mounted) return;

      final LatLng location = LatLng(position.latitude, position.longitude);
      _updateSelectedLocation(location);
    } catch (e) {
      if (!mounted) return;
      _showSnackBar('Error getting location: $e', context);
      _ensureFallbackLocation();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _ensureFallbackLocation() {
    if (!mounted) return;
    if (_selectedLocation == null) {
      const fallback = LatLng(25.2048, 55.2708);
      _selectedLocation = fallback;
      _markers = {
        Marker(
          markerId: const MarkerId('selected_location'),
          position: fallback,
          draggable: true,
          onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
          infoWindow: const InfoWindow(title: 'Selected Location'),
        ),
      };
      if (mounted) setState(() {});
      _mapController?.moveCamera(CameraUpdate.newLatLngZoom(fallback, 12));
    }
  }

  Future<void> _updateSelectedLocation(LatLng location) async {
    if (!mounted) return;
    _selectedLocation = location;
    _markers = {
      Marker(
        markerId: const MarkerId('selected_location'),
        position: location,
        draggable: true,
        onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
        infoWindow: InfoWindow(title: 'Selected Location', snippet: _address.isNotEmpty ? _address : '${location.latitude}, ${location.longitude}'),
      ),
    };
    if (mounted) setState(() {});
    _mapController?.moveCamera(CameraUpdate.newLatLngZoom(location, 15));

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );
      if (!mounted) return;

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        _address = [
          if (place.subLocality?.isNotEmpty ?? false) place.subLocality,
          if (place.locality?.isNotEmpty ?? false) place.locality,
          if (place.postalCode?.isNotEmpty ?? false) place.postalCode,
          if (place.country?.isNotEmpty ?? false) place.country,
        ].where((e) => e != null).join(', ');
        streetName = place.subLocality?.isNotEmpty == true ? place.subLocality! : place.locality ?? '';

        _markers = {
          Marker(
            markerId: const MarkerId('selected_location'),
            position: location,
            draggable: true,
            onDragEnd: (newPosition) => _updateSelectedLocation(newPosition),
            infoWindow: InfoWindow(title: 'Selected Location', snippet: _address),
          ),
        };
        if (mounted) setState(() {});
      }
    } catch (e) {
      debugPrint("Reverse geocoding error: $e");
    }
  }

  Future<void> _searchLocation(String query) async {
    if (query.isEmpty) return;
    if (!mounted) return;

    setState(() => _isLoading = true);
    try {
      List<Location> locations = await locationFromAddress(query);
      if (!mounted) return;
      if (locations.isNotEmpty) {
        final location = LatLng(
          locations.first.latitude,
          locations.first.longitude,
        );
        _updateSelectedLocation(location);
        // Use moveCamera instead of animateCamera for better performance (no animation)
        _mapController?.moveCamera(CameraUpdate.newLatLngZoom(location, 15));
      }
    } catch (e) {
      if (mounted) {
        _showSnackBar('Error searching location: $e', context);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message,BuildContext context) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _showConfirmationDialog() async {
    if (_selectedLocation == null) {
      _showSnackBar('Please select a location first',context);
      return;
    }

    showDialog(
      context: context,
      builder: (BuildContext context56) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: SafeArea(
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
                            Navigator.pop(context);
                            widget.onLocationPicked?.call(_selectedLocation!, _address,streetName);
                            _showSnackBar('Location picked successfully',context);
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
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: _selectedLocation != null
                  ? CameraPosition(target: _selectedLocation!, zoom: 15)
                  : _defaultPosition,
              onMapCreated: (controller) {
                _mapController = controller;
                if (_selectedLocation != null) {
                  _mapController?.moveCamera(CameraUpdate.newLatLngZoom(_selectedLocation!, 15));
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
                            IconButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              icon: const Icon(
                                Icons.arrow_back_ios,
                                size: 18,
                                color: Colors.black,
                              ),
                            ),
                            Expanded(
                              flex: 1,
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
                  height: 50,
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
                      backgroundColor: violet3F9D, // Primary button color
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
      ),
    );
  }
}
