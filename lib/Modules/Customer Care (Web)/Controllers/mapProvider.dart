import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';

class MapProvider with ChangeNotifier {
  GoogleMapController? _mapController;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _shiftLocationController = TextEditingController();
  LatLng? _selectedLocation;
  String _address = '';
  Set<Marker> _markers = {};
  bool _isLoading = false;
  bool _isMapDisposed = false;
  bool _isMapInitialized = false;
  bool _skipAutoLocation = false; // Flag to skip automatic location fetching

  static const CameraPosition _defaultPosition = CameraPosition(
    target: LatLng(0, 0),
    zoom: 2,
  );

  // Getters
  GoogleMapController? get mapController => _mapController;
  TextEditingController get searchController => _searchController;
  TextEditingController get shiftLocationController => _shiftLocationController;
  LatLng? get selectedLocation => _selectedLocation;
  String get address => _address;
  Set<Marker> get markers => _markers;
  bool get isLoading => _isLoading;
  bool get isMapInitialized => _isMapInitialized;
  CameraPosition get defaultPosition => _defaultPosition;

  MapProvider() {
    _initializeMap();
  }

  setCustomerAddressAddress(String address, BuildContext context) {
    final adWebPro = Provider.of<AdminWebProvider>(context, listen: false);
    _address = address;
    adWebPro.buildingLocationController.text = address;
    notifyListeners();
  }

  setSelectedAddress(String address) {
    _address = address;
    _shiftLocationController.text=address;
    notifyListeners();
  }

  /// Sets both location and address, resolving raw numeric coordinates into registered building location or nearby common location name
  void setLocationAndAddress(LatLng location, String address) {
    _selectedLocation = location;
    final isRawCoords = RegExp(r'^-?\d+\.\d+,\s*-?\d+\.\d+$').hasMatch(address.trim());
    _address = address;
    _shiftLocationController.text = address;
    _markers = {
      Marker(
        markerId: const MarkerId('selected_location'),
        position: location,
        draggable: true,
        onDragEnd: (newPosition) => updateSelectedLocation(newPosition),
        infoWindow: InfoWindow(
          title: 'Selected Location',
          snippet: address.isNotEmpty ? address : 'No address available',
        ),
      ),
    };
    notifyListeners();

    if (isRawCoords) {
      resolveAndSetLocationName(location);
    }
  }

