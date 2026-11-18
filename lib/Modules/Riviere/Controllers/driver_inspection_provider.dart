
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/my_functions.dart';
import '../../Driver/Provider/authProviderForDriver.dart';
import '../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../Views/driver_inspection_screen.dart';

export '../Models/driver_inspection_model.dart';

class DriverInspectionProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final DatabaseReference _rtdbRef = FirebaseDatabase.instance.ref();

  bool _isChecking = false;
  bool get isChecking => _isChecking;

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  bool _isRtdbEnabled = false;
  bool get isRtdbEnabled => _isRtdbEnabled;

  DriverInspectionProvider() {
    listenToRealtimeDbToggle();
  }

  /// Listens to `checkVehicleInspection` toggle in Firebase Realtime Database.
  void listenToRealtimeDbToggle() {
    try {
      // Listen to root "checkVehicleInspection"
      _rtdbRef.child("checkVehicleInspection").onValue.listen((event) {
        if (event.snapshot.exists && event.snapshot.value != null) {
          _isRtdbEnabled = _parseBoolValue(event.snapshot.value);
          notifyListeners();
        }
      }, onError: (e) {
        debugPrint("Error listening to checkVehicleInspection RTDB: $e");
      });

      // Listen to "0/checkVehicleInspection"
      _rtdbRef.child("0").child("checkVehicleInspection").onValue.listen((event) {
        if (event.snapshot.exists && event.snapshot.value != null) {
          _isRtdbEnabled = _parseBoolValue(event.snapshot.value);
          notifyListeners();
        }
      }, onError: (e) {
        debugPrint("Error listening to 0/checkVehicleInspection RTDB: $e");
      });
    } catch (e) {
      debugPrint("Error setting up Realtime Database listener: $e");
    }
  }

  /// Checks whether vehicle inspection is enabled in Realtime Database.
  /// If true -> function works (inspection is enforced).
  /// If false -> function does not work (inspection is bypassed).
  Future<bool> isVehicleInspectionEnabledInRealtimeDb() async {
    try {
      // 1. Check root "checkVehicleInspection"
      try {
        final snap = await _rtdbRef
            .child("checkVehicleInspection")
            .get()
            .timeout(const Duration(seconds: 3));
        if (snap.exists && snap.value != null) {
          _isRtdbEnabled = _parseBoolValue(snap.value);
          return _isRtdbEnabled;
        }
      } catch (_) {}

      // 2. Check under "0/checkVehicleInspection"
      try {
        final snap = await _rtdbRef
            .child("0")
            .child("checkVehicleInspection")
            .get()
            .timeout(const Duration(seconds: 3));
        if (snap.exists && snap.value != null) {
          _isRtdbEnabled = _parseBoolValue(snap.value);
          return _isRtdbEnabled;
        }
      } catch (_) {}

      // 3. Check root "CHECK_VEHICLE_INSPECTION"
      try {
        final snap = await _rtdbRef
            .child("CHECK_VEHICLE_INSPECTION")
            .get()
            .timeout(const Duration(seconds: 2));
        if (snap.exists && snap.value != null) {
          _isRtdbEnabled = _parseBoolValue(snap.value);
          return _isRtdbEnabled;
        }
      } catch (_) {}

      // 4. Check under "0/CHECK_VEHICLE_INSPECTION"
      try {
        final snap = await _rtdbRef
            .child("0")
            .child("CHECK_VEHICLE_INSPECTION")
            .get()
            .timeout(const Duration(seconds: 2));
        if (snap.exists && snap.value != null) {
          _isRtdbEnabled = _parseBoolValue(snap.value);
          return _isRtdbEnabled;
        }
      } catch (_) {}

      return _isRtdbEnabled;
    } catch (e) {
      debugPrint("Error checking checkVehicleInspection in Realtime Database: $e");
      return _isRtdbEnabled;
    }
  }

  static bool _parseBoolValue(dynamic val) {
    if (val == null) return false;
    if (val is bool) return val;
    final str = val.toString().trim().toLowerCase();
    return str == 'true' || str == '1' || str == 'yes';
  }

  /// Today's date in UAE timezone (UTC+4).
  /// Format: dd/MM/yyyy
  static String getTodayUaeDate() {
    return DateFormat('dd/MM/yyyy').format(
      DateTime.now().toUtc().add(const Duration(hours: 4)),
    );
  }

  /// Extracts date in UAE timezone.
  /// Supports Timestamp, DateTime, String and milliseconds.
  static String? extractUaeDateString(
    dynamic rawDate, [
    String? today,
  ]) {
    if (rawDate == null) return null;

    try {
      DateTime? date;

      if (rawDate is Timestamp) {
        date = rawDate.toDate().toUtc().add(
              const Duration(hours: 4),
            );
      } else if (rawDate is DateTime) {
        date = rawDate.toUtc().add(
              const Duration(hours: 4),
            );
      } else if (rawDate is int) {
        date = DateTime.fromMillisecondsSinceEpoch(
          rawDate,
          isUtc: true,
        ).add(const Duration(hours: 4));
      } else if (rawDate is String) {
        final str = rawDate.trim();

        // Already formatted as dd/MM/yyyy.
        try {
          final parsed = DateFormat('dd/MM/yyyy').parseStrict(str);
          return DateFormat('dd/MM/yyyy').format(parsed);
        } catch (_) {}

        // Parse ISO date or datetime.
        try {
          date = DateTime.parse(str).toUtc().add(
                const Duration(hours: 4),
              );
        } catch (_) {
          return null;
        }
      }

      if (date == null) return null;

      return DateFormat('dd/MM/yyyy').format(date);
    } catch (e) {
      debugPrint('UAE date conversion error: $e');
      return null;
    }
  }

  /// Checks whether the given date is today's UAE date.
  static bool isDateTodayUae(dynamic rawDate) {
    if (rawDate == null) return false;

    final today = getTodayUaeDate();
    final savedDate = extractUaeDateString(rawDate, today);

    return savedDate != null && savedDate == today;
  }

  /// Core vehicle inspection check for Driver and Salesman.
  ///
  /// Controlled by Firebase Realtime Database (`checkVehicleInspection`):
  /// - If `checkVehicleInspection == false`: feature is disabled/not working,
  ///   driver bypasses inspection and is directly routed to Driver Home.
  /// - If `checkVehicleInspection == true`: feature is working/active,
  ///   checks Firestore:
  ///     VEHICLE_INSPECTION == true AND INSPECTION_DATE == today's UAE date
  ///     -> Home Screen
  ///     Otherwise -> Inspection Screen.
  Future<void> checkVehicleInspection({
    required BuildContext context,
    required String staffId,
  }) async {
    _isChecking = true;
    notifyListeners();

    try {
      // 1. Check Realtime Database toggle: is vehicle inspection enabled?
      final bool isInspectionActive =
          await isVehicleInspectionEnabledInRealtimeDb();

      debugPrint(
          "Realtime Database checkVehicleInspection toggle is: $isInspectionActive");

      final staffDoc =
          await _firestore.collection('STAFF_DETAILS').doc(staffId).get();

      if (!staffDoc.exists) {
        throw Exception('Staff document not found');
      }

      final data = staffDoc.data();

      if (data == null) {
        throw Exception('Staff data is empty');
      }

      final driverPhone =
          (data['STAFF_PHONE_NUMBER'] ?? '').toString().trim();

      // If checkVehicleInspection in RTDB is FALSE -> feature is OFF.
      // Bypass inspection and route directly to Driver Home.
      if (!isInspectionActive) {
        debugPrint(
            "Vehicle inspection is disabled in Realtime Database. Bypassing inspection.");
        if (driverPhone.isNotEmpty && context.mounted) {
          try {
            final driverAuthPro =
                Provider.of<AuthProviderForDriver>(context, listen: false);
            await driverAuthPro.userAuthorizedForDriver(
                driverPhone, 'DRIVER', context);
            return;
          } catch (e) {
            debugPrint("Driver authorization bypass error: $e");
          }
        }
        if (context.mounted) await navigateToHome(context);
        return;
      }

      // If checkVehicleInspection in RTDB is TRUE -> feature is ON.
      final role = (data['STAFF_JOB_ROLE'] ?? '')
          .toString()
          .trim()
          .toLowerCase();

      // Only Driver requires inspection.
      if (role != 'driver') {
        if (context.mounted) navigateToHome(context);
        return;
      }

      final isInspectionCompleted =
          data['VEHICLE_INSPECTION'] == true;

      final inspectionDate = data['INSPECTION_DATE'];

      final today = getTodayUaeDate();
      final savedDate = extractUaeDateString(inspectionDate, today);

      if (!context.mounted) return;

      if (isInspectionCompleted && savedDate == today) {
        if (driverPhone.isNotEmpty && context.mounted) {
          try {
            final driverAuthPro =
                Provider.of<AuthProviderForDriver>(context, listen: false);
            await driverAuthPro.userAuthorizedForDriver(
                driverPhone, 'DRIVER', context);
            return;
          } catch (e) {
            debugPrint("Driver authorization error: $e");
          }
        }
        if (context.mounted) await navigateToHome(context);
      } else {
        navigateToInspection(
          context,
          DriverInspectionScreen(
            driverName: data['STAFF_NAME'] ?? '',
            driverId: staffDoc.id,
            driverPhone: data['STAFF_PHONE_NUMBER'] ?? '',
            driverRouteNumber: (data['STAFF_ROUTE'] is List &&
                    (data['STAFF_ROUTE'] as List).isNotEmpty)
                ? data['STAFF_ROUTE'].first.toString()
                : '',
            driverRegionId: data['STAFF_REGION_ID'] ?? '',
            driverRegion: data['STAFF_REGION'] ?? '',
            staffDesignation: data['STAFF_JOB_ROLE'] ?? 'Driver',
            userRouteId: (data['STAFF_ROUTE_ID'] is List &&
                    (data['STAFF_ROUTE_ID'] as List).isNotEmpty)
                ? data['STAFF_ROUTE_ID'].first.toString()
                : '',
          ),
        );
      }
    } catch (e) {
      debugPrint('Inspection check error: $e');

      // Fail safely based on RTDB flag state
      if (context.mounted) {
        if (_isRtdbEnabled) {
          navigateToInspection(context);
        } else {
          navigateToHome(context);
        }
      }
    } finally {
      _isChecking = false;
      notifyListeners();
    }
  }


  /// Submits the daily vehicle inspection record to Firestore and updates STAFF_DETAILS.
  Future<bool> submitVehicleInspection({
    required Map<String, dynamic> inspectionData,
    String? staffId,
    String? staffPhone,
    String? staffRoute,
    String? staffRegionId,
  }) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      var id = staffId ?? prefs.getString('userId') ?? '';
      final phone = staffPhone ??
          prefs.getString('phoneNumber') ??
          prefs.getString('commonPhoneNumber') ??
          '';
      final route = staffRoute ?? prefs.getString('route') ?? '';
      final regionId = staffRegionId ?? prefs.getString('regionId') ?? '';

      if (id.isEmpty && phone.isNotEmpty) {
        final snap = await _firestore
            .collection("STAFF_DETAILS")
            .where("STAFF_PHONE_NUMBER", isEqualTo: phone)
            .limit(1)
            .get();
        if (snap.docs.isNotEmpty) {
          id = snap.docs.first.id;
          await prefs.setString('userId', id);
        }
      }

      final uaeDateToday = DateFormat('dd/MM/yyyy').format(
        DateTime.now().toUtc().add(const Duration(hours: 4)),
      );

      if (id.isNotEmpty) {
        await _firestore.collection("STAFF_DETAILS").doc(id).update({
          "VEHICLE_INSPECTION": true,
          "INSPECTION_DATE": uaeDateToday,
        });
      }

      final docId = (inspectionData['ID'] != null &&
              inspectionData['ID'].toString().isNotEmpty)
          ? inspectionData['ID'].toString()
          : DateTime.now().millisecondsSinceEpoch.toString();

      await _firestore.collection("DAILY_ROUTE_INSPECTION").doc(docId).set({
        ...inspectionData,
        "ID": docId,
        "STAFF_ID": id,
        "STAFF_PHONE": phone,
        "ROUTE": route,
        "REGION_ID": regionId,
        "STATUS": inspectionData['STATUS'] ?? "Completed",
        "CREATED_AT": FieldValue.serverTimestamp(),
        "UPDATED_AT": FieldValue.serverTimestamp(),
      });

      return true;
    } catch (e) {
      debugPrint("Error submitting vehicle inspection: $e");
      rethrow;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  /// Submits DriverInspectionModel to DAILY_ROUTE_INSPECTION and updates STAFF_DETAILS.
  Future<bool> submitInspectionModel(DriverInspectionModel model) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      final docId = model.id.isNotEmpty
          ? model.id
          : DateTime.now().millisecondsSinceEpoch.toString();

      await _firestore
          .collection('DAILY_ROUTE_INSPECTION')
          .doc(docId)
          .set(model.toMap());

      if (model.staffId.isNotEmpty) {
        final uaeDate = model.inspectionDate ??
            DateFormat('dd/MM/yyyy').format(
              DateTime.now().toUtc().add(const Duration(hours: 4)),
            );
        await _firestore
            .collection('STAFF_DETAILS')
            .doc(model.staffId)
            .update({
          'VEHICLE_INSPECTION': true,
          'INSPECTION_DATE': uaeDate,
        });
      }

      return true;
    } catch (e) {
      debugPrint("Error submitting DriverInspectionModel: $e");
      rethrow;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
 

  /// Navigate to Driver Home Screen.
  Future<void> navigateToHome(BuildContext context) async {
    if (!context.mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final phone = prefs.getString('commonPhoneNumber') ??
        prefs.getString('phoneNumber') ??
        '';
    final role = (prefs.getString('job_role') ?? '').trim().toLowerCase();

    if (phone.isNotEmpty && context.mounted) {
      try {
        if (role == 'salesman') {
          final salesManPro =
              Provider.of<AuthProviderForSalesMan>(context, listen: false);
          await salesManPro.userAuthorizedForSalesMan(phone, context);
          return;
        } else {
          final driverAuthPro =
              Provider.of<AuthProviderForDriver>(context, listen: false);
          await driverAuthPro.userAuthorizedForDriver(phone, 'DRIVER', context);
          return;
        }
      } catch (e) {
        debugPrint("navigateToHome authorization error: $e");
      }
    }

    if (!context.mounted) return;

    final driverId = prefs.getString('userId') ?? '';
    final driverName = prefs.getString('userName') ?? '';
    final driverPhone = prefs.getString('phoneNumber') ?? phone;
    final driverRouteNumber = prefs.getString('route') ?? '';
    final driverRegionId = prefs.getString('regionId') ?? '';
    final driverRegion = prefs.getString('region') ?? '';
    final staffDesignation = prefs.getString('job_role') ?? 'Driver';
    final userRouteId = prefs.getString('driverrouteId') ??
        prefs.getString('routeId') ??
        '';

    pushAndRemoveUntil(
      NavBarScreen_Driver(
        userName: driverName,
        userId: driverId,
        userPhone: driverPhone,
        userRouteNumber: driverRouteNumber,
        userRegionId: driverRegionId,
        userRegion: driverRegion,
        userDesignation: staffDesignation,
        userRouteId: userRouteId,
      ),
      context,
    );
  }

  /// Navigate to Driver Inspection Screen.
  void navigateToInspection(BuildContext context, [Widget? screen]) {
    if (!context.mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => screen ?? const DriverInspectionScreen(),
      ),
    );
  }
}

/// Standalone helper functions.

Future<void> checkVehicleInspection({
  required BuildContext context,
  required String staffId,
}) async {
  try {
    final provider = Provider.of<DriverInspectionProvider>(
      context,
      listen: false,
    );

    await provider.checkVehicleInspection(
      context: context,
      staffId: staffId,
    );
  } catch (_) {
    if (!context.mounted) return;
    await DriverInspectionProvider().checkVehicleInspection(
      context: context,
      staffId: staffId,
    );
  }
}

Future<void> navigateToHome(BuildContext context) async {
  await DriverInspectionProvider().navigateToHome(context);
}

void navigateToInspection(BuildContext context, [Widget? screen]) {
  DriverInspectionProvider().navigateToInspection(context, screen);
}



bool isDateTodayUae(dynamic rawDate) {
  return DriverInspectionProvider.isDateTodayUae(rawDate);
}
