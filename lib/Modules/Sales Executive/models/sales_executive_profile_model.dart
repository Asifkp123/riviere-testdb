class SalesExecutiveProfileModel {
  final String fullName;
  final String firstName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String? imageStr;
  final List<String> routes;

  SalesExecutiveProfileModel({
    required this.fullName,
    required this.firstName,
    required this.empId,
    required this.loginNumber,
    required this.designation,
    required this.region,
    this.imageStr,
    this.routes = const [],
  });

  factory SalesExecutiveProfileModel.fromMap(Map<String, dynamic> map) {
    List<String> parsedRoutes = [];

    final rawRoute = map['STAFF_ROUTE'];
    if (rawRoute is List) {
      parsedRoutes = rawRoute.map((e) => e.toString()).toList();
    } else if (rawRoute != null && rawRoute.toString().isNotEmpty) {
      parsedRoutes = [rawRoute.toString()];
    }

    return SalesExecutiveProfileModel(
      fullName: map['STAFF_NAME'] ?? "",
      firstName: map['FIRST_NAME'] ?? "",
      empId: map['STAFF_EMPLOYEE_ID'] ?? "",
      loginNumber: map['STAFF_PHONE_NUMBER'] ?? "",
      designation: map['STAFF_JOB_ROLE'] ?? "",
      region: map['STAFF_REGION'] ?? "",
      imageStr: map['STAFF_IMAGE']?.toString(),
      routes: parsedRoutes,
    );
  }
}
