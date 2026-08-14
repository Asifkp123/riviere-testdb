import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

class AdminProfileModel {
  final String fullName;
  final String firstName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String? imageStr;

  AdminProfileModel({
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

  factory AdminProfileModel.fromMap(Map<String, dynamic> map) {
    return AdminProfileModel(
      fullName: map['STAFF_NAME'] ?? "",
      firstName: map['FIRST_NAME'] ?? "",
      empId: map['STAFF_EMPLOYEE_ID'] ?? "",
      loginNumber: map['STAFF_PHONE_NUMBER'] ?? "",
      designation: map['STAFF_JOB_ROLE'] ?? "",
      region: map['STAFF_REGION'] ?? "",
      imageStr: map['STAFF_IMAGE']?.toString(),
    );
  }

  factory AdminProfileModel.fromStaffDetailsClass(StaffDetailsClass staff) {
    return AdminProfileModel(
      fullName: staff.staffName,
      firstName: staff.staffName.trim(),
      empId: staff.staffEmployeeId.isNotEmpty ? staff.staffEmployeeId : 'N/A',
      loginNumber:
          staff.staffPhoneNumber.isNotEmpty ? staff.staffPhoneNumber : 'N/A',
      designation:
          staff.staffJobRole.isNotEmpty ? staff.staffJobRole : 'Admin',
      region: staff.staffRegion.isNotEmpty ? staff.staffRegion : 'N/A',
      imageStr: staff.staffImage,
    );
  }
}
