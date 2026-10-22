import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

class BMProfileModel {
  final String fullName;
  final String firstName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final List<String> regions;
  final String? imageStr;

  BMProfileModel({
    required this.fullName,
    this.firstName = '',
    required this.empId,
    required this.loginNumber,
    required this.designation,
    required this.region,
    this.regions = const [],
    this.imageStr,
  });

  String get displayName {
    if (firstName.trim().isNotEmpty) return firstName.trim();
    final cleanName = fullName.trim();
    if (cleanName.isEmpty) return '';
    return cleanName;
  }

  factory BMProfileModel.fromMap(Map<String, dynamic> map) {
    String parsedRegion = "";
    List<String> parsedRegionsList = [];
    if (map['STAFF_REGION'] is List) {
      parsedRegionsList = (map['STAFF_REGION'] as List)
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .toList();
      parsedRegion = parsedRegionsList.join(', ');
    } else if (map['STAFF_REGION'] != null) {
      parsedRegion = map['STAFF_REGION'].toString().trim();
      parsedRegionsList = parsedRegion.isNotEmpty ? [parsedRegion] : [];
    }

    return BMProfileModel(
      fullName: map['STAFF_NAME']?.toString() ?? "",
      firstName: map['FIRST_NAME']?.toString() ?? "",
      empId: map['STAFF_EMPLOYEE_ID']?.toString() ?? "",
      loginNumber: map['STAFF_PHONE_NUMBER']?.toString() ?? "",
      designation: map['STAFF_JOB_ROLE']?.toString() ?? "",
      region: parsedRegion.isNotEmpty ? parsedRegion : "N/A",
      regions: parsedRegionsList,
      imageStr: map['STAFF_IMAGE']?.toString(),
    );
  }

  factory BMProfileModel.fromStaffDetailsClass(StaffDetailsClass staff) {
    return BMProfileModel(
      fullName: staff.staffName,
      firstName: staff.staffName.trim(),
      empId: staff.staffEmployeeId.isNotEmpty ? staff.staffEmployeeId : 'N/A',
      loginNumber:
          staff.staffPhoneNumber.isNotEmpty ? staff.staffPhoneNumber : 'N/A',
      designation:
          staff.staffJobRole.isNotEmpty ? staff.staffJobRole : 'Branch Manager',
      region: staff.staffRegion.isNotEmpty ? staff.staffRegion : 'N/A',
      regions: staff.staffRegion.isNotEmpty ? [staff.staffRegion] : [],
      imageStr: staff.staffImage,
    );
  }
}
