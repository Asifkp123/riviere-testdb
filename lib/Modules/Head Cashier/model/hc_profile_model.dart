import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

class HCProfileModel {
  final String fullName;
  final String firstName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String? imageStr;

  HCProfileModel({
    required this.fullName,
    this.firstName = '',
    required this.empId,
    required this.loginNumber,
    required this.designation,
    required this.region,
    this.imageStr,
  });

  String get displayName {
    if (firstName.trim().isNotEmpty) return firstName.trim();
    final cleanName = fullName.trim();
    if (cleanName.isEmpty) return '';
    return cleanName;
  }

  factory HCProfileModel.fromMap(Map<String, dynamic> map) {
    String regionStr = '';
    final rawRegion = map['STAFF_REGION'];
    if (rawRegion is List) {
      regionStr = rawRegion.map((e) => e.toString()).where((e) => e.isNotEmpty).join(', ');
    } else if (rawRegion != null) {
      regionStr = rawRegion.toString();
    }

    return HCProfileModel(
      fullName: (map['STAFF_NAME'] ?? "").toString(),
      firstName: (map['FIRST_NAME'] ?? "").toString(),
      empId: (map['STAFF_EMPLOYEE_ID'] ?? "").toString(),
      loginNumber: (map['STAFF_PHONE_NUMBER'] ?? "").toString(),
      designation: (map['STAFF_JOB_ROLE'] ?? "").toString(),
      region: regionStr,
      imageStr: map['STAFF_IMAGE']?.toString(),
    );
  }

  factory HCProfileModel.fromStaffDetailsClass(StaffDetailsClass staff) {
    return HCProfileModel(
      fullName: staff.staffName,
      firstName: staff.staffName.trim(),
      empId: staff.staffEmployeeId.isNotEmpty ? staff.staffEmployeeId : '',
      loginNumber:
          staff.staffPhoneNumber.isNotEmpty ? staff.staffPhoneNumber : '',
      designation:
          staff.staffJobRole.isNotEmpty ? staff.staffJobRole : '',
      region: staff.staffRegion.isNotEmpty ? staff.staffRegion : '',
      imageStr: staff.staffImage,
    );
  }
}
