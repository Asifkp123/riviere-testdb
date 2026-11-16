import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;
import 'package:geolocator/geolocator.dart';
import 'package:universal_html/html.dart' as html;
import '../Constants/myColors.dart';
import 'dgis_web_config.dart';
import 'map_utils.dart';

class _DgisWebSearchResult {
  final String title;
  final String subtitle;
  final String fullAddress;
  final double lat;
  final double lng;

  const _DgisWebSearchResult({
    required this.title,
    required this.subtitle,
    required this.fullAddress,
    required this.lat,
    required this.lng,
  });
}

class DgisDetailedMapScreen extends StatefulWidget {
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
  State<DgisDetailedMapScreen> createState() => _DgisDetailedMapScreenState();
}

class _DgisDetailedMapScreenState extends State<DgisDetailedMapScreen> {
  final TextEditingController _searchController = TextEditingController();
  LatLng? _selectedLocation;
  String _address = '';
  String streetName = '';
  bool _isLoading = false;
  bool _mapReady = false;
  bool _isDialogOpen = false;

  // Search suggestions
  List<_DgisWebSearchResult> _searchResults = [];
  bool _showSearchResults = false;
  Timer? _debounceTimer;

  // DOM and MapGL handles
  late final String _viewTypeId;
  late final String _containerId;
  late final html.DivElement _mapContainer;
  StreamSubscription? _locationChangeSub;

  static const LatLng _dubaiDefault = LatLng(25.2048, 55.2708);

  @override
  void initState() {
    super.initState();
    final randomId = math.Random().nextInt(1000000);
    _viewTypeId = 'dgis-web-map-view-$randomId';
    _containerId = 'dgis-web-map-container-$randomId';

    _mapContainer = html.DivElement()
      ..id = _containerId
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.position = 'relative';

    ui_web.platformViewRegistry.registerViewFactory(
      _viewTypeId,
      (int viewId) => _mapContainer,
    );

    _initLocation();
  }

  Future<void> _initLocation() async {
    final bool hasValidInitial = widget.initialLocation != null &&
        (widget.initialLocation!.latitude.abs() > 0.0001 || widget.initialLocation!.longitude.abs() > 0.0001);
    final bool hasInitialAddress = widget.initialAddress != null && widget.initialAddress!.trim().isNotEmpty;

    if (hasValidInitial) {
      _selectedLocation = widget.initialLocation;
      if (hasInitialAddress) {
        _address = widget.initialAddress!;
        _searchController.text = widget.initialAddress!;
      }
      _scheduleMapInit(_selectedLocation!.latitude, _selectedLocation!.longitude);
    } else if (hasInitialAddress) {
      final target = widget.initialAddress!.trim();
      final parsed = parseLatLngFromUrlOrText(target);
      if (parsed != null) {
        _selectedLocation = parsed;
        _scheduleMapInit(parsed.latitude, parsed.longitude);
      } else {
        await _getCurrentLocation();
      }
    } else {
      await _getCurrentLocation();
    }
  }

