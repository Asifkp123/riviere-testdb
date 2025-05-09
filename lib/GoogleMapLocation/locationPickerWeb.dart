import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../Constants/myColors.dart';

class DetailedMapWebScreen extends StatefulWidget {
  final Function(LatLng location, String address)? onLocationPicked;

  const DetailedMapWebScreen({
    Key? key,
    this.onLocationPicked,
  }) : super(key: key);

  @override
  State<DetailedMapWebScreen> createState() => _DetailedMapScreenState();
}

class _DetailedMapScreenState extends State<DetailedMapWebScreen> {
  GoogleMapController? _mapController;
  final TextEditingController _searchController = TextEditingController();
  LatLng? _selectedLocation;
  String _address = '';
  Set<Marker> _markers = {};
  bool _isLoading = false;
  bool _isMapDisposed = false;
  bool _isMapInitialized = false;

  static const CameraPosition _defaultPosition = CameraPosition(
    target: LatLng(0, 0),
    zoom: 2,
  );

  @override
  void initState() {
    super.initState();
    _initializeMap();
  }

  Future<void> _initializeMap() async {
    if (kIsWeb) {
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() {
          _isMapInitialized = true;
        });
        _getCurrentLocation();
      }
    } else {
      setState(() {
        _isMapInitialized = true;
      });
      _getCurrentLocation();
    }
  }

  @override
  void dispose() {
    _isMapDisposed = true;
    _mapController?.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    if (_isMapDisposed || !mounted || !_isMapInitialized) return;

    setState(() => _isLoading = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showSnackBar('Location permissions are denied', context);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnackBar('Location permissions are permanently denied', context);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );

      final LatLng location = LatLng(position.latitude, position.longitude);
      await _updateSelectedLocation(location);
      await _animateCamera(location, 15);
      debugPrint('Set device location: $location (Platform: ${kIsWeb ? "Web" : "Mobile"})');
    } catch (e) {
      debugPrint('Error in _getCurrentLocation: $e');
      _showSnackBar('Error getting location: $e', context);

      const defaultLocation = LatLng(11.0526464, 76.0741888);
      await _updateSelectedLocation(defaultLocation);
      await _animateCamera(defaultLocation, 15);
      debugPrint('Falling back to default location: $defaultLocation');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _animateCamera(LatLng location, double zoom) async {
    if (_isMapDisposed || _mapController == null || !mounted || !_isMapInitialized) {
      debugPrint('Cannot animate camera: map disposed or controller not ready');
      return;
    }
    try {
      await _mapController!.animateCamera(CameraUpdate.newLatLngZoom(location, zoom));
      debugPrint('Camera animated to $location with zoom $zoom');
    } catch (e) {
      debugPrint('Error animating camera: $e');
    }
  }

  Future<void> _updateSelectedLocation(LatLng location) async {
    if (_isMapDisposed || !mounted) return;

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        _address = [
          if (place.subLocality?.isNotEmpty ?? false) place.subLocality,
          if (place.locality?.isNotEmpty ?? false) place.locality,
          if (place.postalCode?.isNotEmpty ?? false) place.postalCode,
          if (place.country?.isNotEmpty ?? false) place.country,
        ].where((e) => e != null).join(', ');
      } else {
        _address = 'Unknown address';
      }

      if (mounted) {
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
      }
    } catch (e) {
      debugPrint('Error updating selected location: $e');
      _address = 'Error retrieving address';
    }
  }

  Future<LatLng?> _manualGeocode(String query) async {
    try {
      const apiKey = 'AIzaSyDt5IYoohBMbd1acA5cv5Qd7kMQSTSREM4';
      final url =
          'https://maps.googleapis.com/maps/api/geocode/json?address=${Uri.encodeComponent(query)}&key=$apiKey';
      debugPrint('Making manual geocoding request: $url');
      final response = await http.get(Uri.parse(url));
      debugPrint('Geocoding response status: ${response.statusCode}');
      debugPrint('Geocoding response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'OK' && data['results'].isNotEmpty) {
          final location = data['results'][0]['geometry']['location'];
          debugPrint('Geocoding successful: Lat: ${location['lat']}, Lng: ${location['lng']}');
          return LatLng(location['lat'], location['lng']);
        } else {
          debugPrint('Geocoding API error: ${data['status']} - ${data['error_message']}');
          return null;
        }
      } else {
        debugPrint('Geocoding request failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugPrint('Error in manual geocoding: $e');
      return null;
    }
  }

  Future<LatLng?> _nominatimGeocode(String query) async {
    try {
      final url = 'https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(query)}&format=json';
      debugPrint('Making Nominatim geocoding request: $url');
      final response = await http.get(
        Uri.parse(url),
        headers: {'User-Agent': 'YourAppName/1.0'}, // Nominatim requires a User-Agent
      );
      debugPrint('Nominatim response status: ${response.statusCode}');
      debugPrint('Nominatim response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data.isNotEmpty) {
          final lat = double.parse(data[0]['lat']);
          final lon = double.parse(data[0]['lon']);
          debugPrint('Nominatim geocoding successful: Lat: $lat, Lng: $lon');
          return LatLng(lat, lon);
        } else {
          debugPrint('Nominatim geocoding failed: No results found');
          return null;
        }
      } else {
        debugPrint('Nominatim request failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugPrint('Error in Nominatim geocoding: $e');
      return null;
    }
  }

  Future<void> _searchLocation(String query) async {
    if (query.isEmpty || _isMapDisposed || !mounted || !_isMapInitialized) {
      debugPrint('Search aborted: empty query, map disposed, or not initialized');
      _showSnackBar('Please enter a valid search query', context);
      return;
    }

    setState(() => _isLoading = true);
    try {
      debugPrint('Searching for location: $query');
      LatLng? location;

      if (kIsWeb) {
        // Refine the query for web
        String refinedQuery = query;
        if (!query.toLowerCase().contains('india')) {
          refinedQuery = '$query, Kerala, India'; // More specific context
        }
        debugPrint('Refined query for web: $refinedQuery');

        // Try Google Geocoding API first
        location = await _manualGeocode(refinedQuery);

        // Fallback to Nominatim if Google Geocoding fails
        if (location == null) {
          debugPrint('Google Geocoding failed, falling back to Nominatim');
          location = await _nominatimGeocode(refinedQuery);
        }
      } else {
        // On mobile, use the geocoding package directly
        List<Location> locations = await locationFromAddress(query);
        debugPrint('Mobile geocoding result: $locations');
        if (locations.isNotEmpty) {
          location = LatLng(
            locations.first.latitude,
            locations.first.longitude,
          );
          debugPrint('Location found on mobile: $location');
        } else {
          debugPrint('No locations found on mobile for query: $query');
        }
      }

      if (location != null) {
        await _updateSelectedLocation(location);
        await _animateCamera(location, 15);
        debugPrint('Location set successfully: $location');
      } else {
        debugPrint('No locations found for query: $query');
        _showSnackBar('No locations found for "$query". Try a more specific query.', context);
      }
    } catch (e) {
      debugPrint('Error searching location: $e');
      _showSnackBar('Error searching location: $e', context);
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showSnackBar(String message, BuildContext context) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _showConfirmationDialog() async {
    if (_selectedLocation == null || !mounted) {
      _showSnackBar('Please select a location first', context);
      return;
    }

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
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
                            side: const BorderSide(color: violet3F9D),
                          ),
                        ),
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: violet3F9D,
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
                          Navigator.pop(dialogContext);
                          widget.onLocationPicked?.call(_selectedLocation!, _address);
                          _showSnackBar('Location picked successfully', context);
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
          _isMapInitialized
              ? GoogleMap(
            initialCameraPosition: _defaultPosition,
            onMapCreated: (controller) {
              if (!_isMapDisposed) {
                _mapController = controller;
                debugPrint('Map controller initialized');
                if (_selectedLocation != null) {
                  _animateCamera(_selectedLocation!, 15);
                }
              }
            },
            markers: _markers,
            onTap: _updateSelectedLocation,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: true,
            mapToolbarEnabled: true,
            compassEnabled: true,
          )
              : const Center(
            child: CircularProgressIndicator(),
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
                            onPressed: (){
                              print("hreereerer");
                              _searchLocation(_searchController.text);
                            }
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
              bottom: 100,
              left: 30,
              right: 50,
              child: Container(
                height: 50,
                decoration: BoxDecoration(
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
                    backgroundColor: violet3F9D,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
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
              child: const Icon(Icons.my_location, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}