  Future<void> resolveAndSetLocationName(LatLng location) async {
    try {
      final bQuery = await FirebaseFirestore.instance.collection('BUILDINGS').limit(100).get();
      String? registeredBuildingName;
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
              registeredBuildingName = bData['BUILDING_NAME']?.toString() ?? bData['BUILDING_LOCATION']?.toString() ?? bData['LOCATION']?.toString();
            }
          }
        }
      }

      if (registeredBuildingName != null && registeredBuildingName.trim().isNotEmpty) {
        setSelectedAddress(registeredBuildingName.trim());
        return;
      }

      List<Placemark> placemarks = await placemarkFromCoordinates(location.latitude, location.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        final parts = [
          if (place.name?.isNotEmpty ?? false) place.name,
          if ((place.street?.isNotEmpty ?? false) && place.street != place.name) place.street,
          if (place.subLocality?.isNotEmpty ?? false) place.subLocality,
          if (place.locality?.isNotEmpty ?? false) place.locality,
          if (place.administrativeArea?.isNotEmpty ?? false) place.administrativeArea,
        ].where((e) => e != null && e.trim().isNotEmpty && !RegExp(r'^-?\d+\.\d+$').hasMatch(e.trim())).toSet().toList();

        if (parts.isNotEmpty) {
          setSelectedAddress(parts.join(', '));
          return;
        }
      }
    } catch (e) {
      debugPrint('Error resolving location name: $e');
    }
  }

  clearMapControllers() {
    _selectedLocation = null;
    _address = '';
    _searchController.clear();
    _shiftLocationController.clear();
    notifyListeners();
  }

  // Future<void> _initializeMap() async {
  //   if (kIsWeb) {
  //     await Future.delayed(const Duration(seconds: 2));
  //     if (!_isMapDisposed && !_skipAutoLocation) {
  //       _isMapInitialized = true;
  //       notifyListeners();
  //       await getCurrentLocation();
  //     } else {
  //       _isMapInitialized = true;
  //       notifyListeners();
  //     }
  //   } else {
  //     _isMapInitialized = true;
  //     notifyListeners();
  //     if (!_skipAutoLocation) {
  //       await getCurrentLocation();
  //     }
  //   }
  // }

  Future<void> _initializeMap() async {
    // 1. Mark as initialized first to allow the UI to render the Map widget
    if (kIsWeb) {
      await Future.delayed(const Duration(seconds: 2));
    }

    if (_isMapDisposed) return;

    _isMapInitialized = true;
    notifyListeners();

    // 2. ONLY fetch current location if:
    //    - skipAutoLocation is false AND
    //    - We don't already have a selected location or address
    bool hasNoLocation = _selectedLocation == null &&
        (_address.isEmpty || _address == 'Unknown address');

    if (!_skipAutoLocation && hasNoLocation) {
      debugPrint('No existing location found, fetching current GPS...');
      await getCurrentLocation();
    } else {
      debugPrint(
          'Initialization: Skipping auto-location (Location already exists or skipped)');
      // If we have a location but map is just starting, move camera to it
      if (_selectedLocation != null) {
        // We wait a tiny bit to ensure the controller is ready
        Future.delayed(const Duration(milliseconds: 500), () {
          if (_selectedLocation != null) animateCamera(_selectedLocation!, 15);
        });
      }
    }
  }

  /// Set flag to skip automatic location fetching (useful when restoring data)
  void setSkipAutoLocation(bool skip) {
    _skipAutoLocation = skip;
  }

  void dispose() {
    _isMapDisposed = true;
    _mapController?.dispose();
    _searchController.dispose();
    notifyListeners();
  }

  void setMapController(GoogleMapController controller) {
    if (!_isMapDisposed) {
      _mapController = controller;
      debugPrint('Map controller initialized');
      if (_selectedLocation != null) {
        animateCamera(_selectedLocation!, 15);
      }
      notifyListeners();
    }
  }

  // Future<void> getCurrentLocation() async {
  //   if (_isMapDisposed || !_isMapInitialized) return;

  //   // Don't overwrite if we already have an address set (e.g., from Firestore restore)
  //   if (_address.isNotEmpty && _address != 'Unknown address' && _address != 'Error retrieving address') {
  //     debugPrint('Skipping getCurrentLocation - address already set: $_address');
  //     return;
  //   }

  //   _isLoading = true;
  //   notifyListeners();

  //   try {
  //     LocationPermission permission = await Geolocator.checkPermission();
  //     if (permission == LocationPermission.denied) {
  //       permission = await Geolocator.requestPermission();
  //       if (permission == LocationPermission.denied) {
  //         debugPrint('Location permissions are denied');
  //         return;
  //       }
  //     }

  //     if (permission == LocationPermission.deniedForever) {
  //       debugPrint('Location permissions are permanently denied');
  //       return;
  //     }

  //     Position position = await Geolocator.getCurrentPosition(
  //       locationSettings: const LocationSettings(
  //         accuracy: LocationAccuracy.bestForNavigation,
  //       ),
  //     );

  //     final LatLng location = LatLng(position.latitude, position.longitude);
  //     await updateSelectedLocation(location);
  //     await animateCamera(location, 15);
  //     debugPrint('Set device location: $location (Platform: ${kIsWeb ? "Web" : "Mobile"})');
  //   } catch (e) {
  //     debugPrint('Error in _getCurrentLocation: $e');

  //     // Only set default location if we don't have an address
  //     if (_address.isEmpty || _address == 'Unknown address' || _address == 'Error retrieving address') {
  //       // const defaultLocation = LatLng(11.0526464, 76.0741888);
  //       const defaultLocation = LatLng(24.31284440170705, 54.52558042438964);
  //       await updateSelectedLocation(defaultLocation);
  //       await animateCamera(defaultLocation, 15);
  //     }
  //     // debugPrint('Falling back to default location: $defaultLocation');
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> getCurrentLocation() async {
    if (_isMapDisposed || !_isMapInitialized) return;

    // ✅ Logic Fix: Use _selectedLocation as the primary check
    // Don't overwrite if we already have a location or valid address set
    if (_selectedLocation != null ||
        (_address.isNotEmpty &&
            _address != 'Unknown address' &&
            _address != 'Error retrieving address' &&
            _address != 'Invalid location')) {
      debugPrint(
          'Skipping getCurrentLocation - Location or Address already present');
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          debugPrint('Location permissions are denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint('Location permissions are permanently denied');
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );

      // Check again after async position fetch in case auto location was skipped or location was set in the meantime
      if (_skipAutoLocation || _selectedLocation != null) {
        debugPrint('Skipping setting device location after position fix - auto location skipped or location already selected');
        return;
      }

      final LatLng location = LatLng(position.latitude, position.longitude);
      await updateSelectedLocation(location);
      await animateCamera(location, 15);
      debugPrint('Set device location: $location');
    } catch (e) {
      debugPrint('Error in _getCurrentLocation: $e');

      // Fallback only if we still have nothing selected and auto location isn't skipped
      if (_selectedLocation == null && !_skipAutoLocation) {
        const defaultLocation = LatLng(24.31284440170705, 54.52558042438964);
        await updateSelectedLocation(defaultLocation);
        await animateCamera(defaultLocation, 15);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> animateCamera(LatLng location, double zoom) async {
    if (_isMapDisposed || _mapController == null || !_isMapInitialized) {
      debugPrint('Cannot animate camera: map disposed or controller not ready');
      return;
    }
    try {
      await _mapController!
          .animateCamera(CameraUpdate.newLatLngZoom(location, zoom));
      debugPrint('Camera animated to $location with zoom $zoom');
    } catch (e) {
      debugPrint('Error animating camera: $e');
    }
  }

  // Future<void> updateSelectedLocation(LatLng location) async {
  //   if (location.latitude == null || location.longitude == null) {
  //     debugPrint('Invalid location: $location');
  //     // Don't overwrite existing address if it's valid
  //     if (_address.isEmpty || _address == 'Unknown address' || _address == 'Error retrieving address') {
  //       _address = 'Invalid location';
  //     }
  //     _selectedLocation = location;
  //     _markers = {};
  //     notifyListeners();
  //     return;
  //   }

  //   // Don't overwrite existing valid address with reverse geocoding
  //   final hadValidAddress = _address.isNotEmpty &&
  //                          _address != 'Unknown address' &&
  //                          _address != 'Error retrieving address' &&
  //                          _address != 'Invalid location';

  //   if (hadValidAddress) {
  //     debugPrint('Skipping reverse geocoding - address already set: $_address');
  //     _selectedLocation = location;
  //     _markers = {
  //       Marker(
  //         markerId: const MarkerId('selected_location'),
  //         position: location,
  //         draggable: true,
  //         onDragEnd: (newPosition) => updateSelectedLocation(newPosition),
  //         infoWindow: InfoWindow(
  //           title: 'Selected Location',
  //           snippet: _address.isNotEmpty ? _address : 'No address available',
  //         ),
  //       ),
  //     };
  //     notifyListeners();
  //     return;
  //   }

  //   debugPrint('Processing location: ${location.latitude}, ${location.longitude}');

  //   try {
  //     final url =
  //         'https://nominatim.openstreetmap.org/reverse?format=json&lat=${location.latitude}&lon=${location.longitude}&zoom=18&addressdetails=1';
  //     final response = await http.get(Uri.parse(url));
  //     debugPrint('Nominatim response: ${response.statusCode}');

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       debugPrint('Nominatim details: $data');

  //       if (data['address'] != null) {
  //         _address = data['name'];
  //         // _address = [
  //         //   if (address['sublocality'] != null) address['sublocality'],
  //         //   if (address['city'] != null) address['city'],
  //         //   if (address['postcode'] != null) address['postcode'],
  //         //   if (address['country'] != null) address['country'],
  //         // ].where((e) => e != null && e.isNotEmpty).join(', ');
  //         if (_address.isEmpty) {
  //           _address = data['display_name'] ?? 'Unknown address';
  //         }
  //       } else {
  //         _address = 'Unknown address';
  //         debugPrint('No valid address found');
  //       }
  //     } else {
  //       _address = 'Unknown address';
  //       debugPrint('Nominatim request failed: ${response.statusCode}');
  //     }
  //   } catch (e, stackTrace) {
  //     debugPrint('Error in Nominatim geocoding: $e\n$stackTrace');
  //     _address = 'Error retrieving address';
  //   }

  //   _selectedLocation = location;
  //   _markers = {
  //     Marker(
  //       markerId: const MarkerId('selected_location'),
  //       position: location,
  //       draggable: true,
  //       onDragEnd: (newPosition) => updateSelectedLocation(newPosition),
  //       infoWindow: InfoWindow(
  //         title: 'Selected Location',
  //         snippet: _address.isNotEmpty ? _address : 'No address available',
  //       ),
  //     ),
  //   };
  //   notifyListeners();
  // }

  Future<void> updateSelectedLocation(LatLng location) async {
    if (isDialogOpen) return;
    if (location.latitude == null || location.longitude == null) {
      _address = 'Invalid location';
      _selectedLocation = location;
      _markers = {};
      notifyListeners();
      return;
    }

    // ✅ REMOVED the hadValidAddress block — always geocode on tap

    debugPrint(
        'Processing location: ${location.latitude}, ${location.longitude}');

    try {
      final url =
          'https://nominatim.openstreetmap.org/reverse?format=json&lat=${location.latitude}&lon=${location.longitude}&zoom=18&addressdetails=1';
      final response = await http.get(Uri.parse(url));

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
            if (addr['state'] != null) addr['state'],
            if (addr['country'] != null) addr['country'],
          ].where((e) => e != null && e.toString().trim().isNotEmpty).map((e) => e.toString().trim()).toList();
          
          if (parts.isNotEmpty) {
            _address = parts.toSet().join(', ');
          } else if (data['display_name'] != null && data['display_name'].toString().trim().isNotEmpty) {
            _address = data['display_name'].toString().trim();
          }
        } else if (data['display_name'] != null && data['display_name'].toString().trim().isNotEmpty) {
          _address = data['display_name'].toString().trim();
        }
      }
    } catch (e) {
      debugPrint('Error in Nominatim geocoding: $e');
    }

    _selectedLocation = location;
    _markers = {
      Marker(
        markerId: const MarkerId('selected_location'),
        position: location,
        draggable: true,
        onDragEnd: (newPosition) => updateSelectedLocation(newPosition),
        infoWindow: InfoWindow(
          title: 'Selected Location',
          snippet: _address.isNotEmpty ? _address : 'No address available',
        ),
      ),
    };
    notifyListeners();
  }

  Future<LatLng?> _manualGeocode(String query) async {
    try {
      const apiKey = 'AIzaSyDt5IYoohBMbd1acA5cv5Qd7kMQSTSREM4';
      final url =
          'https://maps.googleapis.com/maps/api/geocode/json?address=${Uri.encodeComponent(query)}&key=$apiKey';
      debugPrint('Making manual geocoding request: $url');
      final response = await http.get(Uri.parse(url));
      debugPrint('Geocoding response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'OK' && data['results'].isNotEmpty) {
          final location = data['results'][0]['geometry']['location'];
          debugPrint(
              'Geocoding successful: Lat: ${location['lat']}, Lng: ${location['lng']}');
          return LatLng(location['lat'], location['lng']);
        } else {
          debugPrint(
              'Geocoding API error: ${data['status']} - ${data['error_message']}');
          return null;
        }
      } else {
        debugPrint(
            'Geocoding request failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugPrint('Error in manual geocoding: $e');
      return null;
    }
  }

  Future<LatLng?> _nominatimGeocode(String query) async {
    try {
      final url =
          'https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(query)}&format=json';
      debugPrint('Making Nominatim geocoding request: $url');
      final response = await http.get(
        Uri.parse(url),
        headers: {'User-Agent': 'YourAppName/1.0'},
      );
      debugPrint('Nominatim response status: ${response.statusCode}');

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
        debugPrint(
            'Nominatim request failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugPrint('Error in Nominatim geocoding: $e');
      return null;
    }
  }

  // Future<void> searchLocation(String query) async {
  //   if (query.isEmpty || _isMapDisposed || !_isMapInitialized) {
  //     debugPrint('Search aborted: empty query, map disposed, or not initialized');
  //     return;
  //   }
  //
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     debugPrint('Searching for location: $query');
  //     LatLng? location;
  //
  //     if (kIsWeb) {
  //       String refinedQuery = query;
  //       if (!query.toLowerCase().contains('india')) {
  //         refinedQuery = '$query, Kerala, India';
  //       }
  //       debugPrint('Refined query for web: $refinedQuery');
  //
  //       location = await _manualGeocode(refinedQuery);
  //       if (location == null) {
  //         debugPrint('Google Geocoding failed, falling back to Nominatim');
  //         location = await _nominatimGeocode(refinedQuery);
  //       }
  //     } else {
  //       List<Location> locations = await locationFromAddress(query);
  //       debugPrint('Mobile geocoding result: $locations');
  //       if (locations.isNotEmpty) {
  //         location = LatLng(
  //           locations.first.latitude,
  //           locations.first.longitude,
  //         );
  //         debugPrint('Location found on mobile: $location');
  //       }
  //     }
  //
  //     if (location != null) {
  //       await updateSelectedLocation(location);
  //       await animateCamera(location, 15);
  //       debugPrint('Location set successfully: $location');
  //     } else {
  //       debugPrint('No locations found for query: $query');
  //     }
  //   } catch (e) {
  //     debugPrint('Error searching location: $e');
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }
  bool isDialogOpen = false;

  void setDialogOpen(bool value) {
    isDialogOpen = value;
    notifyListeners();
  }

  Future<void> searchLocation(String query) async {
    if (query.isEmpty || _isMapDisposed || !_isMapInitialized) {
      debugPrint(
          'Search aborted: empty query, map disposed, or not initialized');
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      debugPrint('Searching for location: $query');
      LatLng? location;

      if (kIsWeb) {
        // Use the original query without forcing Kerala, India
        location = await _manualGeocode(query);
        if (location == null) {
          debugPrint('Google Geocoding failed, falling back to Nominatim');
          location = await _nominatimGeocode(query);
        }
      } else {
        List<Location> locations = await locationFromAddress(query);
        debugPrint('Mobile geocoding result: $locations');
        if (locations.isNotEmpty) {
          location = LatLng(
            locations.first.latitude,
            locations.first.longitude,
          );
          debugPrint('Location found on mobile: $location');
        }
      }

      if (location != null) {
        await updateSelectedLocation(location);
        await animateCamera(location, 15);
        debugPrint('Location set successfully: $location');
      } else {
        debugPrint('No locations found for query: $query');
      }
    } catch (e) {
      debugPrint('Error searching location: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void showSnackBar(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void locationTextAdd(String value) {
    _address = value;
    notifyListeners();

    final cleanUrl = value.trim();
    final isMapUrl = cleanUrl.contains("maps.app.goo.gl") ||
                     cleanUrl.contains("goo.gl/maps") ||
                     cleanUrl.contains("google.com/maps") ||
                     cleanUrl.contains("maps.google.com");

    if (isMapUrl) {
      String formattedUrl = cleanUrl;
      if (!formattedUrl.startsWith("http://") && !formattedUrl.startsWith("https://")) {
        formattedUrl = "https://" + formattedUrl;
      }
      tryExtractLocationFromUrl(formattedUrl);
    } else {
      _selectedLocation = null;
    }
  }

  Future<void> tryExtractLocationFromUrl(String urlString) async {
    if (!urlString.contains("maps") && !urlString.contains("google.com")) {
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      String formattedUrl = urlString.trim();
      if (!formattedUrl.startsWith("http://") && !formattedUrl.startsWith("https://")) {
        formattedUrl = "https://" + formattedUrl;
      }

      String finalUrl = formattedUrl;
      String bodyText = "";

      try {
        final response = await http.get(
          Uri.parse(formattedUrl),
          headers: {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36'
          },
        );
        if (response.request?.url != null) {
          finalUrl = response.request!.url.toString();
        }
        if (response.headers['location'] != null) {
          finalUrl = response.headers['location']!;
        }
        bodyText = response.body;
      } catch (e) {
        debugPrint("Direct HTTP get failed: $e. Trying CORS proxy...");
        try {
          final proxyUrl = "https://api.allorigins.win/get?url=${Uri.encodeComponent(formattedUrl)}";
          final response = await http.get(Uri.parse(proxyUrl));
          if (response.statusCode == 200) {
            final data = jsonDecode(response.body);
            final redirectUrl = data['status']?['url'];
            if (redirectUrl != null) {
              finalUrl = redirectUrl.toString();
            }
            bodyText = data['contents']?.toString() ?? "";
          }
        } catch (_) {}
      }

      debugPrint("Resolved maps URL: $finalUrl");

      final targetsToCheck = [
        Uri.decodeFull(finalUrl).replaceAll('+', ' '),
        Uri.decodeFull(bodyText).replaceAll('+', ' '),
        finalUrl,
      ];

      final regExpCoords = RegExp(r'(-?\d+\.\d+)\s*,\s*(-?\d+\.\d+)');
      LatLng? extractedLatLng;

      for (String target in targetsToCheck) {
        final matchCoords = regExpCoords.firstMatch(target);
        if (matchCoords != null) {
          final lat = double.tryParse(matchCoords.group(1) ?? '');
          final lng = double.tryParse(matchCoords.group(2) ?? '');
          if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
            extractedLatLng = LatLng(lat, lng);
            break;
          }
        }
      }

      if (extractedLatLng != null) {
        debugPrint("✅ Extracted coordinates: $extractedLatLng");
        await updateSelectedLocation(extractedLatLng);
        if (_address.trim().isEmpty) {
          _address = urlString;
        }
        _shiftLocationController.text = _address;
        await animateCamera(extractedLatLng, 15);
      } else {
        debugPrint("⚠️ Failed to extract coordinates from maps URL: $urlString");
        _address = urlString;
        _shiftLocationController.text = urlString;
      }
    } catch (e) {
      debugPrint("Error extracting location from maps URL: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
