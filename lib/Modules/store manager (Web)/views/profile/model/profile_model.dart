import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

class StoreManagerProfileModel {
  final String fullName;
  final String firstName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String? imageStr;

  StoreManagerProfileModel({
    required this.fullName,
    this.firstName = '',
    required this.empId,
    required this.loginNumber,
    required this.designation,
    required this.region,
    this.imageStr,
  });



  factory StoreManagerProfileModel.fromMap(Map<String, dynamic> map) {
    

    return StoreManagerProfileModel(
      fullName: map['STAFF_NAME'] ?? "",
      firstName: map['FIRST_NAME'] ?? "",
      empId: map['STAFF_EMPLOYEE_ID'] ?? "",
      loginNumber: map['STAFF_PHONE_NUMBER'] ?? "",
      designation: map['STAFF_JOB_ROLE'] ?? "",
      region: map['STAFF_REGION'] ?? "",
      imageStr: map['STAFF_IMAGE']?.toString(),
    );
  }

  factory StoreManagerProfileModel.fromStaffDetailsClass(
      StaffDetailsClass staff) {
    return StoreManagerProfileModel(
      fullName: staff.staffName,
      firstName: staff.staffName.trim(),
      empId: staff.staffEmployeeId.isNotEmpty ? staff.staffEmployeeId : 'N/A',
      loginNumber:
          staff.staffPhoneNumber.isNotEmpty ? staff.staffPhoneNumber : 'N/A',
      designation:
          staff.staffJobRole.isNotEmpty ? staff.staffJobRole : 'Store Manager',
      region: staff.staffRegion.isNotEmpty ? staff.staffRegion : 'N/A',
      imageStr: staff.staffImage,
    );
  }
}
