class StaffModel {
  final String staffId;
  final String staffName;
  final String staffJobRole;
  final String staffJobRoleId;
  final String staffPhoneNumber;
  final String staffRegionId;
  final String staffRegion;
  final List<String>? staffRoute;
  final List<String>? staffRouteId;

  StaffModel({
    required this.staffId,
    required this.staffName,
    required this.staffJobRole,
    required this.staffJobRoleId,
    required this.staffPhoneNumber,
    required this.staffRegionId,
    required this.staffRegion,
    this.staffRoute,
    this.staffRouteId,
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    return StaffModel(
      staffId: json['STAFF_ID'] ?? '',
      staffName: json['STAFF_NAME'] ?? '',
      staffJobRole: json['STAFF_JOB_ROLE'] ?? '',
      staffJobRoleId: json['STAFF_JOB_ROLE_ID'] ?? '',
      staffPhoneNumber: json['STAFF_PHONE_NUMBER'] ?? '',
      staffRegionId: json['STAFF_REGION_ID'] ?? '',
      staffRegion: json['STAFF_REGION'] ?? '',
      staffRoute: json['STAFF_ROUTE'] != null
          ? List<String>.from(json['STAFF_ROUTE'])
          : null,
      staffRouteId: json['STAFF_ROUTE_ID'] != null
          ? List<String>.from(json['STAFF_ROUTE_ID'])
          : null,
    );
  }
}
