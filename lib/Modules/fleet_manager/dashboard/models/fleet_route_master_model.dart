import 'package:cloud_firestore/cloud_firestore.dart';

/// Model representing a route record from the ROUTES collection in Firestore
class FleetRouteMasterModel {
  final String id;
  final String routeNo;
  final String routeName;
  final String regionName;
  final String regionId;
  final DateTime? addedDate;

  FleetRouteMasterModel({
    required this.id,
    required this.routeNo,
    this.routeName = '',
    required this.regionName,
    this.regionId = '',
    this.addedDate,
  });

  factory FleetRouteMasterModel.fromSnapshot(DocumentSnapshot doc) {
    final data = (doc.data() as Map<String, dynamic>?) ?? {};
    DateTime? addedDate;
    final rawDate = data['ADDED_DATE'];
    if (rawDate is Timestamp) {
      addedDate = rawDate.toDate();
    } else if (rawDate is DateTime) {
      addedDate = rawDate;
    }

    final rawRouteNo =
        (data['ROUTE_NO'] ?? data['ROUTE'] ?? data['ROUTE_NUMBER'] ?? '')
            .toString()
            .trim();
    final rawRouteName = (data['ROUTE_NAME'] ?? '').toString().trim();
    final rawRegionName =
        (data['REGION_NAME'] ?? data['REGION'] ?? '').toString().trim();
    final rawRegionId = (data['REGION_ID'] ?? '').toString().trim();

    return FleetRouteMasterModel(
      id: (data['ROUTE_ID'] ?? doc.id).toString(),
      routeNo: rawRouteNo,
      routeName: rawRouteName,
      regionName: rawRegionName,
      regionId: rawRegionId,
      addedDate: addedDate,
    );
  }
}

