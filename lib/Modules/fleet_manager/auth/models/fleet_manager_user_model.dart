import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';

class FleetManagerModel {
  final String staffId;
  final String firstName;
  final String lastName;
  final String staffName;
  final String staffNameLowercase;
  final String staffEmployeeId;
  final String staffPhoneNumber;
  final String staffWhatsappNumber;
  final String staffJobRole;
  final String staffJobRoleId;
  final String staffEmiratesId;
  final String staffImage;
  final String staffImageBase64;
  final String staffUserName;
  final String addedBy;
  final String status;
  final String spareStaffStatus;

  final bool activeCustomer;
  final bool isDeactivated;
  final bool isSpareStaff;

  final int creditLimit;

  final DateTime? addedTime;
  final DateTime? updatedTime;

  final List<String> staffRegion;
  final List<String> staffRegionId;
  final List<String> staffRegionUppercase;
  final List<String> staffRoute;
  final List<String> staffRouteId;
  final List<String> staffRouteLowercase;

  FleetManagerModel({
    required this.staffId,
    required this.firstName,
    required this.lastName,
    required this.staffName,
    required this.staffNameLowercase,
    required this.staffEmployeeId,
    required this.staffPhoneNumber,
    required this.staffWhatsappNumber,
    required this.staffJobRole,
    required this.staffJobRoleId,
    required this.staffEmiratesId,
    required this.staffImage,
    required this.staffImageBase64,
    required this.staffUserName,
    required this.addedBy,
    required this.status,
    required this.spareStaffStatus,
    required this.activeCustomer,
    required this.isDeactivated,
    required this.isSpareStaff,
    required this.creditLimit,
    required this.addedTime,
    required this.updatedTime,
    required this.staffRegion,
    required this.staffRegionId,
    required this.staffRegionUppercase,
    required this.staffRoute,
    required this.staffRouteId,
    required this.staffRouteLowercase,
  });

  // Backward compatibility getters
  String get empId => staffEmployeeId;
  String get staffPhone => staffPhoneNumber;
  String get designation => staffJobRole;
  List<String> get regions => staffRegion;
  List<String> get regionIds => staffRegionId;

  String get initials {
    if (staffName.trim().isEmpty) return "FM";
    final parts = staffName.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.substring(0, min(2, parts.first.length)).toUpperCase();
    }
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  static List<String> _safeList(dynamic value) {
    if (value is List) {
      return value.map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toList();
    } else if (value != null && value.toString().trim().isNotEmpty) {
      return value.toString().split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    }
    return [];
  }

  // Firebase to Model
  factory FleetManagerModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return FleetManagerModel(
      staffId: map['STAFF_ID']?.toString() ?? '',
      firstName: map['FIRST_NAME']?.toString() ?? '',
      lastName: map['LAST_NAME']?.toString() ?? '',
      staffName: map['STAFF_NAME']?.toString() ?? '',
      staffNameLowercase:
          map['STAFF_NAME_LOWERCASE']?.toString() ?? '',
      staffEmployeeId:
          map['STAFF_EMPLOYEE_ID']?.toString() ?? '',
      staffPhoneNumber:
          map['STAFF_PHONE_NUMBER']?.toString() ?? '',
      staffWhatsappNumber:
          map['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
      staffJobRole:
          map['STAFF_JOB_ROLE']?.toString() ?? '',
      staffJobRoleId:
          map['STAFF_JOB_ROLE_ID']?.toString() ?? '',
      staffEmiratesId:
          map['STAFF_EMIRATES_ID']?.toString() ?? '',
      staffImage: map['STAFF_IMAGE']?.toString() ?? '',
      staffImageBase64:
          map['STAFF_IMAGE_BASE64']?.toString() ?? '',
      staffUserName:
          map['STAFF_USER_NAME']?.toString() ?? '',
      addedBy: map['ADDED_BY']?.toString() ?? '',
      status: map['STATUS']?.toString() ?? '',
      spareStaffStatus:
          map['SPARE_STAFF_STATUS']?.toString() ?? '',

      activeCustomer: map['ACTIVE_CUSTOMER'] == 'YES',
      isDeactivated: map['IS_DEACTIVATED'] == true || map['isDeactivated'] == true,
      isSpareStaff: map['IS_SPARE_STAFF'] == true,

      creditLimit: (map['CREDIT_LIMIT'] as num?)?.toInt() ?? 0,

      addedTime: (map['ADDED_TIME'] is Timestamp)
          ? (map['ADDED_TIME'] as Timestamp).toDate()
          : null,
      updatedTime: (map['UPDATED_TIME'] is Timestamp)
          ? (map['UPDATED_TIME'] as Timestamp).toDate()
          : null,

      staffRegion: _safeList(map['STAFF_REGION']),
      staffRegionId: _safeList(map['STAFF_REGION_ID']),
      staffRegionUppercase: _safeList(map['STAFF_REGION_UPPERCASE']),
      staffRoute: _safeList(map['STAFF_ROUTE']),
      staffRouteId: _safeList(map['STAFF_ROUTE_ID']),
      staffRouteLowercase: _safeList(map['STAFF_ROUTE_LOWERCASE']),
    );
  }

  // Model to Firebase
  Map<String, dynamic> toMap() {
    return {
      'STAFF_ID': staffId,
      'FIRST_NAME': firstName,
      'LAST_NAME': lastName,
      'STAFF_NAME': staffName,
      'STAFF_NAME_LOWERCASE': staffNameLowercase,
      'STAFF_EMPLOYEE_ID': staffEmployeeId,
      'STAFF_PHONE_NUMBER': staffPhoneNumber,
      'STAFF_WHATSAPP_NUMBER': staffWhatsappNumber,
      'STAFF_JOB_ROLE': staffJobRole,
      'STAFF_JOB_ROLE_ID': staffJobRoleId,
      'STAFF_EMIRATES_ID': staffEmiratesId,
      'STAFF_IMAGE': staffImage,
      'STAFF_IMAGE_BASE64': staffImageBase64,
      'STAFF_USER_NAME': staffUserName,
      'ADDED_BY': addedBy,
      'STATUS': status,
      'SPARE_STAFF_STATUS': spareStaffStatus,
      'ACTIVE_CUSTOMER': activeCustomer ? 'YES' : 'NO',
      'IS_DEACTIVATED': isDeactivated,
      'IS_SPARE_STAFF': isSpareStaff,
      'CREDIT_LIMIT': creditLimit,
      'ADDED_TIME': addedTime != null
          ? Timestamp.fromDate(addedTime!)
          : null,
      'UPDATED_TIME': updatedTime != null
          ? Timestamp.fromDate(updatedTime!)
          : null,
      'STAFF_REGION': staffRegion,
      'STAFF_REGION_ID': staffRegionId,
      'STAFF_REGION_UPPERCASE': staffRegionUppercase,
      'STAFF_ROUTE': staffRoute,
      'STAFF_ROUTE_ID': staffRouteId,
      'STAFF_ROUTE_LOWERCASE': staffRouteLowercase,
    };
  }
}

/// Compatibility typedefs
typedef FleetManagerUserModel = FleetManagerModel;
typedef FleetManagerDetails = FleetManagerModel;
