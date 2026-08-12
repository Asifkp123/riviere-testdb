import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

class BMProfileModel {
  final String fullName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String? imageStr;

  BMProfileModel({
    required this.fullName,
    required this.empId,
    required this.loginNumber,
    required this.designation,
    required this.region,
    this.imageStr,
  });

  String get displayName {
    final cleanName = fullName.trim();
    if (cleanName.isEmpty) return 'Branch Manager';
    return cleanName.split(' ').first;
  }

  factory BMProfileModel.fromMap(Map<String, dynamic> map) {
    final image = (map['STAFF_IMAGE']?.toString().isNotEmpty == true)
        ? map['STAFF_IMAGE'].toString()
        : ((map['STAFF_IMAGE_BASE64']?.toString().isNotEmpty == true)
            ? map['STAFF_IMAGE_BASE64'].toString()
            : ((map['STAFF_PHOTO']?.toString().isNotEmpty == true)
                ? map['STAFF_PHOTO'].toString()
                : map['IMAGE']?.toString()));

    return BMProfileModel(
      fullName: map['STAFF_NAME']?.toString() ?? '',
      empId: map['STAFF_EMPLOYEE_ID']?.toString().isNotEmpty == true
          ? map['STAFF_EMPLOYEE_ID'].toString()
          : 'N/A',
      loginNumber: map['STAFF_PHONE_NUMBER']?.toString().isNotEmpty == true
          ? map['STAFF_PHONE_NUMBER'].toString()
          : 'N/A',
      designation: map['STAFF_JOB_ROLE']?.toString().isNotEmpty == true
          ? map['STAFF_JOB_ROLE'].toString()
          : 'Branch Manager',
      region: map['STAFF_REGION']?.toString().isNotEmpty == true
          ? map['STAFF_REGION'].toString()
          : 'N/A',
      imageStr: image,
    );
  }

  factory BMProfileModel.fromStaffDetailsClass(StaffDetailsClass staff) {
    return BMProfileModel(
      fullName: staff.staffName,
      empId: staff.staffEmployeeId.isNotEmpty ? staff.staffEmployeeId : 'N/A',
      loginNumber:
          staff.staffPhoneNumber.isNotEmpty ? staff.staffPhoneNumber : 'N/A',
      designation:
          staff.staffJobRole.isNotEmpty ? staff.staffJobRole : 'Branch Manager',
      region: staff.staffRegion.isNotEmpty ? staff.staffRegion : 'N/A',
      imageStr: staff.staffImage,
    );
  }
}
