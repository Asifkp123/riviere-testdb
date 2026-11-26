import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:riviere/Modules/fleet_manager/auth/models/fleet_manager_user_model.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service class encapsulating all Firebase, database, network,
/// and local storage operations for Fleet Manager authentication.
class FleetManagerAuthService {
  final FirebaseFirestore _db;
  final DatabaseReference _mRoot;

  FleetManagerAuthService({
    FirebaseFirestore? firestore,
    DatabaseReference? realtimeDb,
  })  : _db = firestore ?? FirebaseFirestore.instance,
        _mRoot = realtimeDb ?? FirebaseDatabase.instance.ref();

  /// Queries STAFF_DETAILS collection for a staff member with a Fleet Manager role.
  Future<Map<String, dynamic>?> getStaffDetails(String phoneNumber) async {
    try {
      final String cleanPhone = phoneNumber.trim();
      QuerySnapshot snapshot = await _db
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: cleanPhone)
          .where("STAFF_JOB_ROLE", isEqualTo: "Fleet Manager")
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (final doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          data['STAFF_ID'] = doc.id;
          if (isStaffActive(data)) {
            return data;
          }
        }
        final doc = snapshot.docs.first;
        final data = doc.data() as Map<String, dynamic>;
        data['STAFF_ID'] = doc.id;
        return data;
      }

