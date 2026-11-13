import 'dart:async';
import 'dart:ui' as ui;
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:dgis_mobile_sdk_map/dgis.dart' as sdk;
import '../Constants/myColors.dart';
import 'map_utils.dart';
import 'locationPicker.dart';

class _DgisPlaceInfo {
  final String title;
  final String fullAddress;
  final String street;

  const _DgisPlaceInfo({
    required this.title,
    required this.fullAddress,
    required this.street,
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
  static sdk.Context? _sharedSdkContext;

  sdk.Context? _sdkContext;
  sdk.MapWidgetController? _mapWidgetController;
  sdk.SearchManager? _searchManager;
  String? _initError;

  sdk.Map? _map;
  sdk.MapObjectManager? _mapObjectManager;
  sdk.Marker? _marker;
  sdk.Image? _pinIcon;
  _DgisTouchObserver? _touchObserver;

  final TextEditingController _searchController = TextEditingController();
  LatLng? _selectedLocation;
  String _address = '';
  String streetName = '';
  bool _isLoading = false;

  // Live search suggestions
  List<sdk.DirectoryObject> _searchResults = [];
  bool _showSearchResults = false;
  Timer? _debounceTimer;

  static const LatLng _dubaiDefault = LatLng(25.2048, 55.2708);

  @override
  void initState() {
    super.initState();
    _initSdk();
    if (_initError == null) {
      _initLocation();
    }
  }

  void _initSdk() {
    try {
      _sharedSdkContext ??= sdk.DGis.initialize();
      _sdkContext = _sharedSdkContext!;

      // Force Light Theme regardless of system dark/light mode
      final lightAppearance = sdk.MapAppearance.bySystem(
        sdk.BySystem(
          light: sdk.MapTheme.defaultTheme,
          dark: sdk.MapTheme.defaultTheme,
        ),
      );

      _mapWidgetController = sdk.MapWidgetController(
        _sdkContext!,
        controllerOptions: sdk.MapControllerOptions(
          mapAppearance: lightAppearance,
        ),
      );
      _searchManager = sdk.SearchManager.createOnlineManager(_sdkContext!);
      _initMapAsync();
    } catch (e) {
      debugPrint("2GIS SDK initialization error: $e");
      _initError = e.toString();
    }
  }

  Future<void> _initMapAsync() async {
    if (_mapWidgetController == null) return;
    try {
      _mapWidgetController?.appearance = sdk.MapAppearance.bySystem(
        sdk.BySystem(
          light: sdk.MapTheme.defaultTheme,
          dark: sdk.MapTheme.defaultTheme,
        ),
      );

      final map = await _mapWidgetController!.mapAsync;
      if (!mounted) return;
      _map = map;
      _mapObjectManager = sdk.MapObjectManager(map);

      _touchObserver = _DgisTouchObserver(
        onTapCallback: (point) {
          final geoPoint = _map?.camera.projection.screenToMap(point);
          if (geoPoint != null) {
            _onMapLocationSelected(
              geoPoint.latitude.value,
              geoPoint.longitude.value,
            );
          }
        },
        onDragMoveCallback: (point) {
          final geoPoint = _map?.camera.projection.screenToMap(point);
          if (geoPoint != null) {
            _marker?.position = sdk.GeoPointWithElevation(
              latitude: geoPoint.latitude,
              longitude: geoPoint.longitude,
            );
          }
        },
        onDragEndCallback: () {
          final pos = _marker?.position;
          if (pos != null) {
            _onMapLocationSelected(
              pos.latitude.value,
              pos.longitude.value,
              moveCamera: false,
            );
          }
        },
      );
      _mapWidgetController?.setTouchEventsObserver(_touchObserver);

      if (_selectedLocation != null) {
        await _updateMarkerAndCamera(_selectedLocation!.latitude, _selectedLocation!.longitude);
      }
    } catch (e) {
      debugPrint("2GIS Map initialization error: $e");
    }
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
      await _onMapLocationSelected(
        widget.initialLocation!.latitude,
        widget.initialLocation!.longitude,
      );
    } else if (hasInitialAddress) {
      final target = widget.initialAddress!.trim();
      final isUrl = isGoogleMapsUrl(target) || parseLatLngFromUrlOrText(target) != null;
      if (isUrl) {
        await _extractLocationFromUrl(target);
      } else {
        await _searchLocation(target);
      }
    } else {
      await _getCurrentLocation();
    }
  }

  Future<void> _extractLocationFromUrl(String urlString) async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      final LatLng? extracted = await resolveGoogleMapsCoordinates(urlString);
      if (!mounted) return;
      if (extracted != null) {
        await _onMapLocationSelected(extracted.latitude, extracted.longitude);
      } else if (widget.initialLocation != null &&
          (widget.initialLocation!.latitude.abs() > 0.0001 || widget.initialLocation!.longitude.abs() > 0.0001)) {
        await _onMapLocationSelected(widget.initialLocation!.latitude, widget.initialLocation!.longitude);
      } else {
        await _getCurrentLocation();
      }
    } catch (e) {
      debugPrint("2GIS URL extraction error: $e");
      await _getCurrentLocation();
    } finally {
      if (mounted) setState(() => _isLoading = false);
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
          _ensureFallbackLocation();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnackBar('Location permissions are permanently denied');
        _ensureFallbackLocation();
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      if (!mounted) return;

      await _onMapLocationSelected(position.latitude, position.longitude);
    } catch (e) {
      debugPrint("Error getting GPS location: $e");
      _showSnackBar('Error getting location: $e');
      _ensureFallbackLocation();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _ensureFallbackLocation() {
    if (!mounted) return;
    if (_selectedLocation == null) {
      _onMapLocationSelected(_dubaiDefault.latitude, _dubaiDefault.longitude);
    }
  }

  Future<sdk.Image> _getPinIcon() async {
    if (_pinIcon != null) return _pinIcon!;
    if (_sdkContext == null) throw Exception("2GIS SDK not initialized");

    try {
      // Generate classic Google Maps red teardrop pin dynamically
      const double w = 72;
      const double h = 96;
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // 1. Soft ground shadow
      final shadowPaint = Paint()
        ..color = const Color(0x33000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5);
      canvas.drawOval(
        Rect.fromCenter(center: const Offset(36, 90), width: 24, height: 7),
        shadowPaint,
      );

      // 2. Google Maps Red Pin Teardrop Path
      final pinPath = Path()
        ..moveTo(36, 88)
        ..cubicTo(26, 66, 10, 50, 10, 32)
        ..arcTo(
          Rect.fromCircle(center: const Offset(36, 32), radius: 26),
          math.pi,
          math.pi,
          false,
        )
        ..cubicTo(62, 50, 46, 66, 36, 88)
        ..close();

      // Pin Body - Google Red (#EA4335)
      final fillPaint = Paint()
        ..color = const Color(0xFFEA4335)
        ..style = PaintingStyle.fill;
      canvas.drawPath(pinPath, fillPaint);

      // Pin Border - Darker Red stroke (#C5221F)
      final strokePaint = Paint()
        ..color = const Color(0xFFC5221F)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;
      canvas.drawPath(pinPath, strokePaint);

      // 3. Inner White Dot
      final whiteHolePaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;
      canvas.drawCircle(const Offset(36, 32), 10, whiteHolePaint);

      final picture = recorder.endRecording();
      final img = await picture.toImage(w.toInt(), h.toInt());
      final byteData = await img.toByteData(format: ui.ImageByteFormat.png);

      if (byteData != null) {
        final loader = sdk.ImageLoader(_sdkContext!);
        _pinIcon = loader.loadPngFromByteData(byteData, h.toInt(), w.toInt());
        return _pinIcon!;
      }
    } catch (e) {
      debugPrint("Could not generate custom Google Maps pin for 2GIS: $e");
    }

    // Fallback if canvas generation fails
    final loader = sdk.ImageLoader(_sdkContext!);
    try {
      _pinIcon = await loader.loadPngFromAsset('assets/mapButton.png', 80, 80);
    } catch (e) {
      debugPrint("Could not load asset mapButton.png for 2GIS marker: $e");
    }
    return _pinIcon!;
  }

  Future<void> _updateMarkerAndCamera(double lat, double lng, {bool moveCamera = true}) async {
    if (_map == null) return;

    if (moveCamera) {
      try {
        _map!.camera.moveToCameraPosition(
          sdk.CameraPosition(
            point: sdk.GeoPoint(
              latitude: sdk.Latitude(lat),
              longitude: sdk.Longitude(lng),
            ),
            zoom: const sdk.Zoom(15),
          ),
          const Duration(milliseconds: 300),
        );
      } catch (e) {
        // Fallback to direct position update if animation is not available
        _map!.camera.position = sdk.CameraPosition(
          point: sdk.GeoPoint(
            latitude: sdk.Latitude(lat),
            longitude: sdk.Longitude(lng),
          ),
          zoom: const sdk.Zoom(15),
        );
      }
    }

    if (_mapObjectManager != null) {
      final position = sdk.GeoPointWithElevation(
        latitude: sdk.Latitude(lat),
        longitude: sdk.Longitude(lng),
      );

      if (_marker != null) {
        _marker!.position = position;
      } else {
        try {
          final icon = await _getPinIcon();
          _marker = sdk.Marker(
            sdk.MarkerOptions(
              position: position,
              icon: icon,
              anchor: const sdk.Anchor(x: 0.5, y: 0.917),
              draggable: true,
              iconWidth: const sdk.LogicalPixel(34),
            ),
          );
          _mapObjectManager?.addObject(_marker!);
        } catch (e) {
          debugPrint("Error adding 2GIS marker: $e");
        }
      }
    }
  }

  Future<void> _onMapLocationSelected(double lat, double lng, {bool moveCamera = true}) async {
    if (!mounted) return;

    setState(() {
      _selectedLocation = LatLng(lat, lng);
    });

    await _updateMarkerAndCamera(lat, lng, moveCamera: moveCamera);
    await _reverseGeocode(lat, lng);
  }

  Future<void> _reverseGeocode(double lat, double lng) async {
    // 1. Try 2GIS online search first for accurate building & place info
    try {
      final geoPoint = sdk.GeoPoint(
        latitude: sdk.Latitude(lat),
        longitude: sdk.Longitude(lng),
      );
      final query = sdk.SearchQueryBuilder()
          .setRestrictionGeometry(sdk.PointGeometry(geoPoint))
          .setRadius(const sdk.Meter(150))
          .build();

      if (_searchManager != null) {
        final searchResult = await _searchManager!.search(query).value;
        final items = searchResult.firstPage?.items;
        if (items != null && items.isNotEmpty) {
          final obj = items.first;
          final placeInfo = _formatDgisPlace(obj);

          if (mounted) {
            setState(() {
              _address = placeInfo.fullAddress;
              streetName = placeInfo.street;
              _searchController.text = placeInfo.title;
            });
            return;
          }
        }
      }
    } catch (e) {
      debugPrint("2GIS reverse geocoding fallback: $e");
    }

    // 2. Fallback to geocoding package (same as DetailedMapScreen)
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (!mounted) return;

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        _address = [
          if (place.subLocality?.isNotEmpty ?? false) place.subLocality,
          if (place.locality?.isNotEmpty ?? false) place.locality,
          if (place.postalCode?.isNotEmpty ?? false) place.postalCode,
          if (place.country?.isNotEmpty ?? false) place.country,
        ].where((e) => e != null).join(', ');
        streetName = place.subLocality?.isNotEmpty == true
            ? place.subLocality!
            : (place.locality ?? '');

        setState(() {
          _searchController.text = _address;
        });
      }
    } catch (e) {
      debugPrint("Geocoding package reverse geocode error: $e");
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
    if (_searchManager == null || query.isEmpty) return;
    try {
      final q = sdk.SearchQueryBuilder()
          .setQueryText(query)
          .setPageSize(8)
          .build();
      final res = await _searchManager!.search(q).value;
      if (!mounted) return;

      final items = res.firstPage?.items ?? [];
      setState(() {
        _searchResults = items;
        _showSearchResults = items.isNotEmpty;
      });
    } catch (e) {
      debugPrint("2GIS search error: $e");
    }
  }

