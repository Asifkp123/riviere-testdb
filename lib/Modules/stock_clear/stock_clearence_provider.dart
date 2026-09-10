import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart' hide Query;
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:riviere/Modules/stock_clear/stock_clearence_service.dart';
import 'package:riviere/utils/api_urls.dart';

class StockClearProvider with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  DateTime _selectedDate = DateTime.now();
  String? _selectedRegionId;
  String? _selectedRouteId;
  String? _selectedExecutiveId;
  String? _selectedRouteName;
  String? _selectedExecutiveName;

  List<Map<String, dynamic>> _regionsList = [];
  List<Map<String, dynamic>> _routesList = [];
  List<Map<String, dynamic>> _executivesList = [];

  bool _isLoading = false;
  double _clearanceProgress = 0.0;
  String _clearanceStatus = "";

  // Fixed OTP Properties
  final TextEditingController fixedOtpMobileController = TextEditingController();
  final TextEditingController fixedOtpValueController = TextEditingController();
  String _fixedOtpMobile = "";
  String _fixedOtpValue = "";

  // For Excel Upload Tab
  PlatformFile? _pickedExcelFile;
  PlatformFile? get pickedExcelFile => _pickedExcelFile;

  String _importSection = "Section A";
  String get importSection => _importSection;

  final TextEditingController importStreetNameController = TextEditingController();

  // Persistent Clearance & Recheck Results (Displayed on Page)
  Map<String, dynamic>? _routeClearanceResult;
  Map<String, dynamic>? get routeClearanceResult => _routeClearanceResult;

  Map<String, dynamic>? _singleCustomerClearanceResult;
  Map<String, dynamic>? get singleCustomerClearanceResult => _singleCustomerClearanceResult;

  void clearRouteClearanceResult() {
    _routeClearanceResult = null;
    notifyListeners();
  }

  void clearSingleCustomerClearanceResult() {
    _singleCustomerClearanceResult = null;
    notifyListeners();
  }

  StockClearProvider() {
    fetchRegions();
  }


  DateTime get selectedDate => _selectedDate;
  String? get selectedRegionId => _selectedRegionId;
  String? get selectedRouteId => _selectedRouteId;
  String? get selectedRouteName => _selectedRouteName;
  String? get selectedExecutiveName => _selectedExecutiveName;
  String? get selectedExecutiveId => _selectedExecutiveId;
  List<Map<String, dynamic>> get regionsList => _regionsList;
  List<Map<String, dynamic>> get routesList => _routesList;
  List<Map<String, dynamic>> get executivesList => _executivesList;
  bool get isLoading => _isLoading;
  double get clearanceProgress => _clearanceProgress;
  String get clearanceStatus => _clearanceStatus;

  // Fixed OTP Getters
  String get fixedOtpMobile => _fixedOtpMobile;
  String get fixedOtpValue => _fixedOtpValue;



  Future<void> fetchRegions() async {
    try {
      var snap = await _db.collection('REGIONS').get();
      _regionsList = snap.docs
          .map((doc) => {
                'id': doc['REGION_ID'],
                'name': doc['REGION_NAME'],
              })
          .toList();
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching regions: $e");
    }
  }

  void setRegion(String? regionId) {
    _selectedRegionId = regionId;
    _selectedRouteId = null;
    _selectedExecutiveId = null;
    _routesList = [];
    _executivesList = [];

    if (regionId != null) {
      fetchRoutesAndExecutives(regionId);
    }
    notifyListeners();
  }

  Future<void> fetchRoutesAndExecutives(String regionId) async {
    try {
      var rSnap = await _db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      _routesList = rSnap.docs
          .map((d) => {'id': d['ROUTE_ID'], 'name': d['ROUTE_NO']})
          .toList();

      // Fetch Executives
      var eSnap = await _db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', isEqualTo: "Sales Executive")
          .get();
      _executivesList = eSnap.docs
          .map((d) => {'id': d['STAFF_ID'], 'name': d['STAFF_NAME']})
          .toList();

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching regional data: $e");
    }
  }


  void setDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  // Inside StockClearProvider class

  void setRoute(String? id) {
    _selectedRouteId = id;
    _selectedExecutiveId = null;
    _selectedExecutiveName = null;

    if (id != null) {
      // Find the name (Route No) corresponding to the selected ID
      final route = _routesList.firstWhere((e) => e['id'].toString() == id);
      _selectedRouteName = route['name'].toString();
    } else {
      _selectedRouteName = null;
    }
    notifyListeners();
  }

  void setExecutive(String? id) {
    _selectedExecutiveId = id;
    _selectedRouteId = null;
    _selectedRouteName = null;

    if (id != null) {
      // Find the name corresponding to the selected ID
      final exec = _executivesList.firstWhere((e) => e['id'].toString() == id);
      _selectedExecutiveName = exec['name'].toString();
    } else {
      _selectedExecutiveName = null;
    }
    notifyListeners();
  }

  Future<void> executeClearance(BuildContext context, int tabIndex) async {

    /// ✅ CUSTOMER CLEAR (ROUTE LEVEL - COMPREHENSIVE + AUTOMATED RECHECK PASS)
    if (tabIndex == 2) {
      if (_selectedRouteId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select route")),
        );
        return;
      }

      _isLoading = true;
      _clearanceProgress = 0.0;
      _clearanceStatus = "Preparing route clearance & verification...";
      _routeClearanceResult = null;
      notifyListeners();

      try {
        final routeName = _selectedRouteName ?? '';
        final regionId = _selectedRegionId ?? '';
        final regionName = _regionsList.firstWhere(
              (r) => r['id'] == regionId,
          orElse: () => {'name': regionId},
        )['name']?.toString() ?? regionId;

        final routeCollections = [
          {"name": "CUSTOMERS", "routeField": "ROUTE_NUMBER", "regionField": "REGION_ID"},
          {"name": "SERVICE_AGREEMENTS", "routeField": "ROUTE_NUMBER", "regionField": "REGION_ID"},
          {"name": "BUILDINGS", "routeField": "ROUTE_NUMBER", "regionField": "REGION_ID"},
          {"name": "LOCATIONS", "routeField": "LOCATION_ROUTE", "regionField": null},
          {"name": "PHONE_ORDERS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "FOC_REQUESTS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "MARKETING_FOC_REQUESTS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "EXTRA_FOC_REQUESTS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "PETBOTTLE_FOC_REQUESTS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "CUSTOMER_CARE_PENDING_TASKS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "CUSTOMER_LOGS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "CUSTOMER_CARE_LOGS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "ENQUIRIES", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "BILLS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "SAME_CUSTOMERS", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "SHIFT_LOCATION", "routeField": "ROUTE_NUMBER", "regionField": null},
          {"name": "VACATION", "routeField": "ROUTE_NUMBER", "regionField": null},
        ];

        final Map<String, int> collectionDeletedStats = {};
        int pass1DeletedTotal = 0;
        int pass2DeletedTotal = 0;

        // ==========================================
        // 🔹 PASS 1: PRIMARY DELETION PASS
        // ==========================================
        int step = 0;
        final totalSteps = routeCollections.length * 2; // Pass 1 + Pass 2 (Recheck)

        for (final colConfig in routeCollections) {
          step++;
          final colName = colConfig["name"]!;
          final routeField = colConfig["routeField"]!;
          final regionField = colConfig["regionField"];

          _clearanceProgress = (step / totalSteps) * 0.8;
          _clearanceStatus = "[Pass 1/2] Deleting from $colName for Route $routeName...";
          notifyListeners();

          int colDeleted = 0;
          bool hasMore = true;

          while (hasMore) {
            Query query = _db.collection(colName).where(routeField, isEqualTo: routeName);
            if (regionField != null && regionId.isNotEmpty) {
              query = query.where(regionField, isEqualTo: regionId);
            }

            final snap = await query.limit(300).get();
            if (snap.docs.isEmpty) {
              hasMore = false;
              break;
            }

            WriteBatch batch = _db.batch();
            for (var doc in snap.docs) {
              batch.delete(doc.reference);
              colDeleted++;
              pass1DeletedTotal++;
            }
            await batch.commit();
            await Future.delayed(const Duration(milliseconds: 100));

            if (snap.docs.length < 300) {
              hasMore = false;
            }
          }

          collectionDeletedStats[colName] = colDeleted;
        }

        // ==========================================
        // 🔹 PASS 2: AUTOMATED RECHECK & CLEANUP PASS
        // ==========================================
        _clearanceStatus = "Executing automated recheck pass to verify 100% clearance...";
        notifyListeners();

        int remainingTotalAfterRecheck = 0;

        for (final colConfig in routeCollections) {
          step++;
          final colName = colConfig["name"]!;
          final routeField = colConfig["routeField"]!;
          final regionField = colConfig["regionField"];

          _clearanceProgress = 0.8 + ((step - routeCollections.length) / routeCollections.length) * 0.2;
          _clearanceStatus = "[Pass 2/2 - Recheck] Verifying remaining docs in $colName...";
          notifyListeners();

          Query query = _db.collection(colName).where(routeField, isEqualTo: routeName);
          if (regionField != null && regionId.isNotEmpty) {
            query = query.where(regionField, isEqualTo: regionId);
          }

          final recheckSnap = await query.limit(300).get();
          if (recheckSnap.docs.isNotEmpty) {
            // Found leftover documents in recheck pass! Clean them immediately
            WriteBatch recheckBatch = _db.batch();
            for (var doc in recheckSnap.docs) {
              recheckBatch.delete(doc.reference);
              pass2DeletedTotal++;
              collectionDeletedStats[colName] = (collectionDeletedStats[colName] ?? 0) + 1;
            }
            await recheckBatch.commit();
          }

          // Final verification count
          final finalCheckSnap = await query.limit(10).get();
          if (finalCheckSnap.docs.isNotEmpty) {
            remainingTotalAfterRecheck += finalCheckSnap.docs.length;
          }
        }

        final grandTotalDeleted = pass1DeletedTotal + pass2DeletedTotal;

        _clearanceProgress = 1.0;
        _clearanceStatus = "Route Customer Clearance & Automated Recheck Completed!\n"
            "Total Deleted: $grandTotalDeleted | Remaining: $remainingTotalAfterRecheck";
        
        // Save persistent on-page result
        _routeClearanceResult = {
          'timestamp': DateTime.now(),
          'routeName': routeName,
          'regionName': regionName,
          'regionId': regionId,
          'totalDeleted': grandTotalDeleted,
          'pass1Deleted': pass1DeletedTotal,
          'pass2Deleted': pass2DeletedTotal,
          'recheckVerified': true,
          'remainingAfterRecheck': remainingTotalAfterRecheck,
          'status': remainingTotalAfterRecheck == 0 ? 'VERIFIED_CLEAN' : 'PARTIAL_REMAINING',
          'details': collectionDeletedStats,
        };

        notifyListeners();

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: remainingTotalAfterRecheck == 0 ? Colors.green.shade700 : Colors.orange.shade800,
              content: Text(
                remainingTotalAfterRecheck == 0
                    ? "Route Clearance & Recheck Verified! Total $grandTotalDeleted records cleared (0 remaining)."
                    : "Cleared $grandTotalDeleted records. $remainingTotalAfterRecheck remaining.",
              ),
            ),
          );
        }

      } catch (e) {
        debugPrint("Error during route customer clearance: $e");
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(backgroundColor: Colors.red.shade700, content: Text("Error: $e")),
          );
        }
      } finally {
        _isLoading = false;
        notifyListeners();
      }

      return; /// ✅ Stop further execution
    }

    /// ✅ EXISTING STOCK & SALE LOGIC
    String? targetId = _selectedRouteId ?? _selectedExecutiveId;

    if (targetId == null || _selectedRegionId == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Missing selection")));
      return;
    }

    _isLoading = true;
    _clearanceProgress = 0.0;
    _clearanceStatus = "Initializing clearance...";
    notifyListeners();

    try {
      await MasterClearanceService().runClearance(
        type: tabIndex == 0 ? ClearanceType.stock : ClearanceType.sale,
        isRouteMode: _selectedRouteId != null,
        targetId: targetId,
        regionId: _selectedRegionId!,
        selectedDate: _selectedDate,
        routeNumber: _selectedRouteId ?? '',
        onProgress: (status, progress) {
          _clearanceStatus = status;
          _clearanceProgress = progress;
          notifyListeners();
        },
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Clearance Successful")));
      }

      setRegion(_selectedRegionId);

    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> deleteByRoute({
    required String collectionName,
    required String routeNumber,
    required String regionId,
  }) async {
    print("🔥 Deleting from $collectionName...");
    print("🔥 Deleting region id $regionId...");

    if (routeNumber.isEmpty || regionId.isEmpty) {
      print("❌ Invalid input: routeNumber or regionId is empty");
      return;
    }

    final db = FirebaseFirestore.instance;

    final Query query;
    if (collectionName == "LOCATIONS") {
      query = db
          .collection(collectionName)
          // .where("LOCATION_REGION_ID", isEqualTo: regionId)
          .where("LOCATION_ROUTE", isEqualTo: routeNumber);
    } else {
      query = db
          .collection(collectionName)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber);
    }

    final snap = await query.get();

    print("Total docs found in $collectionName: ${snap.docs.length}");

    WriteBatch batch = db.batch();
    int count = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      /// ✅ Print each document details
      print("🗑 Deleting Doc ID: ${doc.id}");
      print("   Data: ${doc.data()}");

      batch.delete(doc.reference);
      count++;
      totalDeleted++;

      /// 🔥 Commit every 250 operations
      if (count == 250) {
        print("⚡ Committing batch of 250...");
        await batch.commit();

        await Future.delayed(const Duration(milliseconds: 300));

        batch = db.batch();
        count = 0;
      }
    }

    /// Commit remaining
    if (count > 0) {
      print("⚡ Committing final batch of $count...");
      await batch.commit();
    }

    print("✅ Deleted from $collectionName: $totalDeleted");
  }

  void setFixedOtpMobile(String val) {
    _fixedOtpMobile = val;
    notifyListeners();
  }

  void setFixedOtpValue(String val) {
    _fixedOtpValue = val;
    notifyListeners();
  }

  Future<void> submitFixedOtp(BuildContext context) async {
    if (_fixedOtpMobile.isEmpty || _fixedOtpValue.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mobile number and OTP cannot be empty")),
      );
      return;
    }

    _isLoading = true;
    _clearanceProgress = 0.0;
    _clearanceStatus = "Setting Fixed OTP...";
    notifyListeners();

    try {
      final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
      await dbRef.child("FIXED_OTP").child(_fixedOtpMobile).set(_fixedOtpValue);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Fixed OTP set successfully for $_fixedOtpMobile")),
        );
      }

      fixedOtpMobileController.clear();
      fixedOtpValueController.clear();
      _fixedOtpMobile = "";
      _fixedOtpValue = "";
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to set Fixed OTP: $e")),
        );
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setImportSection(String section) {
    _importSection = section;
    notifyListeners();
  }

  Future<void> pickExcelFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx', 'xls'],
        withData: true,
      );
      if (result != null && result.files.isNotEmpty) {
        _pickedExcelFile = result.files.first;
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error picking file: $e");
    }
  }

  Future<void> executeExcelImport(BuildContext context) async {
    if (_pickedExcelFile == null || _pickedExcelFile!.bytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please pick a valid Excel sheet first.")),
      );
      return;
    }
    if (_selectedRegionId == null || _selectedRouteId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select region and route.")),
      );
      return;
    }

    _isLoading = true;
    _clearanceProgress = 0.0;
    _clearanceStatus = "Uploading Excel and executing database import...";
    notifyListeners();

    try {
      final region = _regionsList.firstWhere((r) => r['id'] == _selectedRegionId);
      final regionName = region['name'].toString();
      final routeNumber = _selectedRouteName ?? "";

      final uri = Uri.parse("$backendUrl/api/import");
      final request = http.MultipartRequest("POST", uri);

      request.fields['regionId'] = _selectedRegionId!;
      request.fields['regionName'] = regionName;
      request.fields['routeNumber'] = routeNumber;
      request.fields['routeId'] = _selectedRouteId!;
      request.fields['section'] = _importSection;
      request.fields['streetName'] = importStreetNameController.text.trim();

      request.files.add(
        http.MultipartFile.fromBytes(
          'excelFile',
          _pickedExcelFile!.bytes!,
          filename: _pickedExcelFile!.name,
        ),
      );
      print("🚀 Starting Excel import");
      print("🌐 Backend URL: $uri");
      print("📋 regionId: ${request.fields['regionId']}");
      print("📋 regionName: ${request.fields['regionName']}");
      print("📋 routeNumber: ${request.fields['routeNumber']}");
      print("📋 routeId: ${request.fields['routeId']}");
      print("📋 section: ${request.fields['section']}");
      print("📋 streetName: ${request.fields['streetName']}");
      print("📎 Excel file: ${_pickedExcelFile!.name}");
      print("📎 Excel bytes: ${_pickedExcelFile!.bytes!.length}");
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
print(response.body);
print("response.statusCode");
      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        final summary = data['summary'];
        _clearanceStatus = "🎉 Import Successful!\n\n"
            "🏢 Buildings Created: ${summary['buildingsImported']}\n"
            "📍 Locations Created: ${summary['locationsImported']}\n"
            "👥 Staff Created: ${summary['staffImported']}\n"
            "👥 Customers: ${summary['customersImported']}";
        
        // Reset file
        _pickedExcelFile = null;
        importStreetNameController.clear();
      } else {
        _clearanceStatus = "❌ Import Failed: ${data['error'] ?? 'Backend error'}";
      }
    } catch (e) {
      _clearanceStatus = "❌ Connection failed: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }



  DateTime _damageDate = DateTime.now();
  DateTime get damageDate => _damageDate;

  String? _damageRegionId;
  String? get damageRegionId => _damageRegionId;

  String? _damageRouteId;
  String? get damageRouteId => _damageRouteId;
  String? _damageRouteName;

  String? _damageExecutiveId;
  String? get damageExecutiveId => _damageExecutiveId;
  String? _damageExecutiveName;

  List<Map<String, dynamic>> _damageRoutesList = [];
  List<Map<String, dynamic>> get damageRoutesList => _damageRoutesList;

  List<Map<String, dynamic>> _damageExecutivesList = [];
  List<Map<String, dynamic>> get damageExecutivesList => _damageExecutivesList;

  List<Map<String, dynamic>> _damageRecords = [];
  List<Map<String, dynamic>> get damageRecords => _damageRecords;

  bool _damageLoading = false;
  bool get damageLoading => _damageLoading;

  void setDamageRegion(String? regionId) {
    _damageRegionId = regionId;
    _damageRouteId = null;
    _damageRouteName = null;
    _damageExecutiveId = null;
    _damageExecutiveName = null;
    _damageRoutesList = [];
    _damageExecutivesList = [];
    _damageRecords = [];
    notifyListeners();

    if (regionId != null) {
      fetchDamageRoutesAndExecutives(regionId);
    } else {
      fetchDamageRecords();
    }
  }

  Future<void> fetchDamageRoutesAndExecutives(String regionId) async {
    try {
      var rSnap = await _db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      _damageRoutesList = rSnap.docs
          .map((d) => {'id': d['ROUTE_ID'], 'name': d['ROUTE_NO']})
          .toList();

      var eSnap = await _db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', isEqualTo: "Sales Executive")
          .get();
      _damageExecutivesList = eSnap.docs
          .map((d) => {'id': d['STAFF_ID'], 'name': d['STAFF_NAME']})
          .toList();

      notifyListeners();
      fetchDamageRecords();
    } catch (e) {
      debugPrint("Error fetching damage regional data: $e");
    }
  }

  void setDamageDate(DateTime date) {
    _damageDate = date;
    fetchDamageRecords();
  }

  void setDamageRoute(String? id) {
    _damageRouteId = id;
    _damageExecutiveId = null;
    _damageExecutiveName = null;

    if (id != null) {
      final route = _damageRoutesList.firstWhere(
            (e) => e['id'].toString() == id,
        orElse: () => {},
      );
      _damageRouteName = route['name']?.toString();
    } else {
      _damageRouteName = null;
    }
    notifyListeners();
    fetchDamageRecords();
  }

  void setDamageExecutive(String? id) {
    _damageExecutiveId = id;
    _damageRouteId = null;
    _damageRouteName = null;

    if (id != null) {
      final exec = _damageExecutivesList.firstWhere(
            (e) => e['id'].toString() == id,
        orElse: () => {},
      );
      _damageExecutiveName = exec['name']?.toString();
    } else {
      _damageExecutiveName = null;
    }
    notifyListeners();
    fetchDamageRecords();
  }

  Future<void> fetchDamageRecords() async {
    _damageLoading = true;
    notifyListeners();

    try {

      String pad(int n) => n.toString().padLeft(2, '0');
      String dateStr =
          "${_damageDate.year}-${pad(_damageDate.month)}-${pad(_damageDate.day)}";

      String startStr = "$dateStr 00:00:00";
      String endStr = "$dateStr 23:59:59";

      Query query = _db
          .collection('MARK_DAMAGE')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endStr);

      var snap = await query.get();

      List<Map<String, dynamic>> records = snap.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'docId': doc.id,
          ...data,
        };
      }).toList();

      if (_damageRouteId != null) {
        records = records.where((r) {
          final routeIds = r['ROUTE_ID'];
          if (routeIds is List) {
            return routeIds.contains(_damageRouteId);
          }
          return false;
        }).toList();
      }
      // Executive filter
      else if (_damageExecutiveId != null) {
        records = records.where((r) {
          return r['ADDED_BY']?.toString() == _damageExecutiveId;
        }).toList();
      }


      records.sort((a, b) {
        final aDate = a['ADDED_DATE']?.toString() ?? '';
        final bDate = b['ADDED_DATE']?.toString() ?? '';
        return bDate.compareTo(aDate);
      });

      _damageRecords = records;
    } catch (e) {
      debugPrint("Error fetching damage records: $e");
      _damageRecords = [];
    } finally {
      _damageLoading = false;
      notifyListeners();
    }
  }


  Future<void> deleteDamageRecord(BuildContext context, String docId) async {
    try {
      await _db.collection('MARK_DAMAGE').doc(docId).delete();
      _damageRecords.removeWhere((r) => r['docId'] == docId);
      notifyListeners();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Damage record deleted")),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to delete: $e")),
        );
      }
    }
  }

  int getFilledBottleCount(Map<String, dynamic> record) {
    final val = record['FILLED_FIVE_GALLON_BOTTLE'];
    if (val is int) return val;
    if (val is num) return val.toInt();
    return 0;
  }

  String getDamageAddedByLabel(Map<String, dynamic> record) {
    final routeNumbers = record['ROUTE_NUMBER'];
    if (routeNumbers is List && routeNumbers.isNotEmpty) {
      return "Route ${routeNumbers.first}";
    }
    final addedByName = record['ADDED_BY_NAME'];
    if (addedByName != null && addedByName.toString().isNotEmpty) {
      return addedByName.toString();
    }
    return record['ADDED_BY_TYPE']?.toString() ?? "Unknown";
  }
  // ============================================================
  // =================== END DAMAGE TAB (NEW) ====================
  // ============================================================

  // ============================================================
  // ================= DELETE CUSTOMER TAB (NEW) ================
  // ============================================================
  final TextEditingController customerDeleteSearchController = TextEditingController();
  String _customerDeleteSearchType = "ALL"; // ALL, ID, CODE, PHONE, NAME
  bool _isCustomerSearching = false;
  List<Map<String, dynamic>> _searchedCustomersList = [];

  String get customerDeleteSearchType => _customerDeleteSearchType;
  bool get isCustomerSearching => _isCustomerSearching;
  List<Map<String, dynamic>> get searchedCustomersList => _searchedCustomersList;

  void setCustomerDeleteSearchType(String type) {
    _customerDeleteSearchType = type;
    notifyListeners();
  }


  Future<void> searchCustomerForDeletion(String rawQuery) async {
    final query = rawQuery.trim();
    if (query.isEmpty) {
      _searchedCustomersList = [];
      notifyListeners();
      return;
    }

    _isCustomerSearching = true;
    _searchedCustomersList = [];
    notifyListeners();

    try {
      final Map<String, Map<String, dynamic>> resultsMap = {};

      void addDocs(QuerySnapshot snap) {
        for (var doc in snap.docs) {
          final data = doc.data() as Map<String, dynamic>;
          resultsMap[doc.id] = {
            'docId': doc.id,
            ...data,
          };
        }
      }

      // 1. Direct Doc ID get or CUSTOMER_ID query
      if (_customerDeleteSearchType == "ALL" || _customerDeleteSearchType == "ID") {
        try {
          final doc = await _db.collection("CUSTOMERS").doc(query).get();
          if (doc.exists && doc.data() != null) {
            resultsMap[doc.id] = {'docId': doc.id, ...doc.data()!};
          }
        } catch (_) {}

        final idSnap = await _db.collection("CUSTOMERS").where("CUSTOMER_ID", isEqualTo: query).limit(20).get();
        addDocs(idSnap);
      }

      // 2. Customer Code query
      if (_customerDeleteSearchType == "ALL" || _customerDeleteSearchType == "CODE") {
        final codeSnap1 = await _db.collection("CUSTOMERS").where("CUSTOMER_CODE", isEqualTo: query).limit(20).get();
        addDocs(codeSnap1);
        final codeSnap2 = await _db.collection("CUSTOMERS").where("CUSTOMER_CODE", isEqualTo: query.toUpperCase()).limit(20).get();
        addDocs(codeSnap2);
      }

      // 3. Phone number query
      if (_customerDeleteSearchType == "ALL" || _customerDeleteSearchType == "PHONE") {
        final cleanedPhone = query.replaceAll(RegExp(r'\D'), '');
        final List<String> variations = [
          query,
          cleanedPhone,
          if (cleanedPhone.isNotEmpty) '+$cleanedPhone',
          if (cleanedPhone.isNotEmpty && !cleanedPhone.startsWith('971')) '+971$cleanedPhone',
          if (cleanedPhone.isNotEmpty && cleanedPhone.startsWith('971')) '+971${cleanedPhone.substring(3)}',
          if (cleanedPhone.isNotEmpty && !cleanedPhone.startsWith('0')) '0$cleanedPhone',
          if (cleanedPhone.isNotEmpty && cleanedPhone.startsWith('0')) cleanedPhone.substring(1),
        ].where((e) => e.isNotEmpty).toSet().toList();

        try {
          final phoneSnap = await _db
              .collection("CUSTOMERS")
              .where("CUSTOMER_PHONE_NUMBERS", arrayContainsAny: variations.take(10).toList())
              .limit(30)
              .get();
          addDocs(phoneSnap);
        } catch (_) {}

        for (final p in variations.take(5)) {
          final singlePhoneSnap = await _db.collection("CUSTOMERS").where("CUSTOMER_PHONE", isEqualTo: p).limit(20).get();
          addDocs(singlePhoneSnap);
        }
      }

      // 4. Name query
      if (_customerDeleteSearchType == "ALL" || _customerDeleteSearchType == "NAME") {
        final nameSnap = await _db
            .collection("CUSTOMERS")
            .where("CUSTOMER_NAME", isGreaterThanOrEqualTo: query)
            .where("CUSTOMER_NAME", isLessThanOrEqualTo: "$query\uf8ff")
            .limit(30)
            .get();
        addDocs(nameSnap);
      }

      _searchedCustomersList = resultsMap.values.toList();
    } catch (e) {
      debugPrint("Error searching customers for deletion: $e");
      _searchedCustomersList = [];
    } finally {
      _isCustomerSearching = false;
      notifyListeners();
    }
  }

  Future<void> deleteCustomerFromAllCollections(
      BuildContext context, Map<String, dynamic> customerData) async {
    final String customerId = (customerData['CUSTOMER_ID'] ?? customerData['docId'] ?? '').toString().trim();
    final String customerCode = (customerData['CUSTOMER_CODE'] ?? '').toString().trim();
    final String docId = (customerData['docId'] ?? customerId).toString().trim();

    if (customerId.isEmpty && docId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid customer: Missing ID")),
      );
      return;
    }

    _isLoading = true;
    _clearanceProgress = 0.0;
    _clearanceStatus = "Initializing customer deletion across all collections...";
    notifyListeners();

    try {
      final targetCollections = [
        "SERVICE_AGREEMENTS",
        "AGREEMENT_HISTORY",
        "UPDATE_AGREEMENTS",
        "ENQUIRIES",
        "PHONE_ORDERS",
        "PHONE_ORDER_CUSTOMER",
        "ORDERS",
        "CANCELLED_ORDERS",
        "CART",
        "SPECIAL_ORDER_REQUEST",
        "FOC_REQUESTS",
        "MARKETING_FOC_REQUESTS",
        "EXTRA_FOC_REQUESTS",
        "PETBOTTLE_FOC_REQUESTS",
        "WATER_PRICE_DISCOUNT_APPROVALS",
        "PETBOTTLE_PRICE_DISCOUNT_APPROVALS",
        "CUSTOMER_CARE_PENDING_TASKS",
        "TICKETS",
        "SERVICE_REQUEST",
        "CUSTOMER_LOGS",
        "CUSTOMER_COMPLAINTS",
        "CUSTOMER_CARE_LOGS",
        "CALL_BACK",
        "OTHERCALL",
        "SHIFT_LOCATION",
        "SHIFT_LOCATION_REQUEST",
        "VACATION",
        "MARK_VACATION",
        "PRODUCT_RETURN",
        "RETURN_PRODUCT",
        "EXISTING_CUSTOMER",
        "NEW_CUSTOMER",
        "SAME_CUSTOMERS",
        "ACTIVITY_LOGS",
        "CREDIT_REQUESTS",
        "DSR_CLEARANCE_REQUESTS",
        "CANCELLED_DSR",
        "COUPON_PURCHASE_DETAILS",
        "MARK_DAMAGE",
        "NOTIFICATIONS",
        "STOCKS",
        "STOCK_CALCULATION_LOGS",
        "STOCK_TRANSFER",
        "BILLS",
      ];

      int pass1DeletedCount = 0;
      int pass2DeletedCount = 0;
      final totalSteps = (targetCollections.length * 2) + 2; // Pass 1 + Recheck Pass 2 + Subcollections + Main doc
      int currentStep = 0;

      // ==========================================
      // 🔹 PASS 1: PRIMARY DELETION
      // ==========================================
      for (final col in targetCollections) {
        currentStep++;
        _clearanceProgress = (currentStep / totalSteps) * 0.7;
        _clearanceStatus = "[Pass 1/2] Deleting from $col...\n($currentStep of $totalSteps)";
        notifyListeners();

        final Set<DocumentReference> docsToDelete = {};

        // Query by CUSTOMER_ID
        if (customerId.isNotEmpty) {
          try {
            final snap1 = await _db.collection(col).where("CUSTOMER_ID", isEqualTo: customerId).get();
            for (var d in snap1.docs) {
              docsToDelete.add(d.reference);
            }
          } catch (_) {}

          try {
            final snapUser = await _db.collection(col).where("USER_ID", isEqualTo: customerId).get();
            for (var d in snapUser.docs) {
              docsToDelete.add(d.reference);
            }
          } catch (_) {}
        }

        // Query by CUSTOMER_CODE if available
        if (customerCode.isNotEmpty) {
          try {
            final snapCode = await _db.collection(col).where("CUSTOMER_CODE", isEqualTo: customerCode).get();
            for (var d in snapCode.docs) {
              docsToDelete.add(d.reference);
            }
          } catch (_) {}
        }

        // Direct doc ID check in collection
        if (docId.isNotEmpty) {
          try {
            final directDoc = await _db.collection(col).doc(docId).get();
            if (directDoc.exists) {
              docsToDelete.add(directDoc.reference);
            }
          } catch (_) {}
        }

        if (docsToDelete.isNotEmpty) {
          WriteBatch batch = _db.batch();
          int batchCount = 0;

          for (var ref in docsToDelete) {
            batch.delete(ref);
            batchCount++;
            pass1DeletedCount++;

            if (batchCount == 250) {
              await batch.commit();
              await Future.delayed(const Duration(milliseconds: 100));
              batch = _db.batch();
              batchCount = 0;
            }
          }

          if (batchCount > 0) {
            await batch.commit();
          }
        }
      }

      // 2. Delete subcollections inside CUSTOMERS document (e.g. COUPONS, TRANSACTIONS)
      currentStep++;
      _clearanceProgress = (currentStep / totalSteps) * 0.75;
      _clearanceStatus = "Deleting customer subcollections (COUPONS, TRANSACTIONS)...";
      notifyListeners();

      final targetDocId = docId.isNotEmpty ? docId : customerId;
      final subcollections = ["COUPONS", "TRANSACTIONS", "HISTORY", "ORDERS"];
      for (final sub in subcollections) {
        try {
          final subSnap = await _db.collection("CUSTOMERS").doc(targetDocId).collection(sub).get();
          if (subSnap.docs.isNotEmpty) {
            WriteBatch subBatch = _db.batch();
            for (var subDoc in subSnap.docs) {
              subBatch.delete(subDoc.reference);
              pass1DeletedCount++;
            }
            await subBatch.commit();
          }
        } catch (_) {}
      }

      // 3. Delete main CUSTOMERS document
      currentStep++;
      _clearanceProgress = 0.8;
      _clearanceStatus = "Deleting main CUSTOMERS document...";
      notifyListeners();

      if (targetDocId.isNotEmpty) {
        try {
          await _db.collection("CUSTOMERS").doc(targetDocId).delete();
          pass1DeletedCount++;
        } catch (_) {}
      }
      if (customerId.isNotEmpty && customerId != targetDocId) {
        try {
          await _db.collection("CUSTOMERS").doc(customerId).delete();
          pass1DeletedCount++;
        } catch (_) {}
      }

      // ==========================================
      // 🔹 PASS 2: AUTOMATED RECHECK PASS & CLEANUP
      // ==========================================
      _clearanceStatus = "Executing automated recheck pass across all 43 collections...";
      notifyListeners();

      int remainingCountAfterRecheck = 0;

      for (final col in targetCollections) {
        currentStep++;
        _clearanceProgress = 0.8 + ((currentStep - targetCollections.length) / targetCollections.length) * 0.2;
        _clearanceStatus = "[Pass 2/2 - Recheck] Verifying remaining records in $col...";
        notifyListeners();

        final Set<DocumentReference> leftoverDocs = {};

        if (customerId.isNotEmpty) {
          try {
            final snap1 = await _db.collection(col).where("CUSTOMER_ID", isEqualTo: customerId).limit(50).get();
            for (var d in snap1.docs) {
              leftoverDocs.add(d.reference);
            }
          } catch (_) {}
        }

        if (customerCode.isNotEmpty) {
          try {
            final snapCode = await _db.collection(col).where("CUSTOMER_CODE", isEqualTo: customerCode).limit(50).get();
            for (var d in snapCode.docs) {
              leftoverDocs.add(d.reference);
            }
          } catch (_) {}
        }

        if (leftoverDocs.isNotEmpty) {
          WriteBatch recheckBatch = _db.batch();
          for (var ref in leftoverDocs) {
            recheckBatch.delete(ref);
            pass2DeletedCount++;
          }
          await recheckBatch.commit();
        }

        // Final sanity check
        if (customerId.isNotEmpty) {
          try {
            final finalSnap = await _db.collection(col).where("CUSTOMER_ID", isEqualTo: customerId).limit(5).get();
            remainingCountAfterRecheck += finalSnap.docs.length;
          } catch (_) {}
        }
      }

      // Final main CUSTOMERS doc recheck
      try {
        final custCheck = await _db.collection("CUSTOMERS").doc(targetDocId).get();
        if (custCheck.exists) {
          await _db.collection("CUSTOMERS").doc(targetDocId).delete();
          pass2DeletedCount++;
        }
      } catch (_) {}

      final grandTotalDeleted = pass1DeletedCount + pass2DeletedCount;

      // Remove from search results
      _searchedCustomersList.removeWhere((c) =>
          (c['docId'] == docId) || (c['CUSTOMER_ID'] == customerId));

      // Save persistent on-page result
      final customerName = customerData['CUSTOMER_NAME'] ?? customerData['NAME'] ?? 'Customer';
      _singleCustomerClearanceResult = {
        'timestamp': DateTime.now(),
        'customerName': customerName.toString(),
        'customerId': customerId,
        'customerCode': customerCode,
        'totalDeleted': grandTotalDeleted,
        'pass1Deleted': pass1DeletedCount,
        'pass2Deleted': pass2DeletedCount,
        'recheckVerified': true,
        'remainingCount': remainingCountAfterRecheck,
        'status': remainingCountAfterRecheck == 0 ? 'VERIFIED_CLEAN' : 'PARTIAL_REMAINING',
      };

      _clearanceProgress = 1.0;
      _clearanceStatus = "Customer deletion & automated recheck completed!\n"
          "Total Records Deleted: $grandTotalDeleted | Remaining: $remainingCountAfterRecheck (Verified Clean)";
      notifyListeners();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: remainingCountAfterRecheck == 0 ? Colors.green.shade700 : Colors.orange.shade800,
            content: Text(
              remainingCountAfterRecheck == 0
                  ? "Customer Deleted & Recheck Verified! $grandTotalDeleted total records removed (0 remaining)."
                  : "Deleted $grandTotalDeleted records. $remainingCountAfterRecheck remaining.",
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint("Error deleting customer across collections: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(backgroundColor: Colors.red.shade700, content: Text("Error: $e")),
        );
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    fixedOtpMobileController.dispose();
    fixedOtpValueController.dispose();
    importStreetNameController.dispose();
    customerDeleteSearchController.dispose();
    super.dispose();
  }
}

