import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

class CashierProfileModel {
  final String fullName;
  final String firstName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String? imageStr;

  CashierProfileModel({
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
    if (cleanName.isEmpty) return 'Cashier';
    return cleanName;
  }

  factory CashierProfileModel.fromMap(Map<String, dynamic> map) {
    return CashierProfileModel(
      fullName: (map['STAFF_NAME'] ?? "").toString(),
      firstName: (map['FIRST_NAME'] ?? "").toString(),
      empId: (map['STAFF_EMPLOYEE_ID'] ?? "").toString(),
      loginNumber: (map['STAFF_PHONE_NUMBER'] ?? "").toString(),
      designation: (map['STAFF_JOB_ROLE'] ?? "").toString(),
      region: (map['STAFF_REGION'] ?? "").toString(),
      imageStr: map['STAFF_IMAGE']?.toString(),
    );
  }

  factory CashierProfileModel.fromStaffDetailsClass(StaffDetailsClass staff) {
    return CashierProfileModel(
      fullName: staff.staffName,
      firstName: staff.staffName.trim(),
      empId: staff.staffEmployeeId.isNotEmpty ? staff.staffEmployeeId : 'N/A',
      loginNumber:
          staff.staffPhoneNumber.isNotEmpty ? staff.staffPhoneNumber : 'N/A',
      designation:
          staff.staffJobRole.isNotEmpty ? staff.staffJobRole : 'Cashier',
      region: staff.staffRegion.isNotEmpty ? staff.staffRegion : 'N/A',
      imageStr: staff.staffImage,
    );
  }
}
