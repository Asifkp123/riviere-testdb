import 'dart:convert';

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/authProviderForServiceTechnician.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';

class ServiceTechnicianProvider with ChangeNotifier {
  List<StaffDetailsClass> loginServiceTechnicianList = [];
  StaffDetailsClass? currentStaffDetails;
  Map<String, List<StaffDetailsClass>> regionServiceTechnician = {};

  List<String> getStringList(dynamic value) {
    if (value == null) {
      return [];
    } else if (value is List) {
      return value.map((item) => item.toString()).toList();
    } else if (value is String) {

      return value.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
      return [value];
    } else if (value is Iterable) {
      return List<String>.from(value);
    }
    return [];
  }
  Future<void> getAllServiceTechnicianDetails() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllServiceTechnicianDetails',
    );
    try {
      final operatorsSnapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where('STAFF_JOB_ROLE', isEqualTo: 'Service Technician')
          .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
          .get();

      session.trackRead("STAFF_DETAILS",
          "STAFF_JOB_ROLE=Service Technician,ACTIVE_CUSTOMER=YES", operatorsSnapshot.docs.length);

      loginServiceTechnicianList = [];
      Set<String> regions = {};

      for (var doc in operatorsSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
        }
// In SalesManagerMainProvider
        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
        StaffDetailsClass driver = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
          data['SECTION'] ??'',
          data['TRANSFER_TO_ROUTE_ID'] ??'',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data["STAFF_LATITUDE"]?.toString() ?? '',
          data["STAFF_LONGITUDE"]?.toString() ?? '',
          getStringList(data['STAFF_ROUTE']),
          getStringList(data['STAFF_ROUTE_ID']),
          data['ACTIVE_CUSTOMER'] ?? 'NO',
          data['VACATION_STATUS'] ?? '',
          addedDate, vacationFrom,
          vacationTo,
          (data['CREDIT_LIMIT'] ?? 0).toDouble(),
        );
        loginServiceTechnicianList.add(driver);

        if (driver.staffRegion.isNotEmpty) {
          regions.add(driver.staffRegion);
        }
      }


      for (String region in regions) {
        final salesExecSnapshot = await FirebaseFirestore.instance
            .collection("STAFF_DETAILS")
            .where('STAFF_JOB_ROLE', isEqualTo: 'Service Technician')
            .where('STAFF_REGION', isEqualTo: region)
            .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
            .get();

        session.trackRead("STAFF_DETAILS",
            "STAFF_JOB_ROLE=Service Technician,STAFF_REGION=$region,ACTIVE_CUSTOMER=YES", salesExecSnapshot.docs.length);

        print(
            "Found ${salesExecSnapshot.docs.length} executives for region $region");

        List<StaffDetailsClass> salesExecs = [];

        for (var doc in salesExecSnapshot.docs) {
          Map<String, dynamic> data = doc.data();
          String addedDate = '';
          if (data['ADDED_TIME'] != null) {
            if (data['ADDED_TIME'] is Timestamp) {
              addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
            } else if (data['ADDED_TIME'] is String) {
              addedDate = data['ADDED_TIME'];
            }
          }
          String vacationFrom = '';
          String vacationTo = '';

          if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
          }

          if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
          }

// In SalesManagerMainProvider
          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
          salesExecs.add(StaffDetailsClass(
            data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
            data['SECTION'] ??'',
            data['TRANSFER_TO_ROUTE_ID'] ??'',
            data['STAFF_JOB_ROLE'] ?? '',
            data['STAFF_ID'] ?? '',
            data['STAFF_REGION'] ?? '',
            data['STAFF_REGION_ID'] ?? '',
            data['STAFF_EMPLOYEE_ID'] ?? '',
            data['STAFF_EMIRATES_ID'] ?? '',
            data['STAFF_NAME'] ?? '',
            data['STAFF_IMAGE'] ?? '',
            data['STAFF_PHONE_NUMBER'] ?? '',
            data['STAFF_WHATSAPP_NUMBER'] ?? '',
            data['STAFF_LATITUDE']?.toString() ?? '',
            data['STAFF_LONGITUDE']?.toString() ?? '',
            getStringList(data['STAFF_ROUTE']),
            getStringList(data['STAFF_ROUTE_ID']),
            data['ACTIVE_CUSTOMER'] ?? 'NO',
            data['VACATION_STATUS'] ?? '',
            addedDate, vacationFrom,
            vacationTo,
            (data['CREDIT_LIMIT'] ?? 0).toDouble(),
          ));
        }


        regionServiceTechnician[region] = salesExecs;
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching staff details: $e");
    } finally {
      session.end();
    }
  }
  Future<bool> checkServiceTechnicianLogin(
      BuildContext context, String phoneNumber) async {
    final authValue =
    Provider.of<AuthProviderForServiceTechnician>(context, listen: false);
    String enteredPhoneNumber = phoneNumber;

    try {
      if (loginServiceTechnicianList.isEmpty) {
        await getAllServiceTechnicianDetails();
      }

      bool isExists = false;

      for (StaffDetailsClass staff in loginServiceTechnicianList) {
        if (staff.staffPhoneNumber == enteredPhoneNumber &&
            staff.staffJobRole == "Service Technician") {
          currentStaffDetails = staff;
          isExists = true;
          notifyListeners();

          final prefs = await SharedPreferences.getInstance();
          prefs.setString('staffName', staff.staffName);
          prefs.setString('staffPhoneNumber', staff.staffPhoneNumber);
          prefs.setString('staffRegion', staff.staffRegion);
          prefs.setString('staffRegionId', staff.staffRegionId);
          prefs.setString('staffJobRole', staff.staffJobRole);
          prefs.setString('staffId', staff.staffId);
          prefs.setString('staffRoutes', jsonEncode(staff.staffRoute));
          prefs.setString('staffRouteIds', jsonEncode(staff.staffRouteId));

          if (staff.staffRoute != null && staff.staffRoute.isNotEmpty) {
            // prefs.setString('staffRoutes', jsonEncode(staff.staffRoute));
          }
          if (staff.staffRouteId != null && staff.staffRouteId.isNotEmpty) {
            // prefs.setString('staffRouteIds', jsonEncode(staff.staffRouteId));
          }

          break;
        }
      }

      if (isExists) {

        return true;
      } else {
        // print("Driver not found with phone number: $enteredPhoneNumber");
        return false;
      }
    } catch (e) {
      print("Error checking service technician: $e");
      return false;
    }
  }
}
