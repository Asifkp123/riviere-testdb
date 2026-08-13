import 'package:cloud_firestore/cloud_firestore.dart';

class SalesmanProfileModel {
  final String fullName;
  final String empId;
  final String loginNumber;
  final String designation;
  final String region;
  final String section;
  final List<String> routes;
  final String? imageStr;
  final String? staffId;
  final String? regionId;
  final String? status;

  String get displayName => fullName;

  SalesmanProfileModel({
    required this.fullName,
    required this.empId,
    required this.loginNumber,
    required this.designation,
    required this.region,
    required this.section,
    required this.routes,
    this.imageStr,
    this.staffId,
    this.regionId,
    this.status,
  });

  factory SalesmanProfileModel.fromMap(Map<String, dynamic> map) {
    return SalesmanProfileModel(
      fullName: map['STAFF_NAME'] ?? 'Salesman',
      empId: map['STAFF_EMPLOYEE_ID'] ?? 'N/A',
      loginNumber: map['STAFF_PHONE_NUMBER'] ?? 'N/A',
      designation: map['STAFF_JOB_ROLE'] ?? 'Salesman',
      region: map['STAFF_REGION'] ?? 'N/A',
      section: map['SECTION'] ?? 'N/A',
      routes: List<String>.from(map['STAFF_ROUTE'] ?? []),
      imageStr: map['STAFF_IMAGE'],
      staffId: map['STAFF_ID'],
      regionId: map['STAFF_REGION_ID'],
      status: map['STATUS'],
    );
  }

  // Firestore factory
  factory SalesmanProfileModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};

    return SalesmanProfileModel.fromMap({
      ...data,
      'STAFF_ID': data['STAFF_ID'] ?? doc.id,
    });
  }
}
