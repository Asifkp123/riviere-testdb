import 'package:cloud_firestore/cloud_firestore.dart';

class StaffMember {
  final String name;
  final String phone;
  final String role;

  StaffMember({
    required this.name,
    required this.phone,
    required this.role,
  });
}
class ProductSummary {
  final String name;
  final int loaded;
  final int unloaded;

  ProductSummary({required this.name, required this.loaded, required this.unloaded});
}


class RouteModel {
  final String addedBy;
  final DateTime addedDate;
  final String regionId;
  final String regionName;
  final String routeId;
  final String routeName;
  final String routeNo;

  RouteModel({
    required this.addedBy,
    required this.addedDate,
    required this.regionId,
    required this.regionName,
    required this.routeId,
    required this.routeName,
    required this.routeNo,
  });


  factory RouteModel.fromFirestore(Map<String, dynamic> data) {
    DateTime parseDate(dynamic d) {
      if (d is Timestamp) return d.toDate();
      if (d is DateTime) return d;
      return DateTime.now();
    }

    return RouteModel(
      addedBy: data['ADDED_BY'] ?? '',
      addedDate: parseDate(data['ADDED_DATE']),
      regionId: data['REGION_ID'] ?? '',
      regionName: data['REGION_NAME'] ?? '',
      routeId: data['ROUTE_ID'] ?? '',
      routeName: data['ROUTE_NAME'] ?? '',
      routeNo: data['ROUTE_NO'] ?? '',
    );
  }
}