  Future<void> _searchLocation(String query) async {
    if (query.isEmpty) return;
    if (!mounted) return;

    setState(() => _isLoading = true);
    try {
      if (_searchManager != null) {
        final q = sdk.SearchQueryBuilder()
            .setQueryText(query)
            .setPageSize(5)
            .build();
        final res = await _searchManager!.search(q).value;
        final items = res.firstPage?.items;
        if (items != null && items.isNotEmpty) {
          _selectDirectoryObject(items.first);
          return;
        }
      }

      // Fallback geocoding search
      List<Location> locations = await locationFromAddress(query);
      if (!mounted) return;
      if (locations.isNotEmpty) {
        await _onMapLocationSelected(
          locations.first.latitude,
          locations.first.longitude,
        );
      }
    } catch (e) {
      if (mounted) _showSnackBar('Error searching location: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  _DgisPlaceInfo _formatDgisPlace(sdk.DirectoryObject obj) {
    String? shortStreetAddr;
    String? fullStreetAddr;
    try {
      shortStreetAddr = obj.formattedAddress(sdk.FormattingType.short)?.streetAddress?.trim();
    } catch (_) {}
    try {
      fullStreetAddr = obj.formattedAddress(sdk.FormattingType.full)?.streetAddress?.trim();
    } catch (_) {}

    final String rawTitle = obj.title.trim();
    final String rawSubtitle = obj.subtitle.trim();

    // Known generic building categories returned by 2GIS that should not be used as place title
    final lowerTitle = rawTitle.toLowerCase();
    final bool isGenericBuildingType = lowerTitle.isEmpty ||
        lowerTitle == 'villa' ||
        lowerTitle == 'villas' ||
        lowerTitle == 'vills' ||
        lowerTitle == 'house' ||
        lowerTitle == 'living house' ||
        lowerTitle == 'residential house' ||
        lowerTitle == 'residential building' ||
        lowerTitle == 'building' ||
        lowerTitle == 'commercial building' ||
        lowerTitle == 'administrative building' ||
        lowerTitle == 'cottage' ||
        lowerTitle == 'townhouse' ||
        lowerTitle == 'structure' ||
        lowerTitle == 'construction' ||
        lowerTitle == 'garage' ||
        lowerTitle == 'outbuilding';

    // Determine place title matching 2GIS Web
    String placeTitle = '';
    if (shortStreetAddr != null && shortStreetAddr.isNotEmpty) {
      if (isGenericBuildingType) {
        // Matches 2GIS Web: "2, 95a street"
        placeTitle = shortStreetAddr;
      } else {
        // Named landmark/company (e.g. "Burj Khalifa", "Starbucks")
        placeTitle = rawTitle;
      }
    } else if (fullStreetAddr != null && fullStreetAddr.isNotEmpty) {
      placeTitle = isGenericBuildingType ? fullStreetAddr : rawTitle;
    } else if (!isGenericBuildingType && rawTitle.isNotEmpty) {
      placeTitle = rawTitle;
    } else if (rawSubtitle.isNotEmpty) {
      placeTitle = rawSubtitle;
    } else {
      placeTitle = rawTitle;
    }

    // Determine full address string
    String finalAddress = placeTitle;
    if (!isGenericBuildingType && rawTitle.isNotEmpty && shortStreetAddr != null && shortStreetAddr.isNotEmpty && placeTitle == rawTitle) {
      finalAddress = '$rawTitle, $shortStreetAddr';
    } else if (rawSubtitle.isNotEmpty && !placeTitle.contains(rawSubtitle)) {
      final lowerSub = rawSubtitle.toLowerCase();
      if (!lowerSub.contains('villa') && !lowerSub.contains('building') && !lowerSub.contains('house')) {
        finalAddress = '$placeTitle, $rawSubtitle';
      }
    }

    // Extract street name
    String foundStreet = '';
    final addr = obj.address;
    if (addr != null) {
      for (final comp in addr.components) {
        if (comp.isStreetAddress) {
          foundStreet = comp.asStreetAddress?.street ?? '';
          if (foundStreet.isNotEmpty) break;
        }
      }
    }

    if (foundStreet.isEmpty) {
      // Parse street from shortStreetAddr or placeTitle (e.g. "2, 95a street")
      final candidate = shortStreetAddr ?? placeTitle;
      if (candidate.contains(',')) {
        final parts = candidate.split(',').map((s) => s.trim()).toList();
        for (final part in parts) {
          if (!RegExp(r'^\d+[a-zA-Z]?$').hasMatch(part)) {
            foundStreet = part;
            break;
          }
        }
      } else {
        foundStreet = candidate;
      }
    }

    return _DgisPlaceInfo(
      title: placeTitle,
      fullAddress: finalAddress,
      street: foundStreet,
    );
  }

  void _selectDirectoryObject(sdk.DirectoryObject obj) {
    final pos = obj.markerPosition;
    final placeInfo = _formatDgisPlace(obj);

    setState(() {
      _showSearchResults = false;
      _searchResults = [];
      _searchController.text = placeInfo.title;
      _address = placeInfo.fullAddress;
      streetName = placeInfo.street;
    });

    if (pos != null) {
      _onMapLocationSelected(
        pos.latitude.value,
        pos.longitude.value,
      );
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
      builder: (BuildContext dialogContext) {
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
                          color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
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
                          'Confirm Location (2GIS)',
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
                            if (widget.onLocationPicked != null) {
                              widget.onLocationPicked!(_selectedLocation!, _address, streetName);
                            } else {
                              Navigator.pop(context);
                            }
                            _showSnackBar('Location picked successfully');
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
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_initError != null || _sdkContext == null || _mapWidgetController == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('2GIS Map'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 1,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 18),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.map_outlined, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                const Text(
                  '2GIS Map Unavailable',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  _initError ?? 'Unable to initialize 2GIS Map SDK',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.red[700], fontSize: 13),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailedMapScreen(
                          initialLocation: widget.initialLocation,
                          initialAddress: widget.initialAddress,
                          onLocationPicked: widget.onLocationPicked,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.location_on, color: Colors.white),
                  label: const Text(
                    'Open Google Maps Instead',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: violet3F9D,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            // 2GIS Native Map Widget
            sdk.MapWidget(
              sdkContext: _sdkContext!,
              controller: _mapWidgetController!,
            ),

            // Top Search Bar & Suggestions
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Card(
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
                                  _searchLocation(val);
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
                                _searchLocation(_searchController.text);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Suggestions dropdown list
                    if (_showSearchResults && _searchResults.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        constraints: const BoxConstraints(maxHeight: 250),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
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
                            final placeInfo = _formatDgisPlace(item);
                            return ListTile(
                              dense: true,
                              leading: const Icon(Icons.location_on, color: Colors.red, size: 20),
                              title: Text(
                                placeInfo.title,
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
                              onTap: () => _selectDirectoryObject(item),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Pick This Location Button
            if (_selectedLocation != null)
              Positioned(
                bottom: 16,
                left: 30,
                right: 50,
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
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

            // Recenter / GPS Button
            Positioned(
              right: 16,
              bottom: _selectedLocation != null ? 120 : 16,
              child: FloatingActionButton(
                backgroundColor: violet3F9D,
                onPressed: _getCurrentLocation,
                child: const Icon(Icons.my_location, color: Colors.white),
              ),
            ),

            // Loading Overlay
            if (_isLoading)
              Container(
                color: Colors.black.withValues(alpha: 0.3),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DgisTouchObserver extends sdk.TouchEventsObserver {
  final void Function(sdk.ScreenPoint point) onTapCallback;
  final void Function(sdk.ScreenPoint point) onDragMoveCallback;
  final void Function() onDragEndCallback;

  _DgisTouchObserver({
    required this.onTapCallback,
    required this.onDragMoveCallback,
    required this.onDragEndCallback,
  });

  @override
  void onTap(sdk.ScreenPoint point) {
    onTapCallback(point);
  }

  @override
  void onDragBegin(sdk.DragBeginData data) {}

  @override
  void onDragMove(sdk.ScreenPoint point) {
    onDragMoveCallback(point);
  }

  @override
  void onDragEnd() {
    onDragEndCallback();
  }
}
