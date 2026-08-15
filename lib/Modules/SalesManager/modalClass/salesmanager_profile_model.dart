class SalesManagerProfileModel {
  final String fullName;
  final String firstName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String? imageStr;

  SalesManagerProfileModel({
    required this.fullName,
    this.firstName = '',
    required this.empId,
    required this.loginNumber,
    required this.designation,
    required this.region,
    this.imageStr,
  });

  factory SalesManagerProfileModel.fromMap(Map<String, dynamic> map) {
    final image = map['STAFF_IMAGE']?.toString();

    return SalesManagerProfileModel(
      firstName: map['FIRST_NAME']?.toString() ?? "",
      fullName: map['STAFF_NAME']?.toString() ?? "",
      empId: map['STAFF_EMPLOYEE_ID']?.toString() ?? "",
      loginNumber: map['STAFF_PHONE_NUMBER']?.toString() ?? "",
      designation: map['STAFF_JOB_ROLE']?.toString() ?? "",
      region: map['STAFF_REGION']?.toString() ?? "",
      imageStr: image,
    );
  }
}
