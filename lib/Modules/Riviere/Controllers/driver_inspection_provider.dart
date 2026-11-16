
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Views/driver_inspection_screen.dart';

class DriverInspectionProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool _isChecking = false;
  bool get isChecking => _isChecking;

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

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
  /// Driver / Salesman:
  /// VEHICLE_INSPECTION == true
  /// AND INSPECTION_DATE == today's UAE date
  /// -> Home Screen
  ///
  /// Otherwise -> Inspection Screen.
  Future<void> checkVehicleInspection({
    required BuildContext context,
    required String staffId,
  }) async {
    _isChecking = true;
    notifyListeners();

    try {
      final staffDoc =
          await _firestore.collection('STAFF_DETAILS').doc(staffId).get();

      if (!staffDoc.exists) {
        throw Exception('Staff document not found');
      }

      final data = staffDoc.data();

      if (data == null) {
        throw Exception('Staff data is empty');
      }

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
        navigateToHome(context);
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

      // Fail safely: do not bypass inspection.
      if (context.mounted) {
        navigateToInspection(context);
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
      final todayStr = getTodayUaeDate();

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

      if (id.isNotEmpty) {
        await _firestore.collection("STAFF_DETAILS").doc(id).update({
          "VEHICLE_INSPECTION": true,
          "INSPECTION_DATE": Timestamp.now(),
          "LAST_INSPECTION_DATE": todayStr,
        });
      }

      await _firestore.collection("DAILY_VEHICLE_INSPECTIONS").add({
        ...inspectionData,
        "driverId": id,
        "driverPhone": phone,
        "driverRouteNumber": route,
        "driverRegionId": regionId,
        "createdAt": FieldValue.serverTimestamp(),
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
 

  /// Navigate to Driver Home Screen.
  void navigateToHome(BuildContext context) {
    if (!context.mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const DriverHomeScreen(),
      ),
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

void navigateToHome(BuildContext context) {
  DriverInspectionProvider().navigateToHome(context);
}

void navigateToInspection(BuildContext context, [Widget? screen]) {
  DriverInspectionProvider().navigateToInspection(context, screen);
}



bool isDateTodayUae(dynamic rawDate) {
  return DriverInspectionProvider.isDateTodayUae(rawDate);
}
