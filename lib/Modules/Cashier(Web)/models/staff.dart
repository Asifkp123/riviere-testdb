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
    String parseString(dynamic v) {
      if (v == null) return '';
      if (v is List) return v.isNotEmpty ? v.first.toString() : '';
      return v.toString();
    }

    List<String>? parseList(dynamic v) {
      if (v == null) return null;
      if (v is List) return v.map((e) => e.toString()).toList();
      if (v is String && v.isNotEmpty) return [v];
      return null;
    }

    return StaffModel(
      staffId: parseString(json['STAFF_ID'] ?? json['id']),
      staffName: parseString(json['STAFF_NAME'] ?? json['name']),
      staffJobRole: parseString(json['STAFF_JOB_ROLE'] ?? json['role']),
      staffJobRoleId: parseString(json['STAFF_JOB_ROLE_ID']),
      staffPhoneNumber: parseString(json['STAFF_PHONE_NUMBER'] ?? json['phone']),
      staffRegionId: parseString(json['STAFF_REGION_ID'] ?? json['regionId']),
      staffRegion: parseString(json['STAFF_REGION'] ?? json['region']),
      staffRoute: parseList(json['STAFF_ROUTE']),
      staffRouteId: parseList(json['STAFF_ROUTE_ID']),
    );
  }
}