      return null;
    } catch (e) {
      debugPrint("Error fetching staff details for Fleet Manager: $e");
      rethrow;
    }
  }

  /// Fetches staff details directly by Firestore document ID (doc id).
  Future<Map<String, dynamic>?> getStaffDetailsById(String docId) async {
    try {
      if (docId.trim().isEmpty) return null;
      final doc = await _db.collection("STAFF_DETAILS").doc(docId.trim()).get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        data['STAFF_ID'] = doc.id;
        return data;
      }
      return null;
    } catch (e) {
      debugPrint("Error fetching staff details by docId $docId: $e");
      return null;
    }
  }

  /// Validates whether the staff member is in active and authorized status.
  /// Strict validation condition:
  /// (STATUS == 'ACTIVE', ACTIVE_CUSTOMER != 'NO', IS_DEACTIVATED != true)
  bool isStaffActive(Map<String, dynamic> staffData) {
    final String status =
        staffData['STATUS']?.toString().trim().toUpperCase() ?? '';
    final String activeCustomer =
        staffData['ACTIVE_CUSTOMER']?.toString().trim().toUpperCase() ?? '';
    final bool isDeactivated = staffData['IS_DEACTIVATED'] == true;

    return status == 'ACTIVE' &&
        activeCustomer != 'NO' &&
        !isDeactivated;
  }

  /// Subscribes to the Realtime Database FIXED_OTP list for test numbers.
  StreamSubscription listenToFixedOtps(
    void Function(List<String> otps) onData, {
    void Function(dynamic error)? onError,
  }) {
    return _mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
      final List<String> fixedList = [];
      if (databaseEvent.snapshot.exists &&
          databaseEvent.snapshot.value is Map) {
        final Map<dynamic, dynamic> map =
            databaseEvent.snapshot.value as Map<dynamic, dynamic>;
        map.forEach((key, value) {
          fixedList.add(key.toString());
        });
      }
      onData(fixedList);
    }, onError: onError);
  }

  /// Retrieves the fixed OTP for a specific test phone number from Realtime Database.
  Future<String?> getFixedOtpForNumber(String phoneNumber) async {
    try {
      final DataSnapshot snapshot =
          (await _mRoot.child("FIXED_OTP").child(phoneNumber).once()).snapshot;
      if (snapshot.exists && snapshot.value != null) {
        return snapshot.value.toString().trim();
      }
      return null;
    } catch (e) {
      debugPrint("Error fetching fixed OTP for $phoneNumber: $e");
      return null;
    }
  }

  /// Dispatches the OTP SMS via Sarv SMS campaign API.
  /// Uses a CORS proxy on Web to prevent browser CORS blocks, and direct Dio on Android.
  Future<bool> sendOtpSms({
    required String phoneNumber,
    required String otp,
  }) async {
    try {
      final String apiUrl =
          'https://m1.sarv.com/api/v2.0/sms_campaign.php?token=140634824266559c35cb5aa4.81948085&user_id=76595417&route=TR&template_id=13908&sender_id=SPINEO&language=EN&template=OTP+for+your+mobile+number+verification+is+$otp.Spinecodes&contact_numbers=$phoneNumber';

      final dio = Dio();
      final requestUrl = kIsWeb
          ? "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$apiUrl"
          : apiUrl;

      final response = await dio.get(requestUrl);
      return response.statusCode == 200;
    } catch (e) {
      debugPrint("Error dispatching OTP SMS via Sarv API: $e");
      return false;
    }
  }

  /// Records an audit log entry in the Firestore LOGINS collection.
  Future<void> recordLoginAudit({
    required String phoneNumber,
    required String otp,
  }) async {
    try {
      final String adminId = 'FMLogin${DateTime.now().microsecondsSinceEpoch}';
      await _db.collection("LOGINS").doc(adminId).set({
        'MOBILE': phoneNumber,
        'OTP': otp,
        'DESIGNATION': 'Fleet Manager',
        'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint("Error recording login audit trail: $e");
    }
  }

  /// Persists Fleet Manager session in SharedPreferences (never stores OTP).
  Future<void> saveSession(FleetManagerUserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', user.staffName);
    await prefs.setString('userId', user.staffId);
    await prefs.setString('employeeId', user.empId);
    await prefs.setString('phoneNumber', user.staffPhone);
    await prefs.setString('job_role', user.designation);
    await prefs.setString('loginType', 'FleetManager');
    await prefs.setStringList('fmRegionNames', user.regions);
    await prefs.setStringList('fmRegionIds', user.regionIds);

    if (user.regions.isNotEmpty) {
      await prefs.setString('region', user.regions.first);
    }
    if (user.regionIds.isNotEmpty) {
      await prefs.setString('regionId', user.regionIds.first);
    }
  }

  /// Loads the persisted Fleet Manager session from SharedPreferences if valid.
  Future<FleetManagerUserModel?> getSavedSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final loginType = prefs.getString('loginType');
      if (loginType == 'FleetManager') {
        final staffId = prefs.getString('userId') ?? '';
        final staffName = prefs.getString('userName') ?? '';
        final staffPhone = prefs.getString('phoneNumber') ?? '';
        final empId = prefs.getString('employeeId') ?? '';
        final designation = prefs.getString('job_role') ?? 'Fleet Manager';
        final regions = prefs.getStringList('fmRegionNames') ?? [];
        final regionIds = prefs.getStringList('fmRegionIds') ?? [];

        if (staffName.isNotEmpty || staffPhone.isNotEmpty) {
          return FleetManagerModel(
            staffId: staffId,
            firstName: '',
            lastName: '',
            staffName: staffName,
            staffNameLowercase: staffName.toLowerCase(),
            staffEmployeeId: empId,
            staffPhoneNumber: staffPhone,
            staffWhatsappNumber: '',
            staffJobRole: designation,
            staffJobRoleId: '',
            staffEmiratesId: '',
            staffImage: '',
            staffImageBase64: '',
            staffUserName: '',
            addedBy: '',
            status: 'ACTIVE',
            spareStaffStatus: '',
            activeCustomer: true,
            isDeactivated: false,
            isSpareStaff: false,
            creditLimit: 0,
            addedTime: null,
            updatedTime: null,
            staffRegion: regions,
            staffRegionId: regionIds,
            staffRegionUppercase: regions.map((r) => r.toUpperCase()).toList(),
            staffRoute: const [],
            staffRouteId: const [],
            staffRouteLowercase: const [],
          );
        }
      }
      return null;
    } catch (e) {
      debugPrint("Error reading Fleet Manager session from SharedPreferences: $e");
      return null;
    }
  }

  /// Clears all stored Fleet Manager session tokens and wipes local storage on logout.
  Future<void> clearSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('userName');
      await prefs.remove('userId');
      await prefs.remove('employeeId');
      await prefs.remove('phoneNumber');
      await prefs.remove('region');
      await prefs.remove('regionId');
      await prefs.remove('fmRegionNames');
      await prefs.remove('fmRegionIds');
      await prefs.remove('job_role');
      await prefs.remove('loginType');
      await prefs.clear();
    } catch (e) {
      debugPrint("Error clearing SharedPreferences on Fleet Manager logout: $e");
    }
    FirestoreLogger.I.clearGlobalContext();
    FirestoreLogger.I.clearLocalContext();
  }

  /// Sets global logging context for tracking across the application.
  void setGlobalContext(FleetManagerUserModel user) {
    FirestoreLogger.I.setGlobalContext(
      userId: user.staffId.isNotEmpty ? user.staffId : user.staffPhone,
      userName: user.staffName,
      userRole: 'Fleet Manager',
      jobRole: user.designation,
      region: user.regions.isNotEmpty ? user.regions.first : '',
      deviceInfo: kIsWeb ? 'Web Browser' : 'Android App',
    );
  }
}

