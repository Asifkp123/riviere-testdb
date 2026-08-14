class CCManagerProfileModel {
  final String fullName;
  final String firstName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String customerCareType;
  final String? imageStr;

  CCManagerProfileModel({
    required this.fullName,
    this.firstName = '',
    required this.empId,
    required this.loginNumber,
    required this.designation,
    required this.region,
    required this.customerCareType,
    this.imageStr,
  });

  String get displayName {
    if (firstName.trim().isNotEmpty) return firstName.trim();
    final cleanName = fullName.trim();
    if (cleanName.isEmpty) return 'Customer Care Manager';
    return cleanName;
  }

  factory CCManagerProfileModel.fromMap(Map<String, dynamic> map) {
    return CCManagerProfileModel(
      fullName: map['STAFF_NAME']?.toString() ?? "",
      firstName: map['FIRST_NAME']?.toString() ?? "",
      empId: map['STAFF_EMPLOYEE_ID']?.toString() ?? "",
      loginNumber: map['STAFF_PHONE_NUMBER']?.toString() ?? "",
      designation: map['STAFF_JOB_ROLE']?.toString() ?? "",
      region: map['STAFF_REGION']?.toString() ?? "",
      customerCareType: map['CUSTOMER_CARE_TYPE']?.toString() ?? "N/A",
      imageStr: map['STAFF_IMAGE']?.toString(),
    );
  }
}
