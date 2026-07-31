import 'package:cloud_firestore/cloud_firestore.dart';

class BuildingNewModel {
  final String id;
  final String buildingNumber;
  final String buildingName;
  final String routeNumber;
  final String? section;

  BuildingNewModel({
    required this.id,
    required this.buildingNumber,
    required this.buildingName,
    required this.routeNumber,
    this.section,
  });

  factory BuildingNewModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BuildingNewModel(
      id: doc.id,
      buildingNumber: data['BUILDING_NUMBER'] ?? '',
      buildingName: data['BUILDING_NAME'] ?? '',
      routeNumber: data['ROUTE_NUMBER'] ?? '',
      section: data['SECTION'] ?? '',
    );
  }
}
