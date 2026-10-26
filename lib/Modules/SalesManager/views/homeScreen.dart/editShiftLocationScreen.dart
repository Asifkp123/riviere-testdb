import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../Widgets/showBottomSheerCustom.dart';
import 'BuildingLocationMapScreen/BuildingMapScreen.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/mapProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Customer Care (Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import '../../../Customer Care (Web)/modalClass/Ticket.dart';
import '../../../Customer Care (Web)/modalClass/builidng_model.dart';
import 'route_selector_sales_manager.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../modalClass/modalClass.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/models/ticketPendingModel.dart';
import 'package:riviere/Modules/Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditShiftLocationScreen extends StatefulWidget {
  final CustomerCareTaskClass taskData;
  final String? addedById;
  final String? addedByName;
  final String? addedByPhone;
  final String? region;
  final String? regionId;
  final TicketModelSm? ticketModel;

  const EditShiftLocationScreen({
    super.key,
    required this.taskData,
    this.addedById,
    this.addedByName,
    this.addedByPhone,
    this.region,
    this.regionId,
    this.ticketModel,
  });

  @override
  State<EditShiftLocationScreen> createState() => _EditShiftLocationScreenState();
}

class _EditShiftLocationScreenState extends State<EditShiftLocationScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isLoading = true;
  bool isSubmitting = false;
  String userRole = '';

  bool _isValidShiftingLocation(String? loc) {
    if (loc == null) return false;
    final str = loc.trim();
    if (str.isEmpty || str == '-' || str == 'null' || str == 'Unknown address' || str == 'No Location selected') {
      return false;
    }
    // Filter out default emulator mock location (37.4219983, -122.084)
    if (str.contains('37.4219983') || str.contains('-122.084')) {
      return false;
    }
    return true;
  }

  double? _parseDoubleVal(dynamic val) {
    if (val == null) return null;
    if (val is num) return val.toDouble();
    if (val is String) {
      final str = val.trim();
      if (str.isEmpty || str == '-' || str == 'null') return null;
      return double.tryParse(str);
    }
    return null;
  }

  bool _isValidCoordinates(double? lat, double? lng) {
    if (lat == null || lng == null) return false;
    if (lat == 0.0 && lng == 0.0) return false;
    if ((lat - 37.4219983).abs() < 0.0001 && (lng - (-122.084)).abs() < 0.0001) return false;
    return lat >= -90.0 && lat <= 90.0 && lng >= -180.0 && lng <= 180.0;
  }

  Future<void> _openMapPicker(BuildContext context, MapProvider mapPro, String displayLoc) async {
    final bool isMapUrl = isGoogleMapsUrl(displayLoc);
    LatLng? targetLocation;

    // 1. Direct coordinates from displayLoc text (decimal or DMS)
    targetLocation = parseLatLngFromUrlOrText(displayLoc);

    // 2. If it's a Google Maps URL, resolve it with a progress indicator
    if (targetLocation == null && isMapUrl && displayLoc.isNotEmpty) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => const Center(
          child: CircularProgressIndicator(color: blue3F9D),
        ),
      );
      try {
        targetLocation = await resolveGoogleMapsCoordinates(displayLoc);
        if (targetLocation != null && mounted) {
          mapPro.setLocationAndAddress(targetLocation, displayLoc);
        }
      } catch (e) {
        debugPrint("Error resolving coordinates: $e");
      } finally {
        if (context.mounted) {
          Navigator.of(context, rootNavigator: true).pop();
        }
      }
    }

    // 3. Check direct numeric coordinates from taskData
    if (targetLocation == null) {
      double? lat = widget.taskData.shiftedStreetLat ?? widget.taskData.latitude;
      double? lng = widget.taskData.shiftedStreetLong ?? widget.taskData.longitude;
      if (_isValidCoordinates(lat, lng)) {
        targetLocation = LatLng(lat!, lng!);
      }
    }

    // 4. Check mapPro.selectedLocation if valid
    if (targetLocation == null && mapPro.selectedLocation != null) {
      if (_isValidCoordinates(mapPro.selectedLocation!.latitude, mapPro.selectedLocation!.longitude)) {
        targetLocation = mapPro.selectedLocation;
      }
    }

    if (!context.mounted) return;

    callNext(
      DetailedMapScreenSalesManager(
        initialLocation: targetLocation,
        initialAddress: _isValidShiftingLocation(displayLoc) ? displayLoc : null,
        onLocationPicked: (LatLng location, String address) {
          print('✅ Picked location: $location, Address: $address');
          mapPro.setLocationAndAddress(location, address);
        },
      ),
      context,
    );
  }

  Future<void> _directToGoogleMaps(BuildContext context, MapProvider mapPro, String displayLoc) async {
    String cleanDisplayLoc = displayLoc.trim();

    final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
    final isRawCoords = RegExp(r'^-?\d+\.?\d*,\s*-?\d+\.?\d*$').hasMatch(cleanDisplayLoc);
    if ((isRawCoords || cleanDisplayLoc.isEmpty) && salesExPro.enquiryCustomerLocationCt.text.trim().isNotEmpty) {
      final ctLoc = salesExPro.enquiryCustomerLocationCt.text.trim();
      if (_isValidShiftingLocation(ctLoc)) {
        cleanDisplayLoc = ctLoc;
      }
    }

    // 1. If it's a Google Maps URL, open it directly
    if (isGoogleMapsUrl(cleanDisplayLoc)) {
      await openGoogleMapsLocation(cleanDisplayLoc);
      return;
    }

    // 2. If mapPro has a selectedLocation with valid coordinates, direct to it
    if (mapPro.selectedLocation != null &&
        _isValidCoordinates(mapPro.selectedLocation!.latitude, mapPro.selectedLocation!.longitude)) {
      await openGoogleMapsLocation(
          '${mapPro.selectedLocation!.latitude},${mapPro.selectedLocation!.longitude}');
      return;
    }

    // 3. Direct coordinates from cleanDisplayLoc text (decimal or DMS)
    final parsed = parseLatLngFromUrlOrText(cleanDisplayLoc);
    if (parsed != null && _isValidCoordinates(parsed.latitude, parsed.longitude)) {
      await openGoogleMapsLocation('${parsed.latitude},${parsed.longitude}');
      return;
    }

    // 4. Check direct numeric coordinates from taskData
    double? lat = widget.taskData.shiftedStreetLat ?? widget.taskData.latitude;
    double? lng = widget.taskData.shiftedStreetLong ?? widget.taskData.longitude;
    if (_isValidCoordinates(lat, lng)) {
      await openGoogleMapsLocation('$lat,$lng');
      return;
    }

    // 5. If cleanDisplayLoc is a non-empty location address / name
    if (_isValidShiftingLocation(cleanDisplayLoc)) {
      await openGoogleMapsLocation(cleanDisplayLoc);
      return;
    }

    // 6. Check taskData shiftingLocation, shiftedLocation, or location
    final candidates = [
      widget.taskData.shiftingLocation,
      widget.taskData.shiftedLocation,
      widget.taskData.location,
      widget.taskData.buildingLocation,
    ];
    for (final c in candidates) {
      if (c != null && _isValidShiftingLocation(c)) {
        await openGoogleMapsLocation(c.trim());
        return;
      }
    }

    // 7. Check if Customer Message contains a Google Maps URL
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final msgText = provider.messageController.text;
    if (msgText.isNotEmpty) {
      final urlRegex = RegExp(r'https?://[^\s<>"]+');
      final match = urlRegex.firstMatch(msgText);
      if (match != null && isGoogleMapsUrl(match.group(0)!)) {
        await openGoogleMapsLocation(match.group(0)!);
        return;
      }
    }

    // 8. If no assigned location found
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No assigned location found to open in Google Maps'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    final mapPro = Provider.of<MapProvider>(context, listen: false);
    mapPro.setSkipAutoLocation(true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      mapPro.clearMapControllers();
    });
    // Load regions first, then fetch and populate data
    _loadRegionsAndData();
  }

  Future<void> _loadRegionsAndData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      setState(() {
        userRole = prefs.getString('job_role') ?? '';
      });
      final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      // Load regions first
      provider.getRegionsForAddNewCustomer();
      // Wait for regions to load (check every 100ms, max 2 seconds)
      int attempts = 0;
      while (provider.regionList.isEmpty && attempts < 20) {
        await Future.delayed(const Duration(milliseconds: 100));
        attempts++;
      }
      // Now fetch and populate data
      await _fetchAndPopulateData();
    } catch (e) {
      print("Error loading regions and data: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _fetchAndPopulateData() async {
    try {
      final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      final mapPro = Provider.of<MapProvider>(context, listen: false);
      
      // Prevent automatic location fetching and clear map controllers while restoring data
      mapPro.setSkipAutoLocation(true);
      mapPro.clearMapControllers();
      
      // Fetch document from CUSTOMER_CARE_LOGS
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection("CUSTOMER_CARE_LOGS")
          .doc(widget.taskData.id)
          .get();

      if (!doc.exists) {
        // Try CUSTOMER_CARE_PENDING_TASKS
        doc = await FirebaseFirestore.instance
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(widget.taskData.id)
            .get();
      }

      final Map<String, dynamic> data = (doc.exists && doc.data() != null)
          ? (doc.data() as Map<String, dynamic>)
          : <String, dynamic>{};
        
      // Populate form fields safely using toString() to prevent TypeErrors (e.g. if numbers or other types are returned)
      provider.messageController.text = data['CUSTOMER_MESSAGE']?.toString() ?? widget.taskData.customerMessage;
      provider.streetNameForShiftCustomerController.text = data['SHIFTED_STREET_NAME']?.toString() ?? widget.taskData.shiftedStreetName ?? '';
      provider.landmarkShiftCustomerController.text = data['SHIFTED_LAND_MARK']?.toString() ?? widget.taskData.shiftedLandMark ?? '';
      provider.buildingNameShiftCustomerController.text = data['SHIFTED_BUILDING_NAME']?.toString() ?? widget.taskData.shiftedBuildingName ?? '';
      provider.buildingNumberShiftCustomerController.text = data['SHIFTED_BUILDING_NUMBER']?.toString() ?? widget.taskData.shiftedBuildingNumber ?? '';
      provider.floorNumberShiftCustomerController.text = data['SHIFTED_FLOOR']?.toString() ?? widget.taskData.shiftedFloor ?? '';
      provider.roomNumberShiftCustomerController.text = data['SHIFTED_ROOM_NUMBER']?.toString() ?? widget.taskData.shiftedRoomNumber ?? '';
      provider.bottlesCarriedShiftCustomerController.text = data['DSR_IN_SHIFT']?.toString() ?? widget.taskData.dsrInShift ?? '';
      provider.bottlesNeededShiftCustomerController.text = data['REQUIRED_BOTTLES']?.toString() ?? '';

      final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
      salesExPro.enquiryCustomerLocationCt.text = data['SHIFTED_LOCATION']?.toString() ?? widget.taskData.shiftedLocation ?? '';
      
      // Set shifting date
      if (data['SHIFTING_DATE'] != null) {
        try {
          DateTime? shiftingDate;
          if (data['SHIFTING_DATE'] is Timestamp) {
            shiftingDate = (data['SHIFTING_DATE'] as Timestamp).toDate();
          } else if (data['SHIFTING_DATE'] is String) {
            shiftingDate = DateTime.tryParse(data['SHIFTING_DATE']);
            if (shiftingDate == null) {
              // Try parsing DD-MM-YYYY format
              List<String> parts = data['SHIFTING_DATE'].split('-');
              if (parts.length == 3) {
                shiftingDate = DateTime(
                  int.parse(parts[2]),
                  int.parse(parts[1]),
                  int.parse(parts[0]),
                );
              }
            }
          }
          if (shiftingDate != null) {
            provider.setShiftingDate(shiftingDate);
          }
        } catch (e) {
          print("Error parsing shifting date: $e");
        }
      }

      // Debug print statements for location fields
      print("📍 [DEBUG EditShiftLocation] Firestore SHIFTING_LOCATION: ${data['SHIFTING_LOCATION']}");
      print("📍 [DEBUG EditShiftLocation] Firestore SHIFTED_LOCATION: ${data['SHIFTED_LOCATION']}");
      print("📍 [DEBUG EditShiftLocation] Firestore LOCATION: ${data['LOCATION']}");
      print("📍 [DEBUG EditShiftLocation] Firestore BUILDING_LOCATION: ${data['BUILDING_LOCATION']}");
      print("📍 [DEBUG EditShiftLocation] taskData.shiftingLocation: ${widget.taskData.shiftingLocation}");
      print("📍 [DEBUG EditShiftLocation] taskData.shiftedLocation: ${widget.taskData.shiftedLocation}");

      // 1. Try direct numeric coordinates from Firestore or taskData
      double? directLat = _parseDoubleVal(data['SHIFTED_STREET_LAT']) ??
            _parseDoubleVal(data['LATITUDE']) ??
            _parseDoubleVal(data['SHIFTED_LATITUDE']) ??
            _parseDoubleVal(data['LAT']) ??
            widget.taskData.shiftedStreetLat ??
            widget.taskData.latitude;

        double? directLng = _parseDoubleVal(data['SHIFTED_STREET_LONG']) ??
            _parseDoubleVal(data['LONGITUDE']) ??
            _parseDoubleVal(data['SHIFTED_LONGITUDE']) ??
            _parseDoubleVal(data['LONG']) ??
            _parseDoubleVal(data['LNG']) ??
            widget.taskData.shiftedStreetLong ??
            widget.taskData.longitude;

        if (_isValidCoordinates(directLat, directLng)) {
          final directLocation = LatLng(directLat!, directLng!);

          // Find display address string from candidates
          final candidates = [
            data['SHIFTING_LOCATION']?.toString(),
            data['SHIFTED_LOCATION']?.toString(),
            data['LOCATION']?.toString(),
            data['BUILDING_LOCATION']?.toString(),
            data['SHIFTED_STREET_NAME']?.toString(),
            widget.taskData.shiftingLocation,
            widget.taskData.shiftedLocation,
            widget.taskData.location,
            widget.taskData.buildingLocation,
          ];

          String? displayAddress;
          for (var c in candidates) {
            if (_isValidShiftingLocation(c)) {
              displayAddress = c!.trim();
              break;
            }
          }
          displayAddress ??= "${directLat.toStringAsFixed(6)}, ${directLng.toStringAsFixed(6)}";

          mapPro.setLocationAndAddress(directLocation, displayAddress);
          print("✅ Restored direct coordinates: $directLocation with address: $displayAddress");
        }

        // 2. If no direct coordinates set selectedLocation, process candidate location strings in priority order
        if (mapPro.selectedLocation == null) {
          final candidates = [
            data['SHIFTING_LOCATION']?.toString(),
            data['SHIFTED_LOCATION']?.toString(),
            data['LOCATION']?.toString(),
            data['BUILDING_LOCATION']?.toString(),
            widget.taskData.shiftingLocation,
            widget.taskData.shiftedLocation,
            widget.taskData.location,
            widget.taskData.buildingLocation,
          ];

          String? locationAddress;
          for (var c in candidates) {
            if (_isValidShiftingLocation(c)) {
              locationAddress = c!.trim();
              break;
            }
          }

          print("📍 [DEBUG EditShiftLocation] Selected locationAddress to display: $locationAddress");

          if (locationAddress != null && locationAddress.isNotEmpty) {
            mapPro.setSelectedAddress(locationAddress);
            print("✅ Set initial location display text: $locationAddress");

            final isMapUrl = isGoogleMapsUrl(locationAddress);
            if (isMapUrl) {
              final directCoords = parseLatLngFromUrlOrText(locationAddress);
              if (directCoords != null) {
                mapPro.setLocationAndAddress(directCoords, locationAddress);
              }
              final urlRegex = RegExp(r'https?://[^\s]+');
              final match = urlRegex.firstMatch(locationAddress);
              final targetUrl = match != null ? match.group(0)! : locationAddress;
              await mapPro.tryExtractLocationFromUrl(targetUrl);
              print("✅ Extracting location from Google Maps URL: $targetUrl");
            } else {
              final coordMatch = RegExp(r'(-?\d+\.\d+),\s*(-?\d+\.\d+)').firstMatch(locationAddress);
              if (coordMatch != null) {
                try {
                  final lat = double.tryParse(coordMatch.group(1)!);
                  final lng = double.tryParse(coordMatch.group(2)!);
                  if (_isValidCoordinates(lat, lng)) {
                    final location = LatLng(lat!, lng!);
                    mapPro.setLocationAndAddress(location, locationAddress);
                    print("✅ Restored location from coordinates: $locationAddress ($location)");

                    try {
                      placemarkFromCoordinates(lat, lng).then((placemarks) {
                        if (placemarks.isNotEmpty) {
                          final place = placemarks.first;
                          final nameParts = [
                            if (place.subLocality?.isNotEmpty ?? false) place.subLocality!,
                            if (place.locality?.isNotEmpty ?? false) place.locality!,
                            if (place.country?.isNotEmpty ?? false) place.country!,
                          ];
                          final readableName = nameParts.where((e) => e.isNotEmpty).join(', ');
                          if (readableName.isNotEmpty) {
                            mapPro.setLocationAndAddress(location, readableName);
                            print("✅ Resolved location name for display: $readableName");
                          }
                        }
                      }).catchError((e) {
                        print("Error reverse geocoding for display name: $e");
                      });
                    } catch (e) {
                      print("Error initiating reverse geocoding: $e");
                    }
                  }
                } catch (e) {
                  print("Error parsing coordinates: $e");
                }
              } else {
                try {
                  final locations = await locationFromAddress(locationAddress);
                  if (locations.isNotEmpty) {
                    final loc = LatLng(locations.first.latitude, locations.first.longitude);
                    if (_isValidCoordinates(loc.latitude, loc.longitude)) {
                      mapPro.setLocationAndAddress(loc, locationAddress);
                      print("✅ Restored location via forward geocoding: $loc");
                    }
                  }
                } catch (e) {
                  print("Forward geocoding error for '$locationAddress': $e");
                }
              }
            }
          }
        }

        // 3. Also check if Customer Message contains a Google Maps link if no location was extracted yet
        if (mapPro.selectedLocation == null && provider.messageController.text.isNotEmpty) {
          final msgText = provider.messageController.text;
          final msgHasMapUrl = msgText.contains("maps.app.goo.gl") ||
                               msgText.contains("goo.gl/maps") ||
                               msgText.contains("google.com/maps") ||
                               msgText.contains("maps.google.com");
          if (msgHasMapUrl) {
            final urlRegex = RegExp(r'https?://[^\s]+');
            final match = urlRegex.firstMatch(msgText);
            if (match != null) {
              await mapPro.tryExtractLocationFromUrl(match.group(0)!);
              print("✅ Extracted location from Customer Message Google Maps link: ${match.group(0)}");
            }
          }
        }

        // 4. If still no location, check registered building in BUILDINGS collection
        if (mapPro.selectedLocation == null) {
          final bName = data['SHIFTED_BUILDING_NAME']?.toString() ?? data['BUILDING_NAME']?.toString() ?? widget.taskData.shiftedBuildingName ?? widget.taskData.buildingName;
          final bId = data['BUILDING_ID']?.toString() ?? widget.taskData.buildingId;

          if (bId != null && bId.trim().isNotEmpty) {
            try {
              final bDoc = await FirebaseFirestore.instance.collection('BUILDINGS').doc(bId.trim()).get();
              if (bDoc.exists && bDoc.data() != null) {
                final bData = bDoc.data()!;
                final bLat = _parseDoubleVal(bData['LATITUDE']) ?? _parseDoubleVal(bData['LAT']);
                final bLng = _parseDoubleVal(bData['LONGITUDE']) ?? _parseDoubleVal(bData['LONG']) ?? _parseDoubleVal(bData['LNG']);
                if (_isValidCoordinates(bLat, bLng)) {
                  final bLoc = LatLng(bLat!, bLng!);
                  final bAddr = bData['BUILDING_LOCATION']?.toString() ?? bData['LOCATION']?.toString() ?? bName ?? bId;
                  mapPro.setLocationAndAddress(bLoc, bAddr);
                  print("✅ Restored location from registered Building doc by ID: $bLoc");
                }
              }
            } catch (e) {
              print("Error fetching building location by ID: $e");
            }
          }

          if (mapPro.selectedLocation == null && bName != null && bName.trim().isNotEmpty) {
            try {
              final bQuery = await FirebaseFirestore.instance
                  .collection('BUILDINGS')
                  .where('BUILDING_NAME', isEqualTo: bName.trim())
                  .limit(1)
                  .get();
              if (bQuery.docs.isNotEmpty) {
                final bData = bQuery.docs.first.data();
                final bLat = _parseDoubleVal(bData['LATITUDE']) ?? _parseDoubleVal(bData['LAT']);
                final bLng = _parseDoubleVal(bData['LONGITUDE']) ?? _parseDoubleVal(bData['LONG']) ?? _parseDoubleVal(bData['LNG']);
                if (_isValidCoordinates(bLat, bLng)) {
                  final bLoc = LatLng(bLat!, bLng!);
                  final bAddr = bData['BUILDING_LOCATION']?.toString() ?? bData['LOCATION']?.toString() ?? bName;
                  mapPro.setLocationAndAddress(bLoc, bAddr);
                  print("✅ Restored location from registered Building doc by Name: $bLoc");
                }
              }
            } catch (e) {
              print("Error fetching building location from BUILDINGS collection: $e");
            }
          }
        }

        // Set region - wait for regionList to be populated
        String shiftedRegion = data['SHIFTED_REGION']?.toString() ?? widget.taskData.shiftedRegion ?? widget.taskData.region;
        if (shiftedRegion.isNotEmpty) {
          // Wait a bit more if regionList is still empty (with longer timeout)
          int attempts = 0;
          while (provider.regionList.isEmpty && attempts < 30) {
            await Future.delayed(const Duration(milliseconds: 100));
            attempts++;
          }
          
          // Additional wait to ensure notifyListeners has been called and regionList is stable
          // await Future.delayed(const Duration(milliseconds: 300));
          
          // Find and select the region in the list
          bool regionFound = false;
          for (int i = 0; i < provider.regionList.length; i++) {
            if (provider.regionList[i].regionName == shiftedRegion) {
              // Set region first (this updates regionName and regionId)
              provider.toggleRegion(shiftedRegion, provider.regionList[i].regionId);
              // Update region for product price change
              provider.updateRegionForProductPriceChange(shiftedRegion);
              // Then select it in the UI (this updates isSelected flags)
              provider.selectRegion(i);
              // Fetch routes for the region
              await provider.getRoutesByRegionCCForRoute(context, shiftedRegion);
              String? shiftedLocation = data['SHIFTED_LOCATION']?.toString() ?? widget.taskData.shiftedLocation;
              await provider.getBuildingsByRegion(shiftedRegion, shiftedLocation);
              regionFound = true;
              print("✅ Restored region: $shiftedRegion (index: $i, id: ${provider.regionList[i].regionId})");
              print("✅ Region isSelected: ${provider.regionList[i].isSelected}");
              // Force a rebuild to ensure UI updates
              if (mounted) {
                setState(() {});
              }
              // Wait a bit more to ensure state is propagated
              await Future.delayed(const Duration(milliseconds: 100));
              break;
            }
          }
          if (!regionFound) {
            print("⚠️ Region '$shiftedRegion' not found in regionList (length: ${provider.regionList.length})");
            print("Available regions: ${provider.regionList.map((r) => r.regionName).toList()}");
          }
        }

        // Set route - populate both routeNo and routeController so it displays
        String shiftedRoute = data['SHIFTED_ROUTE']?.toString() ?? widget.taskData.shiftedRoute ?? '';
        if (shiftedRoute.isNotEmpty) {
          provider.selectedPhoneOrderRouteId = shiftedRoute;
          // Also set routeNo and routeController so the field displays the route
          provider.setRoute(shiftedRoute, provider.routeID.isNotEmpty ? provider.routeID : provider.generateRouteId(shiftedRoute));
          print("✅ Restored route: $shiftedRoute");
        }

        // Fetch location list for the restored route and region to prevent false warnings on load
        if (shiftedRoute.isNotEmpty && shiftedRegion.isNotEmpty) {
          final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
          await salesExPro.fetchLocation(shiftedRoute, shiftedRegion);
        }

        // Load image if exists
        if (data['image'] != null) {
          try {
            if (data['image'] is Blob) {
              provider.selectedShiftLocationImage = (data['image'] as Blob).bytes as Uint8List?;
            } else if (data['image'] is Uint8List) {
              provider.selectedShiftLocationImage = data['image'] as Uint8List;
            }
          } catch (e) {
            print("Error loading image: $e");
          }
        } else if (widget.taskData.photo != null) {
          provider.selectedShiftLocationImage = widget.taskData.photo;
        }

        // Set delivery days
        if (data['DELIVERY_DAY'] != null) {
          if (data['DELIVERY_DAY'] is List) {
            provider.setShiftDeliveryDays(List<String>.from(data['DELIVERY_DAY']));
            print("✅ Restored delivery days: ${provider.selectedShiftDeliveryDays}");
          }
        }
    } catch (e) {
      print("Error fetching data: $e");
      showSnackbar(context, "Error loading data: $e");
    } finally {
      // Clear delivery days if it's a new task, but here it's always editing existing
      // so we don't clear here. Clearing should happen in clearShiftCustomer.
      setState(() {
        isLoading = false;
      });
      
      // Auto location fetching is kept disabled on edit screen so current device GPS is not fetched automatically
      
      // After loading is complete, ensure region selection is visible
      // Use post-frame callback to ensure UI is built before checking
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
        String shiftedRegion = widget.taskData.shiftedRegion ?? widget.taskData.region ?? '';
        if (shiftedRegion.isNotEmpty && provider.regionList.isNotEmpty) {
          // Double-check region selection is applied
          bool hasSelectedRegion = provider.regionList.any((r) => r.isSelected);
          if (!hasSelectedRegion) {
            // Region not selected, try again
            for (int i = 0; i < provider.regionList.length; i++) {
              if (provider.regionList[i].regionName == shiftedRegion) {
                provider.selectRegion(i);
                provider.toggleRegion(shiftedRegion, provider.regionList[i].regionId);
                final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                provider.getBuildingsByRegion(shiftedRegion, salesExPro.enquiryCustomerLocationCt.text.trim());
                print("🔄 Re-selected region after UI build: $shiftedRegion (index: $i)");
                if (mounted) {
                  setState(() {});
                }
                break;
              }
            }
          }
        }
      });
    }
  }

  Future<bool>? _buildingCheckFuture;
  String? _lastCheckedName;
  String? _lastCheckedNumber;

  Future<bool> _checkIfBuildingExistsInDb(String name, String number) async {
    final cleanName = name.trim();
    final cleanNumber = number.trim();

    if (cleanName.isEmpty && cleanNumber.isEmpty) return false;

    // Check local buildingList in provider first
    try {
      final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      bool existsInList = provider.buildingList.any((b) {
        final nameMatch = cleanName.isEmpty || b.buildingName.trim().toLowerCase() == cleanName.toLowerCase();
        final numMatch = cleanNumber.isEmpty || b.buildingNumber.trim().toLowerCase() == cleanNumber.toLowerCase();
        return nameMatch && numMatch;
      });
      if (existsInList) return true;
    } catch (_) {}

    try {
      if (cleanName.isNotEmpty && cleanNumber.isNotEmpty) {
        final querySnapshot = await FirebaseFirestore.instance
            .collection('BUILDINGS')
            .where('BUILDING_NAME', isEqualTo: cleanName)
            .where('BUILDING_NUMBER', isEqualTo: cleanNumber)
            .limit(1)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          return true;
        }
      }
      
      if (cleanName.isNotEmpty) {
        final queryByName = await FirebaseFirestore.instance
            .collection('BUILDINGS')
            .where('BUILDING_NAME', isEqualTo: cleanName)
            .get();
        for (var doc in queryByName.docs) {
          final data = doc.data();
          final dbName = data['BUILDING_NAME']?.toString().toLowerCase().trim() ?? '';
          final dbNumber = data['BUILDING_NUMBER']?.toString().toLowerCase().trim() ?? '';
          if (dbName == cleanName.toLowerCase() && (cleanNumber.isEmpty || dbNumber == cleanNumber.toLowerCase())) {
            return true;
          }
        }
      } else if (cleanNumber.isNotEmpty) {
        final queryByNumber = await FirebaseFirestore.instance
            .collection('BUILDINGS')
            .where('BUILDING_NUMBER', isEqualTo: cleanNumber)
            .get();
        for (var doc in queryByNumber.docs) {
          final data = doc.data();
          final dbNumber = data['BUILDING_NUMBER']?.toString().toLowerCase().trim() ?? '';
          if (dbNumber == cleanNumber.toLowerCase()) {
            return true;
          }
        }
      }
      
      return false;
    } catch (e) {
      print("Error checking building existence: $e");
      return false;
    }
  }

  void _invalidateBuildingCheckCache() {
    _lastCheckedName = null;
    _lastCheckedNumber = null;
  }

  Future<bool> _getBuildingCheckFuture(String name, String number) {
    if (name != _lastCheckedName || number != _lastCheckedNumber) {
      _lastCheckedName = name;
      _lastCheckedNumber = number;
      _buildingCheckFuture = _checkIfBuildingExistsInDb(name, number);
    }
    return _buildingCheckFuture!;
  }

  Future<void> _selectDate(BuildContext context) async {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.shiftingDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      provider.setShiftingDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    print(widget.taskData);
    print("widget.taskData");
    print("Customer ID: ${widget.taskData.customerId}");
    print("Shifted Location: ${widget.taskData.shiftedLocation}");
    print("Shifted building name: ${widget.taskData.shiftedBuildingName}");
    print("Shifted building number: ${widget.taskData.shiftedBuildingNumber}");

    // Define a consistent TextFormField style
    InputDecoration textFieldDecoration = const InputDecoration(
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      isDense: true,
    );

    TextStyle textFieldStyle = TextStyle(
      fontSize: font10 + 2,
      fontWeight: wt400,
      color: black1111,
    );

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Edit Shift Location",
        fontSize: 18,
        fontWeight: wt500,
        onBackPressed: () {
          finish(context);
        },
      ),
      body: isLoading
          ? Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5))
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Consumer2<CustomerCareWebMainProvider, MapProvider>(
                  builder: (context2, provider, mapPro, child) {
                    return Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Customer Message
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  border: Border.all(width: 1, color: Colors.black12),
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteFFFF,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 10, top: 7),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Customer Message",
                                        fontSize: font10 + 2,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                      TextFormField(
                                          enabled: false,
                                        controller: provider.messageController,
                                        decoration: textFieldDecoration.copyWith(
                                          contentPadding: const EdgeInsets.only(top: 5),
                                        ),
                                        style: TextStyle(
                                          fontSize: font11 + 2,
                                          fontWeight: wt400,
                                          color: black1111,
                                        ),
                                        maxLines: 3,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              // Region Selection
                              Row(
                                children: [
                                  Text(
                                    "Select Region",
                                    style: TextStyle(
                                      fontSize: font10 + 2,
                                      fontWeight: wt400,
                                      color: grey9B9B,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                // Keep the region section compact and scrollable (don't show full list)
                                height: 56,
                                child: ListView.separated(
                                  padding: EdgeInsets.zero,
                                  scrollDirection: Axis.horizontal,
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: provider.regionList.length,
                                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                                  itemBuilder: (context, index) {
                                    final region = provider.regionList[index];
                                    return GestureDetector(
                                      onTap: null,
                                      child: Container(
                                        width: 160,
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(17),
                                          color: region.isSelected ? blue8ED0 : whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.location_on_rounded,
                                              color: region.isSelected ? whiteFFFF : grey5454,
                                              size: 16,
                                            ),
                                            sizedBoxWT10,
                                            Expanded(
                                              child: Text(
                                                region.regionName,
                                                style: TextStyle(
                                                  fontSize: font10,
                                                  fontWeight: wt400,
                                                  color: region.isSelected ? whiteFFFF : grey5454,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          RouteSelectorSalesManager(enabled: userRole == 'Sales Manager'),
                          // Location and Route - Responsive Layout
                          LayoutBuilder(
                            builder: (context, constraints) {
                              bool isMobile = constraints.maxWidth < 600;
                              return isMobile
                                  ? Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        // Route Section
                                        // Previous Assignment details card
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade50,
                                            border: Border.all(color: Colors.blue.shade100),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Previous Details",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.blue.shade900,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text_Widget(
                                                text: "Previous Route : ${widget.taskData.routeNumber ?? 'N/A'}",
                                                fontSize: font10 + 2,
                                                fontweight: wt500,
                                                color: Colors.blue.shade800,
                                              ),
                                              Text_Widget(
                                                text: "Previous Building : ${widget.taskData.buildingName ?? 'N/A'}",
                                                fontSize: font10 + 2,
                                                fontweight: wt500,
                                                color: Colors.blue.shade800,
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT15,
                                        // Location
                                        Text_Widget(
                                          text: "Location",
                                          fontSize: font10 + 2,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Consumer<SalesExecutiveProvider>(
                                          builder: (context, salesExPro, child) {
                                            return Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: height / 18,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: whiteFFFF,
                                                    borderRadius: BorderRadius.circular(12),
                                                  ),
                                                  child: TextFormField(
                                                    controller: salesExPro.enquiryCustomerLocationCt,
                                                    onChanged: (val) {
                                                      final selectedRegion = provider.regionName.isNotEmpty ? provider.regionName : (widget.taskData.shiftedRegion ?? widget.taskData.region ?? "");
                                                      provider.getBuildingsByRegion(selectedRegion, val.trim());
                                                    },
                                                    decoration: InputDecoration(
                                                      border: InputBorder.none,
                                                      contentPadding: const EdgeInsets.symmetric(
                                                        horizontal: 12,
                                                        vertical: 14,
                                                      ),
                                                      hintText: "Select or Type Location",
                                                      hintStyle: TextStyle(
                                                        fontSize: font10 + 2,
                                                        fontWeight: wt400,
                                                        color: Colors.grey,
                                                      ),
                                                      suffixIcon: InkWell(
                                                        onTap: () async {
                                                          final selectedRegion = provider.regionName.isNotEmpty ? provider.regionName : (widget.taskData.shiftedRegion ?? widget.taskData.region ?? "");
                                                          final selectedRoute = provider.routeController.text.isNotEmpty 
                                                              ? provider.routeController.text 
                                                              : (provider.routeNo ?? widget.taskData.shiftedRoute ?? widget.taskData.routeNumber ?? "");

                                                          salesExPro.fetchLocation(selectedRoute, selectedRegion);
                                                          salesExPro.setSelectedLocation();
                                                          await showLocationBottomSheet(
                                                              context,
                                                              salesExPro.enquiryCustomerLocationCt.text,
                                                              selectedRoute,
                                                              selectedRegion,
                                                              _formKey,
                                                              showAddOption: true);
                                                          final loc = salesExPro.enquiryCustomerLocationCt.text.trim();
                                                          if (loc.isNotEmpty) {
                                                            provider.getBuildingsByRegion(selectedRegion, loc);
                                                          }
                                                        },
                                                        child: const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 40),
                                                      ),
                                                    ),
                                                    style: textFieldStyle,
                                                    validator: (value) {
                                                      final bName = provider.buildingNameShiftCustomerController.text.trim();
                                                      if ((value == null || value.trim().isEmpty) && bName.isEmpty) {
                                                        return 'Please select or type Building Name or Number';
                                                      }
                                                      return null;
                                                    },
                                                  ),
                                                ),
                                                if (salesExPro.enquiryCustomerLocationCt.text.isNotEmpty && !salesExPro.locationList.any((loc) =>
                                                    loc.locationName.trim().toLowerCase() == salesExPro.enquiryCustomerLocationCt.text.trim().toLowerCase())) ...[
                                                  sizedBoxHT10,
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                    decoration: BoxDecoration(
                                                      color: Colors.amber.shade50,
                                                      border: Border.all(color: Colors.amber.shade300),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 18),
                                                        const SizedBox(width: 8),
                                                        Expanded(
                                                          child: Text(
                                                            "Location '${salesExPro.enquiryCustomerLocationCt.text}' is not registered under this route and region.",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: 11,
                                                              fontWeight: FontWeight.w500,
                                                              color: Colors.amber.shade900,
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(width: 8),
                                                        InkWell(
                                                          onTap: () async {
                                                            final selectedRegion = provider.regionName.isNotEmpty ? provider.regionName : (widget.taskData.shiftedRegion ?? widget.taskData.region ?? "");
                                                            final selectedRoute = provider.routeController.text.isNotEmpty 
                                                                ? provider.routeController.text 
                                                                : (provider.routeNo ?? widget.taskData.shiftedRoute ?? widget.taskData.routeNumber ?? "");
                                                            await showLocationBottomSheet(
                                                                context,
                                                                salesExPro.enquiryCustomerLocationCt.text,
                                                                selectedRoute,
                                                                selectedRegion,
                                                                _formKey,
                                                                showAddOption: true);
                                                            final loc = salesExPro.enquiryCustomerLocationCt.text.trim();
                                                            if (loc.isNotEmpty) {
                                                              provider.getBuildingsByRegion(selectedRegion, loc);
                                                            }
                                                          },
                                                          child: Text(
                                                            "Add Location",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: 11,
                                                              fontWeight: FontWeight.bold,
                                                              color: blue3F9D,
                                                              decoration: TextDecoration.underline,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ],
                                            );
                                          },
                                        ),
                                        sizedBoxHT15,
                                        Text_Widget(
                                          text: "Building Name",
                                          fontSize: font10 + 2,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          height: height / 18,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller: provider.buildingNameShiftCustomerController,
                                            onChanged: (val) {
                                              _invalidateBuildingCheckCache();
                                              setState(() {});
                                            },
                                            decoration: textFieldDecoration.copyWith(
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                                              suffixIcon: InkWell(
                                                onTap: () => _showBuildingNameBottomSheet(context, provider),
                                                child: const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 28),
                                              ),
                                            ),
                                            style: textFieldStyle,
                                            readOnly: false,
                                            validator: (value) {
                                              final bNumber = provider.buildingNumberShiftCustomerController.text.trim();
                                              if ((value == null || value.trim().isEmpty) && bNumber.isEmpty) {
                                                return 'Please select or type Building Name or Number';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        Text_Widget(
                                          text: "Building Number",
                                          fontSize: font10 + 2,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          height: height / 18,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller: provider.buildingNumberShiftCustomerController,
                                            onChanged: (val) {
                                              _invalidateBuildingCheckCache();
                                              setState(() {});
                                            },
                                            decoration: textFieldDecoration.copyWith(
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                                              suffixIcon: InkWell(
                                                onTap: () => _showBuildingNumberBottomSheet(context, provider),
                                                child: const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 28),
                                              ),
                                            ),
                                            style: textFieldStyle,
                                            readOnly: false,
                                            validator: (value) {
                                              final bName = provider.buildingNameShiftCustomerController.text.trim();
                                              if ((value == null || value.trim().isEmpty) && bName.isEmpty) {
                                                return 'Please select or type Building Name or Number';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        if (provider.buildingNameShiftCustomerController.text.isNotEmpty)
                                          FutureBuilder<bool>(
                                            future: _getBuildingCheckFuture(
                                              provider.buildingNameShiftCustomerController.text,
                                              provider.buildingNumberShiftCustomerController.text,
                                            ),
                                            builder: (context, snapshot) {
                                              if (snapshot.connectionState == ConnectionState.waiting) {
                                                return const SizedBox.shrink();
                                              }
                                              final exists = snapshot.data ?? false;
                                              if (exists) {
                                                return const SizedBox.shrink();
                                              }
                                              return Column(
                                                children: [
                                                  sizedBoxHT10,
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                    decoration: BoxDecoration(
                                                      color: Colors.amber.shade50,
                                                      border: Border.all(color: Colors.amber.shade300),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 18),
                                                        const SizedBox(width: 8),
                                                        Expanded(
                                                          child: Text(
                                                            "Building '${provider.buildingNameShiftCustomerController.text}' (No: ${provider.buildingNumberShiftCustomerController.text}) is not registered.",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: 11,
                                                              fontWeight: FontWeight.w500,
                                                              color: Colors.amber.shade900,
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(width: 8),
                                                        InkWell(
                                                          onTap: () {
                                                            final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                                                            _addNewBuildingBottomSheet(
                                                              context,
                                                              provider.selectedPhoneOrderRouteId ?? provider.routeNo ?? '',
                                                              provider.regionName ?? '',
                                                              salesExPro.enquiryCustomerLocationCt.text.trim(),
                                                              initialName: provider.buildingNameShiftCustomerController.text,
                                                              initialNumber: provider.buildingNumberShiftCustomerController.text,
                                                            );
                                                          },
                                                          child: Text(
                                                            "Add Building",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: 11,
                                                              fontWeight: FontWeight.bold,
                                                              color: blue3F9D,
                                                              decoration: TextDecoration.underline,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),

                                        sizedBoxHT10,
                                        Row(
                                          children: [
                                            RichText(
                                              text: TextSpan(
                                                text: 'Floor Number',
                                                style: TextStyle(
                                                  fontSize: font10 + 2,
                                                  fontWeight: wt400,
                                                  color: grey9B9B,
                                                ),
                                                children: const [
                                                  TextSpan(
                                                    text: ' *',
                                                    style: TextStyle(
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          height: height / 22,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller: provider.floorNumberShiftCustomerController,
                                            decoration: textFieldDecoration,
                                            style: textFieldStyle,
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return 'This cannot be empty';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        Text_Widget(
                                          text: "Room Number",
                                          fontSize: font10 + 2,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          height: height / 22,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller: provider.roomNumberShiftCustomerController,
                                            decoration: textFieldDecoration,
                                            style: textFieldStyle,
                                          ),
                                        ),
                                        sizedBoxHT10,



                                        sizedBoxHT10,
                                        // Location
                                        Text_Widget(
                                          text: "Map Location",
                                          fontSize: font10 + 2,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Builder(
                                          builder: (context) {
                                            String displayLoc = mapPro.address.trim();
                                            if (!_isValidShiftingLocation(displayLoc)) {
                                              if (_isValidShiftingLocation(widget.taskData.shiftingLocation)) {
                                                displayLoc = widget.taskData.shiftingLocation!.trim();
                                              } else if (_isValidShiftingLocation(widget.taskData.shiftedLocation)) {
                                                displayLoc = widget.taskData.shiftedLocation!.trim();
                                              } else if (_isValidShiftingLocation(widget.taskData.location)) {
                                                displayLoc = widget.taskData.location!.trim();
                                              } else {
                                                displayLoc = '';
                                              }
                                            }
                                            final bool isMapUrl = isGoogleMapsUrl(displayLoc);

                                            void openMapPicker() => _openMapPicker(context, mapPro, displayLoc);
                                            void openGoogleMaps() => _directToGoogleMaps(context, mapPro, displayLoc);

                                            return InkWell(
                                              onTap: openMapPicker,
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                height: height / 22,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text_Widget(
                                                        text: displayLoc.isNotEmpty ? ' $displayLoc' : 'No location selected',
                                                        fontSize: font10 + 2,
                                                        fontweight: wt400,
                                                        color: isMapUrl ? blue3F9D : blue8ED0,
                                                        maxLine: 1,
                                                        textOverflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        Tooltip(
                                                          message: "Open in Google Maps",
                                                          child: InkWell(
                                                            onTap: openGoogleMaps,
                                                            child: const Padding(
                                                              padding: EdgeInsets.symmetric(horizontal: 4),
                                                              child: Icon(
                                                                Icons.link,
                                                                color: Color(0xFF3F9DD1),
                                                                size: 20,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(width: 4),
                                                        InkWell(
                                                          onTap: openMapPicker,
                                                          child: Image.asset("assets/mapButton.png"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                        sizedBoxHT20,


                                        RichText(
                                          text: TextSpan(
                                            text: 'Delivery Days',
                                            style: TextStyle(
                                              fontSize: font10 + 2,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        SizedBox(
                                          height: 40,
                                          child: ListView.separated(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: provider.weekDays.length,
                                            separatorBuilder: (_, __) => const SizedBox(width: 8),
                                            itemBuilder: (context, index) {
                                              final day = provider.weekDays[index];
                                              final isSelected = provider.selectedShiftDeliveryDays.contains(day);
                                              return GestureDetector(
                                                onTap: () {
                                                  provider.toggleShiftDeliveryDay(day);
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                                  decoration: BoxDecoration(
                                                    color: isSelected ? blue8ED0 : whiteFFFF,
                                                    borderRadius: BorderRadius.circular(20),
                                                    border: Border.all(
                                                      color: isSelected ? Colors.transparent : Colors.black12,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      day,
                                                      style: TextStyle(
                                                        fontSize: font10,
                                                        color: isSelected ? whiteFFFF : black1111,
                                                        fontWeight: isSelected ? wt600 : wt400,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        sizedBoxHT10,

                                        // Street Name
                                        Text_Widget(
                                          text: "Street Name",
                                          fontSize: font10 + 2,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          height: height / 22,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller: provider.streetNameForShiftCustomerController,
                                            decoration: textFieldDecoration,
                                            style: textFieldStyle,
                                          ),
                                        ),
                                        sizedBoxHT20,
                                        // Landmark
                                        Text_Widget(
                                          text: "Landmark",
                                          fontSize: font10 + 2,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          height: height / 22,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller: provider.landmarkShiftCustomerController,
                                            decoration: textFieldDecoration,
                                            style: textFieldStyle,
                                          ),
                                        ),
                                        sizedBoxHT20,
                                        // Building Number, Floor, Room Number - Stacked on mobile

                                        // sizedBoxHT10,
                                        // Row(
                                        //   children: [
                                        //     RichText(
                                        //       text: TextSpan(
                                        //         text: 'Floor Number',
                                        //         style: TextStyle(
                                        //           fontSize: font10 + 2,
                                        //           fontWeight: wt400,
                                        //           color: grey9B9B,
                                        //         ),
                                        //         children: const [
                                        //           TextSpan(
                                        //             text: ' *',
                                        //             style: TextStyle(
                                        //               color: Colors.red,
                                        //             ),
                                        //           ),
                                        //         ],
                                        //       ),
                                        //     ),
                                        //   ],
                                        // ),
                                        // sizedBoxHT5,
                                        // Container(
                                        //   padding: const EdgeInsets.symmetric(vertical: 10),
                                        //   height: height / 22,
                                        //   width: double.infinity,
                                        //   decoration: BoxDecoration(
                                        //     color: whiteFFFF,
                                        //     borderRadius: BorderRadius.circular(12),
                                        //   ),
                                        //   child: TextFormField(
                                        //     controller: provider.floorNumberShiftCustomerController,
                                        //     decoration: textFieldDecoration,
                                        //     style: textFieldStyle,
                                        //     validator: (value) {
                                        //       if (value == null || value.isEmpty) {
                                        //         return 'This cannot be empty';
                                        //       }
                                        //       return null;
                                        //     },
                                        //   ),
                                        // ),
                                        // sizedBoxHT10,
                                        // Text_Widget(
                                        //   text: "Room Number",
                                        //   fontSize: font10 + 2,
                                        //   fontweight: wt400,
                                        //   color: grey9B9B,
                                        // ),
                                        // sizedBoxHT5,
                                        // Container(
                                        //   padding: const EdgeInsets.symmetric(vertical: 10),
                                        //   height: height / 22,
                                        //   width: double.infinity,
                                        //   decoration: BoxDecoration(
                                        //     color: whiteFFFF,
                                        //     borderRadius: BorderRadius.circular(12),
                                        //   ),
                                        //   child: TextFormField(
                                        //     controller: provider.roomNumberShiftCustomerController,
                                        //     decoration: textFieldDecoration,
                                        //     style: textFieldStyle,
                                        //   ),
                                        // ),
                                        // sizedBoxHT10,



                                        RichText(
                                          text: TextSpan(
                                            text: 'Shifting Date',
                                            style: TextStyle(
                                              fontSize: font10 + 2,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT5,
                                        Consumer<CustomerCareWebMainProvider>(
                                          builder: (context, provider, _) {
                                            return Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                GestureDetector(
                                                  onTap: () => _selectDate(context),
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                    height: height / 22,
                                                    width: double.infinity,
                                                    decoration: BoxDecoration(
                                                      color: whiteFFFF,
                                                      borderRadius: BorderRadius.circular(12),
                                                      border: Border.all(color: Colors.black12),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Text_Widget(
                                                          text: provider.shiftingDate != null
                                                              ? "${provider.shiftingDate!.day}-${provider.shiftingDate!.month}-${provider.shiftingDate!.year}"
                                                              : "Select Date",
                                                          fontSize: font10 + 2,
                                                          fontweight: wt400,
                                                          color: black1111,
                                                        ),
                                                        const Icon(Icons.calendar_month, color: blue3F9D, size: 15),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                if (provider.shiftingDateError != null)
                                                  Padding(
                                                    padding: const EdgeInsets.only(top: 5, left: 8),
                                                    child: Text(
                                                      provider.shiftingDateError!,
                                                      style: const TextStyle(color: Colors.red, fontSize: 12),
                                                    ),
                                                  ),
                                              ],
                                            );
                                          },
                                        ),
                                        sizedBoxHT10,
                                        // Bottles carried during shift
                                        RichText(
                                          text: TextSpan(
                                            text: 'Bottles carried during shift',
                                            style: TextStyle(
                                              fontSize: font10 + 2,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          height: height / 22,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return 'This cannot be empty';
                                              }
                                              return null;
                                            },
                                            controller: provider.bottlesCarriedShiftCustomerController,
                                            decoration: textFieldDecoration,
                                            style: textFieldStyle,
                                            keyboardType: TextInputType.number,
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        // Shifting Date

                                        // Bottles need in new location
                                        RichText(
                                          text: TextSpan(
                                            text: 'Bottles need in new location',
                                            style: TextStyle(
                                              fontSize: font10 + 2,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          height: height / 22,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return 'This cannot be empty';
                                              }
                                              return null;
                                            },
                                            controller: provider.bottlesNeededShiftCustomerController,
                                            decoration: textFieldDecoration,
                                            style: textFieldStyle,
                                            keyboardType: TextInputType.number,
                                          ),
                                        ),
                                        sizedBoxHT10,
                              //           if (provider.buildingNameShiftCustomerController.text.isNotEmpty && !provider.buildingList.any((location) =>
                              //               location.buildingName.trim().toLowerCase() == provider.buildingNameShiftCustomerController.text.trim().toLowerCase() &&
                              //               location.buildingNumber.trim().toLowerCase() == provider.buildingNumberShiftCustomerController.text.trim().toLowerCase())) ...[
                              //             sizedBoxHT10,
                              //             Container(
                              //               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              //               decoration: BoxDecoration(
                              //                 color: Colors.amber.shade50,
                              //                 border: Border.all(color: Colors.amber.shade300),
                              //                 borderRadius: BorderRadius.circular(12),
                              //               ),
                              //               child: Row(
                              //                 children: [
                              //                   Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 18),
                              //                   const SizedBox(width: 8),
                              //                   Expanded(
                              //                     child: Text(
                              // "No building found with the name '${provider.buildingNameShiftCustomerController.text}' and number '${provider.buildingNumberShiftCustomerController.text}'. Please add this building first.",
                              //                       style: GoogleFonts.poppins(
                              //                         fontSize: 11,
                              //                         fontWeight: FontWeight.w500,
                              //                         color: Colors.amber.shade900,
                              //                       ),
                              //                     ),
                              //                   ),
                              //                   const SizedBox(width: 8),
                              //                   InkWell(
                              //                     onTap: () {
                              //                       _addNewBuildingBottomSheet(
                              //                         context,
                              //                         provider.selectedPhoneOrderRouteId ?? provider.routeNo ?? '',
                              //                         provider.regionName ?? '',
                              //                         initialName: provider.buildingNameShiftCustomerController.text,
                              //                         initialNumber: provider.buildingNumberShiftCustomerController.text,
                              //                       );
                              //                     },
                              //                     child: Text(
                              //                       "Add Building",
                              //                       style: GoogleFonts.poppins(
                              //                         fontSize: 11,
                              //                         fontWeight: FontWeight.bold,
                              //                         color: blue3F9D,
                              //                         decoration: TextDecoration.underline,
                              //                       ),
                              //                     ),
                              //                   ),
                              //                 ],
                              //               ),
                              //             ),
                              //           ],
                                        sizedBoxHT10,

                                      ],
                                    )
                                  : Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              sizedBoxHT10,
                                              Wrap(
                                                crossAxisAlignment: WrapCrossAlignment.center,
                                                spacing: 8,
                                                children: [
                                                   SizedBox(
                                                     width: width / 3,
                                                     child: Column(
                                                       crossAxisAlignment: CrossAxisAlignment.start,
                                                       children: [
                                                         RouteSelectorSalesManager(enabled: userRole == 'Sales Manager'),
                                                       ],
                                                     ),
                                                   ),
                                                  Text_Widget(
                                                    text: "Previous Route : ${widget.taskData.routeNumber}",
                                                    fontSize: font11 + 2,
                                                    fontweight: wt500,
                                                    color: grey9B9B,
                                                  ),
                                                  Text_Widget(
                                                    text: "Previous Building : ${widget.taskData.buildingName}",
                                                    fontSize: font11 + 2,
                                                    fontweight: wt500,
                                                    color: grey9B9B,
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              Text_Widget(
                                                text: "Location",
                                                fontSize: font10 + 2,
                                                fontweight: wt400,
                                                color: grey9B9B,
                                              ),
                                              sizedBoxHT5,
                                              Consumer<SalesExecutiveProvider>(
                                                builder: (context, salesExPro, child) {
                                                  return Container(
                                                    height: height / 18,
                                                    width: double.infinity,
                                                    decoration: BoxDecoration(
                                                      color: whiteFFFF,
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: TextFormField(
                                                      controller: salesExPro.enquiryCustomerLocationCt,
                                                      onChanged: (val) {
                                                        final selectedRegion = provider.regionName.isNotEmpty ? provider.regionName : (widget.taskData.shiftedRegion ?? widget.taskData.region ?? "");
                                                        provider.getBuildingsByRegion(selectedRegion, val.trim());
                                                      },
                                                      decoration: InputDecoration(
                                                        border: InputBorder.none,
                                                        contentPadding: const EdgeInsets.symmetric(
                                                          horizontal: 12,
                                                          vertical: 14,
                                                        ),
                                                        hintText: "Select or Type Location",
                                                        hintStyle: TextStyle(
                                                          fontSize: font10 + 2,
                                                          fontWeight: wt400,
                                                          color: Colors.grey,
                                                        ),
                                                        suffixIcon: InkWell(
                                                          onTap: () async {
                                                            final selectedRegion = provider.regionName.isNotEmpty ? provider.regionName : (widget.taskData.shiftedRegion ?? widget.taskData.region ?? "");
                                                            final selectedRoute = provider.routeController.text.isNotEmpty 
                                                                ? provider.routeController.text 
                                                                : (provider.routeNo ?? widget.taskData.shiftedRoute ?? widget.taskData.routeNumber ?? "");

                                                            salesExPro.fetchLocation(selectedRoute, selectedRegion);
                                                            salesExPro.setSelectedLocation();
                                                            await showLocationBottomSheet(
                                                                context,
                                                                salesExPro.enquiryCustomerLocationCt.text,
                                                                selectedRoute,
                                                                selectedRegion,
                                                                _formKey,
                                                                showAddOption: true);
                                                            final loc = salesExPro.enquiryCustomerLocationCt.text.trim();
                                                            if (loc.isNotEmpty) {
                                                              provider.getBuildingsByRegion(selectedRegion, loc);
                                                            }
                                                          },
                                                          child: const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 40),
                                                        ),
                                                      ),
                                                      validator: (value) {
                                                        if (value == null || value.trim().isEmpty) {
                                                          return 'Please select or type Location';
                                                        }
                                                        return null;
                                                      },
                                                    ),
                                                  );
                                                },
                                              ),
                                              Consumer<SalesExecutiveProvider>(
                                                builder: (context, salesExPro, _) {
                                                  if (salesExPro.enquiryCustomerLocationCt.text.isNotEmpty && !salesExPro.locationList.any((loc) =>
                                                      loc.locationName.trim().toLowerCase() == salesExPro.enquiryCustomerLocationCt.text.trim().toLowerCase())) {
                                                    return Column(
                                                      children: [
                                                        sizedBoxHT10,
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                          decoration: BoxDecoration(
                                                            color: Colors.amber.shade50,
                                                            border: Border.all(color: Colors.amber.shade300),
                                                            borderRadius: BorderRadius.circular(12),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 18),
                                                              const SizedBox(width: 8),
                                                              Expanded(
                                                                child: Text(
                                                                  "Location '${salesExPro.enquiryCustomerLocationCt.text}' is not registered under this route and region.",
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: 11,
                                                                    fontWeight: FontWeight.w500,
                                                                    color: Colors.amber.shade900,
                                                                  ),
                                                                ),
                                                              ),
                                                              const SizedBox(width: 8),
                                                              InkWell(
                                                                onTap: () async {
                                                                  final selectedRegion = provider.regionName.isNotEmpty ? provider.regionName : (widget.taskData.shiftedRegion ?? widget.taskData.region ?? "");
                                                                  final selectedRoute = provider.routeController.text.isNotEmpty 
                                                                      ? provider.routeController.text 
                                                                      : (provider.routeNo ?? widget.taskData.shiftedRoute ?? widget.taskData.routeNumber ?? "");
                                                                  await showLocationBottomSheet(
                                                                      context,
                                                                      salesExPro.enquiryCustomerLocationCt.text,
                                                                      selectedRoute,
                                                                      selectedRegion,
                                                                      _formKey,
                                                                      showAddOption: true);
                                                                  final loc = salesExPro.enquiryCustomerLocationCt.text.trim();
                                                                  if (loc.isNotEmpty) {
                                                                    provider.getBuildingsByRegion(selectedRegion, loc);
                                                                  }
                                                                },
                                                                child: Text(
                                                                  "Add Location",
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: 11,
                                                                    fontWeight: FontWeight.bold,
                                                                    color: blue3F9D,
                                                                    decoration: TextDecoration.underline,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  }
                                                  return const SizedBox.shrink();
                                                },
                                              ),
                                              sizedBoxHT15,
                                              Text_Widget(
                                                text: "Map Location",
                                                fontSize: font10 + 2,
                                                fontweight: wt400,
                                                color: grey9B9B,
                                              ),
                                              sizedBoxHT5,
                                              Builder(
                                                builder: (context) {
                                                  String displayLoc = mapPro.address.trim();
                                                  final isRawCoords = RegExp(r'^-?\d+\.?\d*,\s*-?\d+\.?\d*$').hasMatch(displayLoc);
                                                  final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                                                  if (isRawCoords && salesExPro.enquiryCustomerLocationCt.text.trim().isNotEmpty) {
                                                    displayLoc = salesExPro.enquiryCustomerLocationCt.text.trim();
                                                  }
                                                  if (!_isValidShiftingLocation(displayLoc)) {
                                                    if (_isValidShiftingLocation(widget.taskData.shiftingLocation)) {
                                                      displayLoc = widget.taskData.shiftingLocation!.trim();
                                                    } else if (_isValidShiftingLocation(widget.taskData.shiftedLocation)) {
                                                      displayLoc = widget.taskData.shiftedLocation!.trim();
                                                    } else if (_isValidShiftingLocation(widget.taskData.location)) {
                                                      displayLoc = widget.taskData.location!.trim();
                                                    } else {
                                                      displayLoc = '';
                                                    }
                                                  }
                                                  final bool isMapUrl = isGoogleMapsUrl(displayLoc);

                                                  void openMapPicker() => _openMapPicker(context, mapPro, displayLoc);
                                                  void openGoogleMaps() => _directToGoogleMaps(context, mapPro, displayLoc);

                                                  return InkWell(
                                                    onTap: openMapPicker,
                                                    child: Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                      height: height / 22,
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                    color: whiteFFFF,
                                                    borderRadius: BorderRadius.circular(12),
                                                  ),
                                                  child: Row(
                                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                     children: [
                                                       Expanded(
                                                         child: Consumer<SalesExecutiveProvider>(
                                                           builder: (context, salesExPro, _) {
                                                             String displayLoc = mapPro.address.trim();
                                                             final isRawCoords = RegExp(r'^-?\d+\.?\d*,\s*-?\d+\.?\d*$').hasMatch(displayLoc);
                                                             if (isRawCoords && salesExPro.enquiryCustomerLocationCt.text.trim().isNotEmpty) {
                                                               displayLoc = salesExPro.enquiryCustomerLocationCt.text.trim();
                                                             }
                                                             if (!_isValidShiftingLocation(displayLoc)) {
                                                               if (_isValidShiftingLocation(widget.taskData.shiftingLocation)) {
                                                                 displayLoc = widget.taskData.shiftingLocation!.trim();
                                                               } else if (_isValidShiftingLocation(widget.taskData.shiftedLocation)) {
                                                                 displayLoc = widget.taskData.shiftedLocation!.trim();
                                                               } else if (_isValidShiftingLocation(widget.taskData.location)) {
                                                                 displayLoc = widget.taskData.location!.trim();
                                                               } else {
                                                                 displayLoc = '';
                                                               }
                                                             }
                                                             return Text_Widget(
                                                               text: displayLoc.isNotEmpty ? ' $displayLoc' : 'No location selected',
                                                               fontSize: font10 + 2,
                                                               fontweight: wt400,
                                                               color: isMapUrl ? blue3F9D : blue8ED0,
                                                               maxLine: 1,
                                                               textOverflow: TextOverflow.ellipsis,
                                                             );
                                                           },
                                                         ),
                                                       ),
                                                       Row(
                                                         mainAxisSize: MainAxisSize.min,
                                                         children: [
                                                           Tooltip(
                                                             message: "Open in Google Maps",
                                                             child: InkWell(
                                                               onTap: openGoogleMaps,
                                                               child: const Padding(
                                                                 padding: EdgeInsets.symmetric(horizontal: 4),
                                                                 child: Icon(
                                                                   Icons.link,
                                                                   color: Color(0xFF3F9DD1),
                                                                   size: 20,
                                                                 ),
                                                               ),
                                                             ),
                                                           ),
                                                           const SizedBox(width: 4),
                                                           InkWell(
                                                             onTap: openMapPicker,
                                                             child: Image.asset("assets/mapButton.png"),
                                                           ),
                                                         ],
                                                       ),
                                                     ],
                                                   ),
                                                 ),
                                               );
                                             },
                                           ),
                                              sizedBoxHT20,
                                              Text_Widget(
                                                text: "Street Name",
                                                fontSize: font10 + 2,
                                                fontweight: wt400,
                                                color: grey9B9B,
                                              ),
                                              sizedBoxHT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(vertical: 10),
                                                height: height / 22,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  controller: provider.streetNameForShiftCustomerController,
                                                  decoration: textFieldDecoration,
                                                  style: textFieldStyle,
                                                ),
                                              ),
                                              sizedBoxHT20,
                                              Text_Widget(
                                                text: "Landmark",
                                                fontSize: font10 + 2,
                                                fontweight: wt400,
                                                color: grey9B9B,
                                              ),
                                              sizedBoxHT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(vertical: 10),
                                                height: height / 22,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  controller: provider.landmarkShiftCustomerController,
                                                  decoration: textFieldDecoration,
                                                  style: textFieldStyle,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 20),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(height: 16),
                                              // Building Number, Floor, Room Number - Horizontal on desktop
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Flexible(
                                                    child: RichText(
                                                      text: TextSpan(
                                                        text: 'Building Name',
                                                        style: TextStyle(
                                                          fontSize: font10,
                                                          fontWeight: wt400,
                                                          color: grey9B9B,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Flexible(
                                                    child: RichText(
                                                      text: TextSpan(
                                                        text: 'Building Number',
                                                        style: TextStyle(
                                                          fontSize: font10,
                                                          fontWeight: wt400,
                                                          color: grey9B9B,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Flexible(
                                                    child: RichText(
                                                      text: TextSpan(
                                                        text: 'Floor Number',
                                                        style: TextStyle(
                                                          fontSize: font10 + 2,
                                                          fontWeight: wt400,
                                                          color: grey9B9B,
                                                        ),
                                                        children: const [
                                                          TextSpan(
                                                            text: ' *',
                                                            style: TextStyle(
                                                              color: Colors.red,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT5,
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      height: height / 18,
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      child: TextFormField(
                                                        controller: provider.buildingNameShiftCustomerController,
                                                        onChanged: (val) {
                                                          _invalidateBuildingCheckCache();
                                                          setState(() {});
                                                        },
                                                        decoration: textFieldDecoration.copyWith(
                                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                                                          suffixIcon: InkWell(
                                                            onTap: () => _showBuildingNameBottomSheet(context, provider),
                                                            child: const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 28),
                                                          ),
                                                        ),
                                                        style: textFieldStyle,
                                                        readOnly: false,
                                                        validator: (value) {
                                               final bNumber = provider.buildingNumberShiftCustomerController.text.trim();
                                               if ((value == null || value.trim().isEmpty) && bNumber.isEmpty) {
                                                 return 'Please select or type Building Name or Number';
                                               }
                                               return null;
                                             },
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: Container(
                                                      height: height / 18,
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      child: TextFormField(
                                                        controller: provider.buildingNumberShiftCustomerController,
                                                        onChanged: (val) {
                                                          _invalidateBuildingCheckCache();
                                                          setState(() {});
                                                        },
                                                        decoration: textFieldDecoration.copyWith(
                                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                                                          suffixIcon: InkWell(
                                                            onTap: () => _showBuildingNumberBottomSheet(context, provider),
                                                            child: const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 28),
                                                          ),
                                                        ),
                                                        style: textFieldStyle,
                                                        readOnly: false,
                                                        validator: (value) {
                                                          final bName = provider.buildingNameShiftCustomerController.text.trim();
                                                          if ((value == null || value.trim().isEmpty) && bName.isEmpty) {
                                                            return 'Please select or type Building Name or Number';
                                                          }
                                                          return null;
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: Container(
                                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                                      height: height / 22,
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      child: TextFormField(
                                                        controller: provider.floorNumberShiftCustomerController,
                                                        decoration: textFieldDecoration,
                                                        style: textFieldStyle,
                                                        validator: (value) {
                                                          if (value == null || value.isEmpty) {
                                                            return 'This cannot be empty';
                                                          }
                                                          return null;
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: Container(
                                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                                      height: height / 22,
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      child: TextFormField(
                                                        controller: provider.roomNumberShiftCustomerController,
                                                        decoration: textFieldDecoration,
                                                        style: textFieldStyle,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              RichText(
                                                text: TextSpan(
                                                  text: 'Bottles carried during shift',
                                                  style: TextStyle(
                                                        fontSize: font10 + 2,
                                                    fontWeight: wt400,
                                                    color: grey9B9B,
                                                  ),
                                                  children: const [
                                                    TextSpan(
                                                      text: ' *',
                                                      style: TextStyle(
                                                        color: Colors.red,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              sizedBoxHT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(vertical: 10),
                                                height: height / 22,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return 'This cannot be empty';
                                                    }
                                                    return null;
                                                  },
                                                  controller: provider.bottlesCarriedShiftCustomerController,
                                                  decoration: textFieldDecoration,
                                                  style: textFieldStyle,
                                                  keyboardType: TextInputType.number,
                                                ),
                                              ),
                                              sizedBoxHT10,
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      text: 'Shifting Date',
                                                      style: TextStyle(
                                                        fontSize: font10 + 2,
                                                        fontWeight: wt400,
                                                        color: grey9B9B,
                                                      ),
                                                      children: const [
                                                        TextSpan(
                                                          text: ' *',
                                                          style: TextStyle(
                                                            color: Colors.red,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  RichText(
                                                    text: TextSpan(
                                                      text: 'Bottles need in new location',
                                                      style: TextStyle(
                                                        fontSize: font10 + 2,
                                                        fontWeight: wt400,
                                                        color: grey9B9B,
                                                      ),
                                                      children: const [
                                                        TextSpan(
                                                          text: ' *',
                                                          style: TextStyle(
                                                            color: Colors.red,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT5,
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Consumer<CustomerCareWebMainProvider>(
                                                      builder: (context, provider, _) {
                                                        return Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            GestureDetector(
                                                              onTap: () => _selectDate(context),
                                                              child: Container(
                                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                height: height / 22,
                                                                decoration: BoxDecoration(
                                                                  color: whiteFFFF,
                                                                  borderRadius: BorderRadius.circular(12),
                                                                  border: Border.all(color: Colors.black12),
                                                                ),
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                  children: [
                                                                    Text_Widget(
                                                                      text: provider.shiftingDate != null
                                                                          ? "${provider.shiftingDate!.day}-${provider.shiftingDate!.month}-${provider.shiftingDate!.year}"
                                                                          : "Select Date",
                                                                      fontSize: font10 + 2,
                                                                      fontweight: wt400,
                                                                      color: black1111,
                                                                    ),
                                                                    const Icon(Icons.calendar_month, color: blue3F9D, size: 15),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            if (provider.shiftingDateError != null)
                                                              Padding(
                                                                padding: const EdgeInsets.only(top: 5, left: 8),
                                                                child: Text(
                                                                  provider.shiftingDateError!,
                                                                  style: const TextStyle(color: Colors.red, fontSize: 12),
                                                                ),
                                                              ),
                                                          ],
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: Container(
                                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                                      height: height / 22,
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      child: TextFormField(
                                                        validator: (value) {
                                                          if (value == null || value.isEmpty) {
                                                            return 'This cannot be empty';
                                                          }
                                                          return null;
                                                        },
                                                        controller: provider.bottlesNeededShiftCustomerController,
                                                        decoration: textFieldDecoration,
                                                        style: textFieldStyle,
                                                        keyboardType: TextInputType.number,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              RichText(
                                                text: TextSpan(
                                                  text: 'Building Name',
                                                  style: TextStyle(
                                                    fontSize: font10 + 2,
                                                    fontWeight: wt400,
                                                    color: grey9B9B,
                                                  ),
                                                  children: const [
                                                    TextSpan(
                                                      text: ' *',
                                                      style: TextStyle(
                                                        color: Colors.red,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              sizedBoxHT10,
                                              Container(
                                                padding: const EdgeInsets.symmetric(vertical: 10),
                                                height: height / 22,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return 'This cannot be empty';
                                                    }
                                                    return null;
                                                  },
                                                  controller: provider.buildingNameShiftCustomerController,
                                                  decoration: textFieldDecoration,
                                                  style: textFieldStyle,
                                                  readOnly: true,
                                                  onTap: () => _showBuildingNameBottomSheet(context, provider),
                                                ),
                                              ),
                                              if (provider.buildingNameShiftCustomerController.text.isNotEmpty)
                                                FutureBuilder<bool>(
                                                  future: _getBuildingCheckFuture(
                                                    provider.buildingNameShiftCustomerController.text,
                                                    provider.buildingNumberShiftCustomerController.text,
                                                  ),
                                                  builder: (context, snapshot) {
                                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                                      return const SizedBox.shrink();
                                                    }
                                                    final exists = snapshot.data ?? false;
                                                    if (exists) {
                                                      return const SizedBox.shrink();
                                                    }
                                                    return Column(
                                                      children: [
                                                        sizedBoxHT10,
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                          decoration: BoxDecoration(
                                                            color: Colors.amber.shade50,
                                                            border: Border.all(color: Colors.amber.shade300),
                                                            borderRadius: BorderRadius.circular(12),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 18),
                                                              const SizedBox(width: 8),
                                                              Expanded(
                                                                child: Text(
                                                                  "Building '${provider.buildingNameShiftCustomerController.text}' (No: ${provider.buildingNumberShiftCustomerController.text}) is not registered.",
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: 11,
                                                                    fontWeight: FontWeight.w500,
                                                                    color: Colors.amber.shade900,
                                                                  ),
                                                                ),
                                                              ),
                                                              const SizedBox(width: 8),
                                                              InkWell(
                                                                onTap: () {
                                                                  final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                                                                  _addNewBuildingBottomSheet(
                                                                    context,
                                                                    provider.selectedPhoneOrderRouteId ?? provider.routeNo ?? '',
                                                                    provider.regionName ?? '',
                                                                    salesExPro.enquiryCustomerLocationCt.text.trim(),
                                                                    initialName: provider.buildingNameShiftCustomerController.text,
                                                                    initialNumber: provider.buildingNumberShiftCustomerController.text,
                                                                  );
                                                                },
                                                                child: Text(
                                                                  "Add Building",
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: 11,
                                                                    fontWeight: FontWeight.bold,
                                                                    color: blue3F9D,
                                                                    decoration: TextDecoration.underline,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                ),
                                              sizedBoxHT10,
                                              Text_Widget(
                                                text: "Delivery Days",
                                                fontSize: font10 + 2,
                                                fontweight: wt400,
                                                color: grey9B9B,
                                              ),
                                              sizedBoxHT10,
                                              SizedBox(
                                                height: 40,
                                                child: ListView.separated(
                                                  scrollDirection: Axis.horizontal,
                                                  itemCount: provider.weekDays.length,
                                                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                                                  itemBuilder: (context, index) {
                                                    final day = provider.weekDays[index];
                                                    final isSelected = provider.selectedShiftDeliveryDays.contains(day);
                                                    return GestureDetector(
                                                      onTap: () {
                                                        provider.toggleShiftDeliveryDay(day);
                                                      },
                                                      child: Container(
                                                        padding: const EdgeInsets.symmetric(horizontal: 16),
                                                        decoration: BoxDecoration(
                                                          color: isSelected ? blue8ED0 : whiteFFFF,
                                                          borderRadius: BorderRadius.circular(20),
                                                          border: Border.all(
                                                            color: isSelected ? Colors.transparent : Colors.black12,
                                                          ),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            day,
                                                            style: TextStyle(
                                                              fontSize: font10,
                                                              color: isSelected ? whiteFFFF : black1111,
                                                              fontWeight: isSelected ? wt600 : wt400,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                            },
                          ),
                          // Upload Photo
                          // Assignment section
                          Column(
                            children: [
                              sizedBoxHT20,
                              sizedBoxHT10,
                               // AssigncheckboxforcustomerShiftLocation(),
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context1, provider, child) {
                                  return Align(
                                    alignment: Alignment.bottomLeft,
                                    child: Text(provider.selectedAgents.map((a) => a.agentName).join(', ')),
                                  );
                                },
                              ),
                              sizedBoxHT25,
                              // Submit and Cancel buttons
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      finish(context);
                                    },
                                    child: Container(
                                      height: 48,
                                      width: width < 600 ? (width - 48) / 2 : width / 3.9,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(25),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurStyle: BlurStyle.outer,
                                            blurRadius: 5,
                                          )
                                        ],
                                        border: Border.all(
                                          color: black0000.withAlpha(20),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: "Cancel",
                                          fontSize: font11 + 2,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Consumer<CustomerCareWebMainProvider>(
                                    builder: (context1, value10, child) {
                                      return InkWell(
                                        onTap: isSubmitting
                                            ? null
                                            : () async {
                                                if (!_formKey.currentState!.validate()) return;

                                                if (value10.shiftingDate == null) {
                                                  value10.setShiftingDateError("Please select a shifting date");
                                                  return;
                                                } else {
                                                  value10.setShiftingDateError(null);
                                                }

                                                // final jobRoleError = value10.jobRollValidationShiftLocations();
                                                // if (jobRoleError != null) {
                                                //   showDialog(
                                                //     context: context,
                                                //     builder: (context) => AlertDialog(
                                                //       shape: RoundedRectangleBorder(
                                                //         borderRadius: BorderRadius.circular(15),
                                                //       ),
                                                //       backgroundColor: Colors.white,
                                                //       title: const Row(
                                                //         children: [
                                                //           Icon(Icons.warning_amber_rounded, color: Colors.orange),
                                                //         ],
                                                //       ),
                                                //       content: Text(
                                                //         jobRoleError,
                                                //         style: const TextStyle(
                                                //             fontSize: 16,
                                                //             color: Colors.black87,
                                                //             fontWeight: FontWeight.bold),
                                                //       ),
                                                //       actions: [
                                                //         TextButton(
                                                //           onPressed: () => Navigator.pop(context),
                                                //           child: const Text(
                                                //             "OK",
                                                //             style: TextStyle(
                                                //               fontWeight: FontWeight.w600,
                                                //               color: Colors.blue,
                                                //             ),
                                                //           ),
                                                //         ),
                                                //       ],
                                                //     ),
                                                //   );
                                                //   return;
                                                // }

                                                final selectedRegion = value10.regionList.any((region) => region.isSelected);
                                                if (!selectedRegion) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(
                                                      content: Text("Please select a region"),
                                                      backgroundColor: Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                // Validate Location (Must be registered)
                                                final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                                                final selectedRegionStr = value10.regionName.isNotEmpty
                                                    ? value10.regionName
                                                    : (widget.taskData.shiftedRegion ?? widget.taskData.region ?? "");
                                                final selectedRouteStr = value10.routeController.text.isNotEmpty 
                                                    ? value10.routeController.text 
                                                    : (value10.routeNo ?? widget.taskData.shiftedRoute ?? widget.taskData.routeNumber ?? "");

                                                final locText = salesExPro.enquiryCustomerLocationCt.text.trim();
                                                if (locText.isEmpty) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(
                                                      content: Text("Please select or enter Location"),
                                                      backgroundColor: Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                if (salesExPro.locationList.isEmpty) {
                                                  await salesExPro.fetchLocation(selectedRouteStr, selectedRegionStr);
                                                  if (!mounted) return;
                                                }

                                                bool isLocationRegistered = salesExPro.locationList.any((loc) =>
                                                    loc.locationName.trim().toLowerCase() == locText.toLowerCase());

                                                if (!isLocationRegistered) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text("Location '$locText' is not registered. Please select or add a registered location."),
                                                      backgroundColor: Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                // Validate Building Name and Building Number (Must be registered)
                                                final bName = value10.buildingNameShiftCustomerController.text.trim();
                                                final bNumber = value10.buildingNumberShiftCustomerController.text.trim();

                                                if (bName.isEmpty && bNumber.isEmpty) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(
                                                      content: Text("Please select or enter Building Name or Building Number"),
                                                      backgroundColor: Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                bool isBuildingRegistered = await _getBuildingCheckFuture(bName, bNumber);
                                                if (!mounted) return;

                                                if (!isBuildingRegistered) {
                                                  String displayBuilding = bName.isNotEmpty && bNumber.isNotEmpty
                                                      ? "$bName (No: $bNumber)"
                                                      : (bName.isNotEmpty ? bName : "No: $bNumber");
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text("Building '$displayBuilding' is not registered. Please select or add a registered building."),
                                                      backgroundColor: Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                if (value10.selectedShiftDeliveryDays.isEmpty) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(
                                                      content: Text("Please select at least one delivery day"),
                                                      backgroundColor: Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                // String? error = value10.jobRollValidationShiftLocation(selectedAgents: value10.selectedAgents);

                                                setState(() {
                                                  isSubmitting = true;
                                                });

                                                TicketResult result =
                                                    await value10.editShiftLocationSalesManager(
                                                  taskDocId: widget.taskData.id,
                                                  context: context,
                                                );

                                                setState(() {
                                                  isSubmitting = false;
                                                });

                                                if (!mounted) return;

                                                final messenger = ScaffoldMessenger.of(context);
                                                final snack = SnackBar(
                                                  content: Text(result.message),
                                                  backgroundColor: result.success ? Colors.green : Colors.red,
                                                  duration: const Duration(seconds: 2),
                                                );

                                                // Avoid "deactivated ancestor" by not popping while SnackBar animates.
                                                final closed = messenger.showSnackBar(snack).closed;

                                                if (result.success) {
                                                  await closed;
                                                  if (!mounted) return;

                                                  bool isAcceptedTask = widget.ticketModel != null &&
                                                      widget.ticketModel!.acknowledgmentStatus == 'ACCEPTED';

                                                  if (isAcceptedTask) {
                                                    showDialog(
                                                      context: context,
                                                      barrierDismissible: false,
                                                      builder: (context) {
                                                        return Center(
                                                          child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
                                                        );
                                                      },
                                                    );

                                                    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
                                                    final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);

                                                    final customerDetailsModel =
                                                        await salesmanPro.getCustomerDetails(widget.taskData.customerId);

                                                    salesmanPro.fetchCouponsStaff(widget.addedById ?? '');
                                                    salesmanPro.getCustomerCoupons(
                                                      widget.region ?? '',
                                                      customerId: widget.taskData.customerId,
                                                    );

                                                    if (customerDetailsModel != null) {
                                                      salesmanPro.toggleDismiss();
                                                      salesmanPro.clearSaleDetailsControllers(customerDetailsModel);
                                                      salesmanPro.clearExtraAgreementControllers();
                                                      salesmanPro.clearReturnControllers();
                                                      salesmanPro.clearLostControllers();
                                                      salesmanPro.clearCancelAgreement();
                                                      salesmanPro.notifyAgreementPdf(false);
                                                      salesExPro.clearQrControllers();
                                                      salesExPro.clearCouponQRVariables();
                                                      salesmanPro.showOtherProducts(customerDetailsModel);
                                                      salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                                                      salesmanPro.notifySalesShowCount(customerDetailsModel);
                                                      salesmanPro.getFiveGallonProductId();

                                                      DocumentSnapshot freshTaskDoc = await FirebaseFirestore.instance
                                                          .collection('CUSTOMER_CARE_LOGS')
                                                          .doc(widget.taskData.id)
                                                          .get();
                                                      if (!freshTaskDoc.exists) {
                                                        freshTaskDoc = await FirebaseFirestore.instance
                                                            .collection('CUSTOMER_CARE_PENDING_TASKS')
                                                            .doc(widget.taskData.id)
                                                            .get();
                                                      }
                                                      final freshMap = freshTaskDoc.exists
                                                          ? (freshTaskDoc.data() as Map<String, dynamic>)
                                                          : widget.taskData.toJson();
                                                      final updatedTicket = TicketModelSm.fromMap(freshMap, widget.taskData.id);

                                                      Navigator.of(context, rootNavigator: true).pop();
                                                      value10.clearShiftCustomer();

                                                      callNextReplacement(
                                                        SalesDetailsScreen(
                                                          customerData: customerDetailsModel,
                                                          addedByPhone: widget.addedByPhone ?? '',
                                                          addedById: widget.addedById ?? '',
                                                          addedByName: widget.addedByName ?? '',
                                                          fromWhere: 'SALES',
                                                          phoneOrderId: widget.taskData.id,
                                                          userDesignation: '',
                                                          fromShiftLocation: 'YES',
                                                          ticketData: updatedTicket,
                                                        ),
                                                        context,
                                                      );
                                                    } else {
                                                      Navigator.of(context, rootNavigator: true).pop();
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        const SnackBar(content: Text('Customer details not found')),
                                                      );
                                                    }
                                                  } else {
                                                    value10.clearShiftCustomer();
                                                    Navigator.of(context).pop();
                                                  }
                                                }
                                              },
                                        child: isSubmitting
                                            ? const Center(
                                                child: CircularProgressIndicator(color: blue3F9D))
                                            : Container(
                                                height: 48,
                                                width: width < 600 ? (width - 48) / 2 : width / 3.9,
                                                decoration: BoxDecoration(
                                                  color: blue3F9D,
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: Colors.black12,
                                                      blurStyle: BlurStyle.outer,
                                                      blurRadius: 5,
                                                    )
                                                  ],
                                                  borderRadius: BorderRadius.circular(25),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: (widget.ticketModel != null &&
                                                            widget.ticketModel!.acknowledgmentStatus == 'ACCEPTED')
                                                        ? "Save & Continue"
                                                        : "Submit",
                                                    fontSize: font11 + 2,
                                                    fontweight: wt600,
                                                    color: whiteFFFF,
                                                  ),
                                                ),
                                              ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
    );
  }

  void _showBuildingNameBottomSheet(BuildContext context, CustomerCareWebMainProvider provider) {
    TextEditingController searchController = TextEditingController();
    searchController.text = provider.buildingNameShiftCustomerController.text;
    final ScrollController scrollController = ScrollController();
    // scrollController.addListener(() {
    //   if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
    //     final selectedRegion = provider.regionName ?? '';
    //     provider.fetchMoreBuildings(selectedRegion);
    //   }
    // });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (context) {
        StateSetter? sheetSetState;
        return StatefulBuilder(
          builder: (context, setState) {
            sheetSetState = setState;


            if (!scrollController.hasListeners) {
              scrollController.addListener(() {
                if (scrollController.position.pixels >=
                    scrollController.position.maxScrollExtent - 200) {
                  provider.fetchMoreBuildings(provider.regionName ?? '').then((_) {
                    sheetSetState?.call(() {});
                  });
                }
              });
            }

            final filteredList = provider.buildingList
                .where((building) => building.buildingName
                    .toLowerCase()
                    .contains(searchController.text.toLowerCase()))
                .toList();

            return SafeArea(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.8,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 15),
                  child: Column(
                    children: [
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 8.0),
                            child: Text(
                              "Select or Add Building",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: searchController,
                        onChanged: (value) {
                          setState(() {});
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 5),
                          hintText: "Search Buildings",
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: const Icon(Icons.close, size: 17),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      searchController.clear();
                                    });
                                  },
                                )
                              : null,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                          horizontal: 10,
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                            _addNewBuildingBottomSheet(
                              context,
                              provider.selectedPhoneOrderRouteId ?? provider.routeNo ?? '',
                              provider.regionName ?? '',
                              salesExPro.enquiryCustomerLocationCt.text.trim(),
                              initialName: searchController.text,
                              initialNumber: provider.buildingNumberShiftCustomerController.text,
                            );
                          },
                          child: Row(
                            children: [
                              const Icon(
                                Icons.add,
                                size: 20,
                                color: blue3F9D,
                              ),
                              Text(
                                " Add New Building",
                                style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: blue3F9D),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: filteredList.isNotEmpty
                            ? ListView.separated(
                          controller: scrollController, 
                          itemCount: filteredList.length + 1,
                          padding: const EdgeInsets.only(bottom: 15),
                          separatorBuilder: (_, index) => const Divider(height: 1),
                          itemBuilder: (_, index) {
                            
                            if (index == filteredList.length) {
                              return provider.hasMoreBuildings
                                  ? const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(child: CircularProgressIndicator()),
                              )
                                  : const SizedBox.shrink();
                            }
                                  var item = filteredList[index];
                                  bool isSelected = provider.buildingNameShiftCustomerController.text == item.buildingName;
                                  return InkWell(
                                    onTap: () {
                                      provider.selectedBuilding = item;
                                      provider.buildingNameShiftCustomerController.text = item.buildingName;
                                      provider.buildingNumberShiftCustomerController.text = item.buildingNumber;
                                      provider.buildingNameAutoController.text = item.buildingName;
                                      provider.buildingNumberAutoController.text = item.buildingNumber;
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      color: isSelected
                                          ? blueDBF3
                                          : Colors.transparent,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 10,
                                          horizontal: 10,
                                        ),
                                        child: Text(
                                          "${item.buildingName} - No:${item.buildingNumber}",
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontFamily: "Poppins",
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              )
                            : Padding(
                                padding: const EdgeInsets.only(top: 80),
                                child: Text_Widget(
                                  text: "No Data found !!!",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showBuildingNumberBottomSheet(BuildContext context, CustomerCareWebMainProvider provider) {
    TextEditingController searchController = TextEditingController();
    searchController.text = provider.buildingNumberShiftCustomerController.text;
    final ScrollController scrollController = ScrollController();
    // scrollController.addListener(() {
    //   if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 50) {
    //     final selectedRegion = provider.regionName ?? '';
    //     provider.fetchMoreBuildings(selectedRegion);
    //   }
    // });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (context) {
        StateSetter? sheetSetState;
        return StatefulBuilder(
          builder: (context, setState) {
            sheetSetState = setState;


            if (!scrollController.hasListeners) {
              scrollController.addListener(() {
                if (scrollController.position.pixels >=
                    scrollController.position.maxScrollExtent - 200) {
                  provider.fetchMoreBuildings(provider.regionName ?? '').then((_) {
                    sheetSetState?.call(() {});
                  });
                }
              });
            }
            final filteredList = provider.buildingList
                .where((building) => building.buildingNumber
                    .toLowerCase()
                    .contains(searchController.text.toLowerCase()))
                .toList();

            return SafeArea(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.8,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 15),
                  child: Column(
                    children: [
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 8.0),
                            child: Text(
                              "Select or Add Building Number",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: searchController,
                        onChanged: (value) {
                          setState(() {});
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 5),
                          hintText: "Search Building Numbers",
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: const Icon(Icons.close, size: 17),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      searchController.clear();
                                    });
                                  },
                                )
                              : null,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                          horizontal: 10,
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                            _addNewBuildingBottomSheet(
                              context,
                              provider.selectedPhoneOrderRouteId ?? provider.routeNo ?? '',
                              provider.regionName ?? '',
                              salesExPro.enquiryCustomerLocationCt.text.trim(),
                              initialName: provider.buildingNameShiftCustomerController.text,
                              initialNumber: searchController.text,
                            );
                          },
                          child: Row(
                            children: [
                              const Icon(
                                Icons.add,
                                size: 20,
                                color: blue3F9D,
                              ),
                              Text(
                                " Add New Building",
                                style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: blue3F9D),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: filteredList.isNotEmpty
                            ? ListView.separated(
                          controller: scrollController,
                          itemCount: filteredList.length + 1,
                          padding: const EdgeInsets.only(bottom: 15),
                          separatorBuilder: (_, index) => const Divider(height: 1),
                          itemBuilder: (_, index) {

                            if (index == filteredList.length) {
                              return provider.hasMoreBuildings
                                  ? const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(child: CircularProgressIndicator()),
                              )
                                  : const SizedBox.shrink();
                            }
                                  var item = filteredList[index];
                                  bool isSelected = provider.buildingNumberShiftCustomerController.text == item.buildingNumber;
                                  return InkWell(
                                    onTap: () {
                                      provider.selectedBuilding = item;
                                      provider.buildingNameShiftCustomerController.text = item.buildingName;
                                      provider.buildingNumberShiftCustomerController.text = item.buildingNumber;
                                      provider.buildingNameAutoController.text = item.buildingName;
                                      provider.buildingNumberAutoController.text = item.buildingNumber;
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      color: isSelected
                                          ? blueDBF3
                                          : Colors.transparent,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 10,
                                          horizontal: 10,
                                        ),
                                        child: Text(
                                          "${item.buildingName} - No:${item.buildingNumber}",
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontFamily: "Poppins",
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              )
                            : Padding(
                                padding: const EdgeInsets.only(top: 80),
                                child: Text_Widget(
                                  text: "No Data found !!!",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _addNewBuildingBottomSheet(BuildContext context, String route,
      String region, String location, {String? initialName, String? initialNumber}) {
    final formKey = GlobalKey<FormState>();
    TextEditingController searchController = TextEditingController(text: initialName);
    TextEditingController buildingNumberController = TextEditingController(text: initialNumber);
    String? selectedBuildingSection;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
    if (route.isNotEmpty) {
      salesExPro.selectedRoute = route;
    }
    salesExPro.fetchSalesmanStaff();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (context) {
        return StatefulBuilder(builder: (context58, setState) {
          return Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.75,
            alignment: Alignment.topCenter,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 15,
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 8.0),
                            child: Text(
                              "Add New Building",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Consumer<CustomerCareWebMainProvider>(
                          builder: (context12, provider, child) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Row(
                                  children: [
                                    Text(
                                      'Building Name',
                                      style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                              color: cl3333,
                                              fontSize: 12,
                                              fontWeight: wt400)),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 2,
                              ),
                              TextFormField(
                                controller: searchController,
                                style: GoogleFonts.poppins(
                                    textStyle: const TextStyle(
                                        color: cl3333,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500)),
                                maxLines: 1,
                                keyboardType: TextInputType.name,
                                inputFormatters: [
                                  CapitalizeFirstLetterFormatter(),
                                ],
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 10),
                                  hintText: "Building Name",
                                  border: const OutlineInputBorder(
                                    borderSide: BorderSide(color: clB4B4B4),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  enabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(color: clB4B4B4),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  disabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(color: clB4B4B4),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  focusedBorder: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10.0)),
                                  ),
                                  hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: wt400,
                                      color: grey9B9B),
                                ),
                                validator: (value) {
                                  if ((value == null || value.isEmpty) &&
                                      buildingNumberController.text.isEmpty) {
                                    return 'Enter Building Name or Number';
                                  }

                                  if (value != null &&
                                      value.isNotEmpty &&
                                      buildingNumberController.text.isNotEmpty) {
                                    bool alreadyExists =
                                        provider.buildingList.any(
                                      (location) =>
                                          location.buildingName.toLowerCase() ==
                                              value.toLowerCase() &&
                                          location.buildingNumber.toLowerCase() ==
                                              buildingNumberController.text
                                                  .toLowerCase(),
                                    );
                                    if (alreadyExists) {
                                      return 'Building already exists';
                                    }
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Row(
                                  children: [
                                    Text(
                                      'Building Number',
                                      style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                              color: cl3333,
                                              fontSize: 12,
                                              fontWeight: wt400)),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 2,
                              ),
                              TextFormField(
                                controller: buildingNumberController,
                                style: GoogleFonts.poppins(
                                    textStyle: const TextStyle(
                                        color: cl3333,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500)),
                                maxLines: 1,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 10),
                                  hintText: "Building Number",
                                  border: const OutlineInputBorder(
                                    borderSide: BorderSide(color: clB4B4B4),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  enabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(color: clB4B4B4),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  disabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(color: clB4B4B4),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  focusedBorder: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10.0)),
                                  ),
                                  hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: wt400,
                                      color: grey9B9B),
                                ),
                                validator: (value) {
                                  if ((value == null || value.isEmpty) &&
                                      searchController.text.isEmpty) {
                                    return 'Enter Building Name or Number';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Row(
                                  children: [
                                    Text(
                                      'Building Section',
                                      style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                              color: cl3333,
                                              fontSize: 12,
                                              fontWeight: wt400)),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 2,
                              ),
                              Consumer<SalesExecutiveProvider>(
                                builder: (context, salesEx, child) {
                                  final Map<String, List<String>> sectionStaffMap = {};
                                  for (var staff in salesEx.salesmanStaffList) {
                                    final sec = staff['section'];
                                    final name = staff['name'];
                                    if (sec != null && sec.isNotEmpty) {
                                      sectionStaffMap.putIfAbsent(sec, () => []).add(name ?? '');
                                    }
                                  }
                                  final items = sectionStaffMap.entries.map((entry) {
                                    final sec = entry.key;
                                    final names = entry.value.where((n) => n.isNotEmpty).join(', ');
                                    return DropdownMenuItem<String>(
                                      value: sec,
                                      child: Text(names.isNotEmpty ? "$sec ($names)" : sec),
                                    );
                                  }).toList();

                                  return DropdownButtonFormField<String>(
                                    dropdownColor: Colors.white,
                                    decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.symmetric(
                                          vertical: 1, horizontal: 10),
                                      hintText: "Select Building Section",
                                      hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: wt400,
                                          color: grey9B9B),
                                      border: const OutlineInputBorder(
                                        borderSide: BorderSide(color: clB4B4B4),
                                        borderRadius:
                                            BorderRadius.all(Radius.circular(10)),
                                      ),
                                      enabledBorder: const OutlineInputBorder(
                                        borderSide: BorderSide(color: clB4B4B4),
                                        borderRadius:
                                            BorderRadius.all(Radius.circular(10)),
                                      ),
                                      disabledBorder: const OutlineInputBorder(
                                        borderSide: BorderSide(color: clB4B4B4),
                                        borderRadius:
                                            BorderRadius.all(Radius.circular(10)),
                                      ),
                                      focusedBorder: const OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.all(Radius.circular(10.0)),
                                      ),
                                    ),
                                    style: GoogleFonts.poppins(
                                      textStyle: const TextStyle(
                                        color: cl3333,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    value: selectedBuildingSection,
                                    items: items,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedBuildingSection = value;
                                      });
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                height: 45,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.black54),
                                    borderRadius: BorderRadius.circular(30)),
                                child: const Text(
                                  "Close",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Consumer<CustomerCareWebMainProvider>(
                              builder: (context12, provider, child) {
                            return Expanded(
                              child: InkWell(
                                onTap: () async {
                                  if (formKey.currentState != null &&
                                      formKey.currentState!.validate()) {
                                    String buildingName =
                                        searchController.text.isNotEmpty
                                            ? searchController.text
                                            : "";
                                    String buildingNumber =
                                        buildingNumberController.text.isNotEmpty
                                            ? buildingNumberController.text
                                            : "";

                                    final docId = DateTime.now().microsecondsSinceEpoch.toString();
                                    await FirebaseFirestore.instance.collection('BUILDINGS').doc(docId).set({
                                      'BUILDING_ID': docId,
                                      'BUILDING_NAME': buildingName,
                                      'BUILDING_NUMBER': buildingNumber,
                                      'SECTION': selectedBuildingSection ?? '',
                                      'REGION': region,
                                      'REGION_ID': provider.regionId,
                                      'LOCATION': location,
                                      'ROUTE_NUMBER': route,
                                      'ROUTE': route,
                                      'ADDED_TIME': FieldValue.serverTimestamp(),
                                    });

                                    final newBuilding = BuildingNewModel(
                                      id: docId,
                                      buildingName: buildingName,
                                      buildingNumber: buildingNumber,
                                      routeNumber: route,
                                      section: selectedBuildingSection ?? '',
                                    );
                                    provider.buildingList.add(newBuilding);

                                    provider.selectedBuilding = newBuilding;
                                    provider.buildingNameShiftCustomerController.text = buildingName;
                                    provider.buildingNumberShiftCustomerController.text = buildingNumber;
                                    provider.buildingNameAutoController.text = buildingName;
                                    provider.buildingNumberAutoController.text = buildingNumber;
                                    provider.routeController.text = route;
                                    provider.routeNo = route;

                                    _invalidateBuildingCheckCache();
                                    provider.notify();
                                    if (!context.mounted) return;
                                    Navigator.pop(context);
                                  }
                                },
                                child: Container(
                                  height: 45,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: violet3F9D,
                                      borderRadius: BorderRadius.circular(30)),
                                  child: const Text(
                                    "Add",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}
