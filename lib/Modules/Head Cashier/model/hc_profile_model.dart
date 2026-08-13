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
    if (cleanName.isEmpty) return 'Head Cashier';
    return cleanName;
  }

  factory HCProfileModel.fromMap(Map<String, dynamic> map) {
    final image = map['STAFF_IMAGE']?.toString();
    final fName = map['FIRST_NAME']?.toString().trim() ?? '';
    final staffName = map['STAFF_NAME']?.toString().trim() ?? '';
    final name = staffName.isNotEmpty ? staffName : fName;
    final resolvedFirstName = fName.isNotEmpty ? fName : staffName;

    return HCProfileModel(
      fullName: name,
      firstName: resolvedFirstName,
      empId: map['STAFF_EMPLOYEE_ID']?.toString().isNotEmpty == true
          ? map['STAFF_EMPLOYEE_ID'].toString()
          : 'N/A',
      loginNumber: map['STAFF_PHONE_NUMBER']?.toString().isNotEmpty == true
          ? map['STAFF_PHONE_NUMBER'].toString()
          : 'N/A',
      designation: map['STAFF_JOB_ROLE']?.toString().isNotEmpty == true
          ? map['STAFF_JOB_ROLE'].toString()
          : 'Head Cashier',
      region: map['STAFF_REGION']?.toString().isNotEmpty == true
          ? map['STAFF_REGION'].toString()
          : 'N/A',
      imageStr: image,
    );
  }

  factory HCProfileModel.fromStaffDetailsClass(StaffDetailsClass staff) {
    return HCProfileModel(
      fullName: staff.staffName,
      firstName: staff.staffName.trim(),
      empId: staff.staffEmployeeId.isNotEmpty ? staff.staffEmployeeId : 'N/A',
      loginNumber:
          staff.staffPhoneNumber.isNotEmpty ? staff.staffPhoneNumber : 'N/A',
      designation:
          staff.staffJobRole.isNotEmpty ? staff.staffJobRole : 'Head Cashier',
      region: staff.staffRegion.isNotEmpty ? staff.staffRegion : 'N/A',
      imageStr: staff.staffImage,
    );
  }
}
