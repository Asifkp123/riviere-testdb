import 'package:cloud_firestore/cloud_firestore.dart';

class SalesmanProfileModel {
  final String fullName;
  final String firstName;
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

  String get displayName {
    if (firstName.trim().isNotEmpty) return firstName.trim();
    final cleanName = fullName.trim();
    if (cleanName.isEmpty) return 'Salesman';
    return cleanName;
  }

  SalesmanProfileModel({
    required this.fullName,
    this.firstName = '',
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
    final image = map['STAFF_IMAGE']?.toString();
    final fName = map['FIRST_NAME']?.toString().trim() ?? '';
    final staffName = map['STAFF_NAME']?.toString().trim() ?? '';
    final name = staffName.isNotEmpty ? staffName : fName;
    final resolvedFirstName = fName.isNotEmpty ? fName : staffName;

    return SalesmanProfileModel(
      fullName: name.isNotEmpty ? name : 'Salesman',
      firstName: resolvedFirstName,
      empId: map['STAFF_EMPLOYEE_ID'] ?? 'N/A',
      loginNumber: map['STAFF_PHONE_NUMBER'] ?? 'N/A',
      designation: map['STAFF_JOB_ROLE'] ?? 'Salesman',
      region: map['STAFF_REGION'] ?? 'N/A',
      section: map['SECTION'] ?? 'N/A',
      routes: List<String>.from(map['STAFF_ROUTE'] ?? []),
      imageStr: image,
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