  void _scheduleMapInit(double lat, double lng) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Small delay allows the DOM container to be attached and sized by the browser
      Future.delayed(const Duration(milliseconds: 180), () {
        if (!mounted) return;
        _initMapGl(lat, lng);
      });
    });
  }

  void _initMapGl(double lat, double lng) {
    if (_mapReady) return;
    try {
      // Listen to location changes emitted from 2GIS MapGL in the browser
      _locationChangeSub?.cancel();
      _locationChangeSub = html.window.on['dgis_web_location_change_$_containerId'].listen((event) {
        if (!mounted) return;
        if (event is html.CustomEvent) {
          try {
            final rawDetail = event.detail;
            final Map<String, dynamic> data = rawDetail is String
                ? jsonDecode(rawDetail)
                : Map<String, dynamic>.from(rawDetail as Map);
            final double newLat = (data['lat'] as num).toDouble();
            final double newLng = (data['lng'] as num).toDouble();
            _onMapLocationSelected(newLat, newLng, moveCamera: false);
          } catch (e) {
            debugPrint("Error parsing 2GIS location change event: $e");
          }
        }
      });

      // Dispatch custom event to initialize 2GIS MapGL
      html.window.dispatchEvent(html.CustomEvent(
        'dgis_web_init_map',
        detail: jsonEncode({
          'containerId': _containerId,
          'lng': lng,
          'lat': lat,
          'zoom': 15,
          'apiKey': DgisWebConfig.webApiKey,
        }),
      ));

      setState(() => _mapReady = true);
      _reverseGeocode(lat, lng);
    } catch (e) {
      debugPrint("Error initializing 2GIS MapGL: $e");
    }
  }

  void _sendMapCommand(String action, Map<String, dynamic> data) {
    try {
      html.window.dispatchEvent(html.CustomEvent(
        'dgis_web_cmd_$_containerId',
        detail: jsonEncode({'action': action, ...data}),
      ));
    } catch (e) {
      debugPrint("Error dispatching 2GIS map command $action: $e");
    }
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
          _showSnackBar('Location permissions are denied');
          _fallbackToDefaultLocation();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnackBar('Location permissions are permanently denied');
        _fallbackToDefaultLocation();
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      if (!mounted) return;

      _selectedLocation = LatLng(position.latitude, position.longitude);
      if (_mapReady) {
        _onMapLocationSelected(position.latitude, position.longitude, moveCamera: true);
      } else {
        _scheduleMapInit(position.latitude, position.longitude);
      }
    } catch (e) {
      debugPrint("Error getting GPS location: $e");
      _fallbackToDefaultLocation();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _fallbackToDefaultLocation() {
    _selectedLocation = _dubaiDefault;
    if (_mapReady) {
      _onMapLocationSelected(_dubaiDefault.latitude, _dubaiDefault.longitude, moveCamera: true);
    } else {
      _scheduleMapInit(_dubaiDefault.latitude, _dubaiDefault.longitude);
    }
  }

  void _onMapLocationSelected(double lat, double lng, {bool moveCamera = true}) {
    if (!mounted || _isDialogOpen) return;

    setState(() {
      _selectedLocation = LatLng(lat, lng);
    });

    if (_mapReady) {
      if (moveCamera) {
        _sendMapCommand('setCenter', {'lng': lng, 'lat': lat, 'zoom': 16});
      }
      _sendMapCommand('setMarkerPosition', {'lng': lng, 'lat': lat});
    }

    _reverseGeocode(lat, lng);
  }

  static String _cleanBuildingType(String text) {
    if (text.isEmpty) return '';
    final buildingTypeRegex = RegExp(
      r'\b(vills|villas?|living house|residential house|residential building|commercial building|administrative building|house|building|cottage|townhouse|structure|construction|garage|outbuilding|shed|warehouse)\b',
      caseSensitive: false,
    );
    String cleaned = text.replaceAll(buildingTypeRegex, '').trim();
    cleaned = cleaned.replaceAll(RegExp(r'\s*,\s*,\s*'), ', ');
    cleaned = cleaned.replaceAll(RegExp(r'^,\s*|,\s*$'), '').trim();
    return cleaned;
  }

  static String _formatStreetAndNumber(String streetAddr) {
    if (streetAddr.isEmpty) return '';
    final cleaned = _cleanBuildingType(streetAddr);
    if (!cleaned.contains(',')) return cleaned;

    final parts = cleaned.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
    if (parts.length >= 2) {
      final p0 = parts[0];
      final p1 = parts[1];
      final isP0Number = RegExp(r'^\d+[a-zA-Z]?$').hasMatch(p0);
      final isP1Number = RegExp(r'^\d+[a-zA-Z]?$').hasMatch(p1);

      // Reorder "95a street, 2" to "2, 95a street" matching 2GIS Web
      if (isP1Number && !isP0Number) {
        final rest = parts.length > 2 ? ', ${parts.sublist(2).join(', ')}' : '';
        return '$p1, $p0$rest';
      }
      if (isP0Number && !isP1Number) {
        final rest = parts.length > 2 ? ', ${parts.sublist(2).join(', ')}' : '';
        return '$p0, $p1$rest';
      }
    }
    return cleaned;
  }

  Future<void> _reverseGeocode(double lat, double lng) async {
    // 1. Try 2GIS reverse geocode first (ideal for UAE buildings and street numbers)
    try {
      final url =
          'https://catalog.api.2gis.com/3.0/items/geocode?lon=$lng&lat=$lat&fields=items.adm_div,items.address&key=${DgisWebConfig.webApiKey}';

      final responseText = await html.HttpRequest.getString(url).timeout(const Duration(seconds: 4));
      final data = jsonDecode(responseText);
      final items = data['result']?['items'] as List?;

      if (items != null && items.isNotEmpty) {
        final item = items[0] as Map<String, dynamic>;
        final rawTitle = (item['name'] ?? item['address_name'] ?? '').toString().trim();
        final fullAddressRaw = (item['full_name'] ?? '').toString().trim();

        // Extract street name
        String foundStreet = '';
        final addressObj = item['address'] as Map<String, dynamic>?;
        if (addressObj != null && addressObj['components'] is List) {
          for (final comp in (addressObj['components'] as List)) {
            if (comp is Map && comp['type'] == 'street') {
              foundStreet = comp['name']?.toString() ?? '';
              break;
            }
          }
        }

        final placeTitle = _formatStreetAndNumber(rawTitle.isNotEmpty ? rawTitle : fullAddressRaw);
        if (foundStreet.isEmpty) {
          final parts = placeTitle.split(',');
          for (final p in parts) {
            final trimmed = p.trim();
            if (!RegExp(r'^\d+[a-zA-Z]?$').hasMatch(trimmed)) {
              foundStreet = trimmed;
              break;
            }
          }
        }

        final finalAddress = _formatStreetAndNumber(fullAddressRaw.isNotEmpty ? fullAddressRaw : placeTitle);

        if (mounted && (placeTitle.isNotEmpty || finalAddress.isNotEmpty)) {
          setState(() {
            _address = finalAddress.isNotEmpty ? finalAddress : placeTitle;
            streetName = foundStreet;
            _searchController.text = placeTitle;
          });
          return;
        }
      }
    } catch (e) {
      debugPrint("2GIS Web reverse geocoding API error: $e");
    }

    // 2. Fallback to Nominatim OpenStreetMap (standard web reverse geocoder used in MapProvider)
    try {
      final nomUrl =
          'https://nominatim.openstreetmap.org/reverse?format=json&lat=$lat&lon=$lng&zoom=18&addressdetails=1';
      final responseText = await html.HttpRequest.getString(nomUrl).timeout(const Duration(seconds: 4));
      final data = jsonDecode(responseText);
      if (data is Map && data['address'] is Map) {
        final addr = data['address'] as Map;
        final placeParts = [
          if (addr['building'] != null) addr['building'],
          if (addr['amenity'] != null) addr['amenity'],
          if (addr['road'] != null || addr['pedestrian'] != null) (addr['road'] ?? addr['pedestrian']),
          if (addr['suburb'] != null || addr['neighbourhood'] != null) (addr['suburb'] ?? addr['neighbourhood']),
          if (addr['city'] != null || addr['town'] != null || addr['village'] != null) (addr['city'] ?? addr['town'] ?? addr['village']),
          if (addr['county'] != null || addr['state_district'] != null) (addr['county'] ?? addr['state_district']),
          if (addr['state'] != null) addr['state'],
        ].where((e) => e != null && e.toString().trim().isNotEmpty).map((e) => e.toString().trim()).toList();

        final placeTitle = placeParts.isNotEmpty ? placeParts.take(2).join(', ') : (data['name']?.toString() ?? '');
        final fullAddress = placeParts.isNotEmpty ? placeParts.join(', ') : (data['display_name']?.toString() ?? '');

        if (mounted && (placeTitle.isNotEmpty || fullAddress.isNotEmpty)) {
          final titleToUse = placeTitle.isNotEmpty ? placeTitle : fullAddress;
          setState(() {
            _address = fullAddress.isNotEmpty ? fullAddress : titleToUse;
            streetName = (addr['road'] ?? addr['pedestrian'] ?? titleToUse).toString();
            _searchController.text = titleToUse;
          });
          return;
        }
      } else if (data is Map && data['display_name'] != null && data['display_name'].toString().trim().isNotEmpty) {
        final disp = data['display_name'].toString().trim();
        final shortTitle = disp.split(',').take(2).join(', ').trim();
        if (mounted) {
          setState(() {
            _address = disp;
            streetName = shortTitle;
            _searchController.text = shortTitle;
          });
          return;
        }
      }
    } catch (e) {
      debugPrint("Nominatim reverse geocode fallback error: $e");
    }

    // 3. Fallback to Google Geocoding API
    try {
      const googleApiKey = 'AIzaSyDt5IYoohBMbd1acA5cv5Qd7kMQSTSREM4';
      final gUrl =
          'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=$googleApiKey';
      final responseText = await html.HttpRequest.getString(gUrl).timeout(const Duration(seconds: 4));
      final gData = jsonDecode(responseText);
      if (gData['status'] == 'OK' && gData['results'] is List && (gData['results'] as List).isNotEmpty) {
        final first = gData['results'][0];
        final formattedAddress = first['formatted_address']?.toString() ?? '';
        final shortName = formattedAddress.split(',').take(2).join(', ').trim();
        if (mounted && formattedAddress.isNotEmpty) {
          setState(() {
            _address = formattedAddress;
            streetName = shortName;
            _searchController.text = shortName;
          });
          return;
        }
      }
    } catch (e) {
      debugPrint("Google reverse geocode fallback error: $e");
    }

    if (mounted) {
      setState(() {
        _address = '${lat.toStringAsFixed(6)}, ${lng.toStringAsFixed(6)}';
        streetName = '';
        _searchController.text = _address;
      });
    }
  }

  void _onSearchQueryChanged(String query) {
    _debounceTimer?.cancel();
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _showSearchResults = false;
      });
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 350), () {
      _executeSearch(query.trim());
    });
  }

  Future<void> _executeSearch(String query) async {
    if (query.isEmpty) return;
    try {
      final centerLat = _selectedLocation?.latitude ?? _dubaiDefault.latitude;
      final centerLng = _selectedLocation?.longitude ?? _dubaiDefault.longitude;

      final url =
          'https://catalog.api.2gis.com/3.0/items?q=${Uri.encodeComponent(query)}&location=$centerLng,$centerLat&fields=items.point,items.address,items.adm_div&key=${DgisWebConfig.webApiKey}';

      final responseText = await html.HttpRequest.getString(url).timeout(const Duration(seconds: 4));
      final data = jsonDecode(responseText);
      final items = data['result']?['items'] as List?;

      if (items != null && items.isNotEmpty) {
        final List<_DgisWebSearchResult> results = [];
        for (final item in items) {
          if (item is Map) {
            final point = item['point'] as Map?;
            if (point != null && point['lat'] != null && point['lon'] != null) {
              final rawTitle = (item['name'] ?? item['address_name'] ?? '').toString().trim();
              final rawFullName = (item['full_name'] ?? '').toString().trim();
              final admDiv = item['adm_div'] as List?;
              String sub = '';
              if (admDiv != null && admDiv.isNotEmpty) {
                sub = admDiv.map((e) => e['name']?.toString() ?? '').where((s) => s.isNotEmpty).join(', ');
              }

              results.add(_DgisWebSearchResult(
                title: _formatStreetAndNumber(rawTitle),
                subtitle: sub,
                fullAddress: _formatStreetAndNumber(rawFullName.isNotEmpty ? rawFullName : rawTitle),
                lat: (point['lat'] as num).toDouble(),
                lng: (point['lon'] as num).toDouble(),
              ));
            }
          }
        }

        if (mounted && results.isNotEmpty) {
          setState(() {
            _searchResults = results;
            _showSearchResults = true;
          });
          return;
        }
      }
    } catch (e) {
      debugPrint("2GIS Web items search error: $e");
    }

    // Fallback: Nominatim Search (covers areas outside 2GIS catalog)
    try {
      final nomUrl =
          'https://nominatim.openstreetmap.org/search?format=json&q=${Uri.encodeComponent(query)}&limit=10&addressdetails=1';
      final responseText = await html.HttpRequest.getString(nomUrl).timeout(const Duration(seconds: 4));
      final data = jsonDecode(responseText);
      if (data is List && data.isNotEmpty) {
        final List<_DgisWebSearchResult> nomResults = [];
        for (final item in data) {
          if (item is Map && item['lat'] != null && item['lon'] != null) {
            final disp = (item['display_name'] ?? '').toString();
            final name = (item['name'] ?? disp.split(',').first).toString();
            final double lat = double.tryParse(item['lat'].toString()) ?? 0.0;
            final double lon = double.tryParse(item['lon'].toString()) ?? 0.0;
            if (lat != 0.0 && lon != 0.0) {
              nomResults.add(_DgisWebSearchResult(
                title: name.isNotEmpty ? name : disp,
                subtitle: disp,
                fullAddress: disp,
                lat: lat,
                lng: lon,
              ));
            }
          }
        }
        if (mounted && nomResults.isNotEmpty) {
          setState(() {
            _searchResults = nomResults;
            _showSearchResults = true;
          });
          return;
        }
      }
    } catch (e) {
      debugPrint("Nominatim search fallback error: $e");
    }
  }

  void _selectSearchResult(_DgisWebSearchResult item) {
    setState(() {
      _showSearchResults = false;
      _searchResults = [];
      _searchController.text = item.title;
      _address = item.fullAddress;
      streetName = item.title.contains(',') ? item.title.split(',').last.trim() : item.title;
    });

    _onMapLocationSelected(item.lat, item.lng, moveCamera: true);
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

    setState(() => _isDialogOpen = true);
    _sendMapCommand('setDialogOpen', {'open': true});

    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B821D).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        'Confirm Location (2GIS)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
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
                        _address.isNotEmpty ? _address : 'Selected Location',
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
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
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
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          backgroundColor: violet3F9D,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          if (widget.onLocationPicked != null) {
                            widget.onLocationPicked!(_selectedLocation!, _address, streetName);
                          }
                          if (mounted) {
                            Navigator.pop(context);
                          }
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

    if (mounted) {
      setState(() => _isDialogOpen = false);
      _sendMapCommand('setDialogOpen', {'open': false});
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _locationChangeSub?.cancel();
    _searchController.dispose();
    _sendMapCommand('destroy', {});
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top Bar with Search Field and Pick This Location Button in the same Row
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: Card(
                      elevation: 4,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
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
                                  hintText: 'Search 2GIS location, building...',
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                                ),
                                onChanged: _onSearchQueryChanged,
                                onSubmitted: (val) {
                                  setState(() => _showSearchResults = false);
                                  _executeSearch(val);
                                },
                              ),
                            ),
                            if (_searchController.text.isNotEmpty)
                              IconButton(
                                icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {
                                    _searchResults = [];
                                    _showSearchResults = false;
                                  });
                                },
                              ),
                            IconButton(
                              icon: const Icon(Icons.search),
                              onPressed: () {
                                setState(() => _showSearchResults = false);
                                _executeSearch(_searchController.text);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 1,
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
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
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
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Stack(
              children: [
                // 2GIS MapGL View via HtmlElementView
                HtmlElementView(viewType: _viewTypeId),

                // Search suggestions dropdown list
                if (_showSearchResults && _searchResults.isNotEmpty)
                  Positioned(
                    top: 0,
                    left: 16,
                    right: MediaQuery.of(context).size.width * 0.22,
                    child: Container(
                      constraints: const BoxConstraints(maxHeight: 280),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        itemCount: _searchResults.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final item = _searchResults[index];
                          return ListTile(
                            dense: true,
                            leading: const Icon(Icons.location_on, color: Colors.red, size: 20),
                            title: Text(
                              item.title,
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                            ),
                            subtitle: item.subtitle.isNotEmpty
                                ? Text(
                                    item.subtitle,
                                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  )
                                : null,
                            onTap: () => _selectSearchResult(item),
                          );
                        },
                      ),
                    ),
                  ),

                // Recenter / GPS Button
                Positioned(
                  right: 16,
                  bottom: 16,
                  child: FloatingActionButton(
                    backgroundColor: violet3F9D,
                    onPressed: _getCurrentLocation,
                    child: const Icon(Icons.my_location, color: Colors.white),
                  ),
                ),

                // Loading Overlay
                if (_isLoading)
                  Container(
                    color: Colors.black.withOpacity(0.3),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

