import 'dart:convert';
import 'package:http/http.dart' as http;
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
    target: LatLng(0, 0),
    zoom: 2,
  );

  @override
  void initState() {
    super.initState();
    if (widget.initialLocation != null &&
        (widget.initialLocation!.latitude != 0 || widget.initialLocation!.longitude != 0)) {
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
    print("caalledded");
    final bool hasValidInitialLocation = widget.initialLocation != null &&
        (widget.initialLocation!.latitude != 0 || widget.initialLocation!.longitude != 0);
    final bool hasInitialAddress = widget.initialAddress != null && widget.initialAddress!.trim().isNotEmpty;

    if (hasValidInitialLocation) {
      await _updateSelectedLocation(widget.initialLocation!);
    } else if (hasInitialAddress) {
      final target = widget.initialAddress!.trim();
      final isMapUrl = target.contains("maps.app.goo.gl") ||
                       target.contains("goo.gl/maps") ||
                       target.contains("google.com/maps") ||
                       target.contains("maps.google.com");
      if (isMapUrl) {
        await _extractLocationFromUrl(target);
      } else {
        await _searchLocation(target);
      }
    } else {
      await _getCurrentLocation();
    }
  }

  LatLng? _parseLatLngFromUrlOrText(String text) {
    if (text.isEmpty) return null;
    final decoded = Uri.decodeFull(text).replaceAll('+', ' ');

    // 1. Check !3d<lat>!4d<lng> format (most common in Google Maps place URLs)
    final regExp3d4d = RegExp(r'!3d(-?\d+\.\d+)!4d(-?\d+\.\d+)');
    final match3d4d = regExp3d4d.firstMatch(text) ?? regExp3d4d.firstMatch(decoded);
    if (match3d4d != null) {
      final lat = double.tryParse(match3d4d.group(1) ?? '');
      final lng = double.tryParse(match3d4d.group(2) ?? '');
      if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
        debugPrint("✅ Matched !3d!4d pattern: lat=$lat, lng=$lng");
        return LatLng(lat, lng);
      }
    }

    // 2. Check @<lat>,<lng> format
    final regExpAt = RegExp(r'@(-?\d+\.\d+)\s*,\s*(-?\d+\.\d+)');
    final matchAt = regExpAt.firstMatch(text) ?? regExpAt.firstMatch(decoded);
    if (matchAt != null) {
      final lat = double.tryParse(matchAt.group(1) ?? '');
      final lng = double.tryParse(matchAt.group(2) ?? '');
      if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
        debugPrint("✅ Matched @lat,lng pattern: lat=$lat, lng=$lng");
        return LatLng(lat, lng);
      }
    }

    // 3. Check q=<lat>,<lng> or ll=<lat>,<lng> or center=<lat>,<lng>
    final regExpQuery = RegExp(r'(?:q|ll|center)=(-?\d+\.\d+)\s*,\s*(-?\d+\.\d+)');
    final matchQuery = regExpQuery.firstMatch(text) ?? regExpQuery.firstMatch(decoded);
    if (matchQuery != null) {
      final lat = double.tryParse(matchQuery.group(1) ?? '');
      final lng = double.tryParse(matchQuery.group(2) ?? '');
      if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
        debugPrint("✅ Matched query q=/ll= pattern: lat=$lat, lng=$lng");
        return LatLng(lat, lng);
      }
    }

    // 4. Standard comma-separated coordinates (lat, lng)
    final regExpComma = RegExp(r'(-?\d+\.\d+)\s*,\s*(-?\d+\.\d+)');
    final matchComma = regExpComma.firstMatch(text) ?? regExpComma.firstMatch(decoded);
    if (matchComma != null) {
      final lat = double.tryParse(matchComma.group(1) ?? '');
      final lng = double.tryParse(matchComma.group(2) ?? '');
      if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
        debugPrint("✅ Matched standard comma pattern: lat=$lat, lng=$lng");
        return LatLng(lat, lng);
      }
    }

    return null;
  }

  Future<void> _extractLocationFromUrl(String urlString) async {
    print("🗺️ _extractLocationFromUrl: $urlString");
    if (!urlString.contains("maps") && !urlString.contains("google.com")) {
      if (widget.initialLocation != null && (widget.initialLocation!.latitude != 0 || widget.initialLocation!.longitude != 0)) {
        await _updateSelectedLocation(widget.initialLocation!);
      } else {
        await _getCurrentLocation();
      }
      return;
    }

    if (mounted) setState(() => _isLoading = true);

    try {
      String formattedUrl = urlString.trim();
      if (!formattedUrl.startsWith("http://") && !formattedUrl.startsWith("https://")) {
        formattedUrl = "https://" + formattedUrl;
      }

      // First check if urlString itself contains coordinates
      LatLng? extractedLatLng = _parseLatLngFromUrlOrText(formattedUrl);

      if (extractedLatLng == null) {
        // Try getting 302 redirect location header without following redirect
        try {
          final request = http.Request('GET', Uri.parse(formattedUrl))..followRedirects = false;
          final client = http.Client();
          final response = await client.send(request);
          final redirectUrl = response.headers['location'];
          if (redirectUrl != null && redirectUrl.isNotEmpty) {
            print("🗺️ 302 Redirect Header URL: $redirectUrl");
            extractedLatLng = _parseLatLngFromUrlOrText(redirectUrl);
          }
        } catch (e) {
          print("Direct redirect check error: $e");
        }
      }

      if (extractedLatLng == null) {
        // Try http.get with followRedirects = true
        try {
          final response = await http.get(
            Uri.parse(formattedUrl),
            headers: {
              'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36'
            },
          );
          if (response.request?.url != null) {
            print("🗺️ Expanded response URL: ${response.request!.url}");
            extractedLatLng = _parseLatLngFromUrlOrText(response.request!.url.toString());
          }
          if (extractedLatLng == null && response.headers['location'] != null) {
            extractedLatLng = _parseLatLngFromUrlOrText(response.headers['location']!);
          }
          if (extractedLatLng == null && response.body.isNotEmpty) {
            extractedLatLng = _parseLatLngFromUrlOrText(response.body);
          }
        } catch (e) {
          print("http.get error: $e");
        }
      }

      if (extractedLatLng == null) {
        // Try CORS proxy as final attempt
        try {
          final proxyUrl = "https://api.allorigins.win/get?url=${Uri.encodeComponent(formattedUrl)}";
          final response = await http.get(Uri.parse(proxyUrl));
          if (response.statusCode == 200) {
            final data = jsonDecode(response.body);
            final redirectUrl = data['status']?['url'];
            final bodyContent = data['contents']?.toString() ?? "";
            if (redirectUrl != null) {
              extractedLatLng = _parseLatLngFromUrlOrText(redirectUrl.toString());
            }
            if (extractedLatLng == null && bodyContent.isNotEmpty) {
              extractedLatLng = _parseLatLngFromUrlOrText(bodyContent);
            }
          }
        } catch (_) {}
      }

      if (extractedLatLng != null) {
        print("✅ Successfully extracted LatLng: $extractedLatLng");
        await _updateSelectedLocation(extractedLatLng);
      } else if (widget.initialLocation != null && (widget.initialLocation!.latitude != 0 || widget.initialLocation!.longitude != 0)) {
        print("⚠️ Extraction returned null, falling back to initialLocation: ${widget.initialLocation}");
        await _updateSelectedLocation(widget.initialLocation!);
      } else if (isGoogleMapsUrl(urlString)) {
        print("⚠️ Extraction returned null, opening Google Maps link directly without device location fallback");
        await openGoogleMapsLocation(urlString);
        if (mounted && Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      } else {
        print("⚠️ Extraction returned null and no initialLocation, getting device location...");
        await _getCurrentLocation();
      }
    } catch (e) {
      print("Error in _extractLocationFromUrl: $e");
      if (widget.initialLocation != null && (widget.initialLocation!.latitude != 0 || widget.initialLocation!.longitude != 0)) {
        await _updateSelectedLocation(widget.initialLocation!);
      } else if (isGoogleMapsUrl(urlString)) {
        await openGoogleMapsLocation(urlString);
        if (mounted && Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      } else {
        await _getCurrentLocation();
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _mapController?.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isLoading = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showSnackBar('Location permissions are denied',context);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnackBar('Location permissions are permanently denied',context);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(accuracy:LocationAccuracy.high),
        desiredAccuracy: LocationAccuracy.high,

      );

      final LatLng location = LatLng(position.latitude, position.longitude);
      _updateSelectedLocation(location);
    } catch (e) {
      _showSnackBar('Error getting location',context);
    } finally {
      setState(() => _isLoading = false);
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

    setState(() => _isLoading = true);
    try {
      List<Location> locations = await locationFromAddress(query);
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
      _showSnackBar('Error searching location: $e',context);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message,BuildContext context) {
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
