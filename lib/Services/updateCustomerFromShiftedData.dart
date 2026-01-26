// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../Modules/Salesman/models/ticketPendingModel.dart';
//
// /// Updates customer collection in Firestore with shifted location data
// /// Maps shifted fields to actual customer fields
// ///
// /// Parameters:
// /// - [ticket]: TicketModelSm containing shifted data
// /// - [customerId]: The customer ID to update
// ///
// /// Returns: Future<bool> - true if successful, false otherwise
// Future<bool> updateCustomerFromShiftedData({
//   required TicketModelSm ticket,
//   required String customerId,
// }) async {
//   try {
//     final db = FirebaseFirestore.instance;
//     final prefs = await SharedPreferences.getInstance();
//
//     // Get current timestamp
//     final now = DateTime.now();
//     final nowMillis = now.millisecondsSinceEpoch;
//
//     // Prepare update data map
//     final updateData = <String, dynamic>{};
//
//     // Map shifted fields to real fields (only if shifted fields have values)
//     if (ticket.shiftedBuildingName != null && ticket.shiftedBuildingName!.isNotEmpty) {
//       updateData['BUILDING_NAME'] = ticket.shiftedBuildingName;
//       updateData['BUILDING_NAME_LOWERCASE'] = ticket.shiftedBuildingName!.toLowerCase();
//     }
//
//     if (ticket.shiftedBuildingNumber != null && ticket.shiftedBuildingNumber!.isNotEmpty) {
//       updateData['BUILDING_NUMBER'] = ticket.shiftedBuildingNumber;
//     }
//
//     if (ticket.shiftedFloor != null && ticket.shiftedFloor!.isNotEmpty) {
//       updateData['FLOOR'] = ticket.shiftedFloor;
//     }
//
//     if (ticket.shiftedRoomNumber != null && ticket.shiftedRoomNumber!.isNotEmpty) {
//       updateData['ROOM_NUMBER'] = ticket.shiftedRoomNumber;
//     }
//
//     if (ticket.shiftedRegion != null && ticket.shiftedRegion!.isNotEmpty) {
//       updateData['REGION'] = ticket.shiftedRegion;
//       updateData['REGION_LOWERCASE'] = ticket.shiftedRegion!.toLowerCase();
//     }
//
//     if (ticket.shiftedRegionId != null && ticket.shiftedRegionId!.isNotEmpty) {
//       updateData['REGION_ID'] = ticket.shiftedRegionId;
//     }
//
//     if (ticket.shiftedRoute != null && ticket.shiftedRoute!.isNotEmpty) {
//       updateData['ROUTE_NUMBER'] = ticket.shiftedRoute;
//     }
//
//     if (ticket.shiftedRouteId != null && ticket.shiftedRouteId!.isNotEmpty) {
//       updateData['ROUTE_ID'] = ticket.shiftedRouteId;
//     }
//
//     if (ticket.shiftedLandMark != null && ticket.shiftedLandMark!.isNotEmpty) {
//       updateData['LAND_MARK'] = ticket.shiftedLandMark;
//       updateData['LAND_MARK_LOWERCASE'] = ticket.shiftedLandMark!.toLowerCase();
//     }
//
//     if (ticket.shiftedStreetName != null && ticket.shiftedStreetName!.isNotEmpty) {
//       updateData['STREET_NAME'] = ticket.shiftedStreetName;
//       updateData['STREET_NAME_LOWERCASE'] = ticket.shiftedStreetName!.toLowerCase();
//       updateData['STREET'] = ticket.shiftedStreetName;
//     }
//
//     if (ticket.shiftedStreetLat != null && ticket.shiftedStreetLat != 0.0) {
//       updateData['LATITUDE'] = ticket.shiftedStreetLat;
//     }
//
//     if (ticket.shiftedStreetLong != null && ticket.shiftedStreetLong != 0.0) {
//       updateData['LONGITUDE'] = ticket.shiftedStreetLong;
//     }
//
//     if (ticket.shiftedLocation != null && ticket.shiftedLocation!.isNotEmpty) {
//       updateData['LOCATION'] = ticket.shiftedLocation;
//       updateData['LOCATION_LOWERCASE'] = ticket.shiftedLocation!.toLowerCase();
//     }
//
//     if (ticket.shiftedMainRoad != null && ticket.shiftedMainRoad!.isNotEmpty) {
//       updateData['MAIN_ROAD'] = ticket.shiftedMainRoad;
//       updateData['MAIN_ROAD_LOWERCASE'] = ticket.shiftedMainRoad!.toLowerCase();
//     }
//
//     // Update edited by fields
//     updateData['EDITED_BY_NAME'] = prefs.getString('user_name') ?? 'Unknown';
//     updateData['EDITED_BY_ID'] = prefs.getString('id') ?? 'Unknown';
//     updateData['EDITED_BY_PHONE'] = prefs.getString('phone') ?? '';
//     updateData['EDITED_BY_ADMIN_TYPE'] = prefs.getString('Designation_name') ?? 'Unknown';
//     updateData['EDITED_BY_DATE_MILLIS'] = nowMillis;
//     updateData['EDITED_DATE'] = Timestamp.fromDate(now);
//     updateData['LAST_UPDATED'] = Timestamp.fromDate(now);
//
//     // Update the customer document
//     await db
//         .collection('CUSTOMERS')
//         .doc(customerId)
//         .set(updateData, SetOptions(merge: true));
//
//     print('✅ Customer updated successfully with shifted data: $customerId');
//     return true;
//   } catch (e) {
//     print('❌ Error updating customer with shifted data: $e');
//     return false;
//   }
// }
//
// /// Alternative function that takes individual shifted field parameters
// /// Useful when you have the shifted data separately
// ///
// /// Parameters:
// /// - [customerId]: The customer ID to update
// /// - [shiftedBuildingName]: Optional shifted building name
// /// - [shiftedBuildingNumber]: Optional shifted building number
// /// - [shiftedFloor]: Optional shifted floor
// /// - [shiftedRoomNumber]: Optional shifted room number
// /// - [shiftedRegion]: Optional shifted region
// /// - [shiftedRegionId]: Optional shifted region ID
// /// - [shiftedRoute]: Optional shifted route number
// /// - [shiftedRouteId]: Optional shifted route ID
// /// - [shiftedLandMark]: Optional shifted landmark
// /// - [shiftedStreetName]: Optional shifted street name
// /// - [shiftedStreetLat]: Optional shifted street latitude
// /// - [shiftedStreetLong]: Optional shifted street longitude
// /// - [shiftedLocation]: Optional shifted location
// /// - [shiftedMainRoad]: Optional shifted main road
// ///
// /// Returns: Future<bool> - true if successful, false otherwise
// Future<bool> updateCustomerFromShiftedFields({
//   required String customerId,
//   String? shiftedBuildingName,
//   String? shiftedBuildingNumber,
//   String? shiftedFloor,
//   String? shiftedRoomNumber,
//   String? shiftedRegion,
//   String? shiftedRegionId,
//   String? shiftedRoute,
//   String? shiftedRouteId,
//   String? shiftedLandMark,
//   String? shiftedStreetName,
//   double? shiftedStreetLat,
//   double? shiftedStreetLong,
//   String? shiftedLocation,
//   String? shiftedMainRoad,
// }) async {
//   try {
//     final db = FirebaseFirestore.instance;
//     final prefs = await SharedPreferences.getInstance();
//
//     // Get current timestamp
//     final now = DateTime.now();
//     final nowMillis = now.millisecondsSinceEpoch;
//
//     // Prepare update data map
//     final updateData = <String, dynamic>{};
//
//     // Map shifted fields to real fields (only if shifted fields have values)
//     if (shiftedBuildingName != null && shiftedBuildingName.isNotEmpty) {
//       updateData['BUILDING_NAME'] = shiftedBuildingName;
//       updateData['BUILDING_NAME_LOWERCASE'] = shiftedBuildingName.toLowerCase();
//     }
//
//     if (shiftedBuildingNumber != null && shiftedBuildingNumber.isNotEmpty) {
//       updateData['BUILDING_NUMBER'] = shiftedBuildingNumber;
//     }
//
//     if (shiftedFloor != null && shiftedFloor.isNotEmpty) {
//       updateData['FLOOR'] = shiftedFloor;
//     }
//
//     if (shiftedRoomNumber != null && shiftedRoomNumber.isNotEmpty) {
//       updateData['ROOM_NUMBER'] = shiftedRoomNumber;
//     }
//
//     if (shiftedRegion != null && shiftedRegion.isNotEmpty) {
//       updateData['REGION'] = shiftedRegion;
//       updateData['REGION_LOWERCASE'] = shiftedRegion.toLowerCase();
//     }
//
//     if (shiftedRegionId != null && shiftedRegionId.isNotEmpty) {
//       updateData['REGION_ID'] = shiftedRegionId;
//     }
//
//     if (shiftedRoute != null && shiftedRoute.isNotEmpty) {
//       updateData['ROUTE_NUMBER'] = shiftedRoute;
//     }
//
//     if (shiftedRouteId != null && shiftedRouteId.isNotEmpty) {
//       updateData['ROUTE_ID'] = shiftedRouteId;
//     }
//
//     if (shiftedLandMark != null && shiftedLandMark.isNotEmpty) {
//       updateData['LAND_MARK'] = shiftedLandMark;
//       updateData['LAND_MARK_LOWERCASE'] = shiftedLandMark.toLowerCase();
//     }
//
//     if (shiftedStreetName != null && shiftedStreetName.isNotEmpty) {
//       updateData['STREET_NAME'] = shiftedStreetName;
//       updateData['STREET_NAME_LOWERCASE'] = shiftedStreetName.toLowerCase();
//       updateData['STREET'] = shiftedStreetName;
//     }
//
//     if (shiftedStreetLat != null && shiftedStreetLat != 0.0) {
//       updateData['LATITUDE'] = shiftedStreetLat;
//     }
//
//     if (shiftedStreetLong != null && shiftedStreetLong != 0.0) {
//       updateData['LONGITUDE'] = shiftedStreetLong;
//     }
//
//     if (shiftedLocation != null && shiftedLocation.isNotEmpty) {
//       updateData['LOCATION'] = shiftedLocation;
//       updateData['LOCATION_LOWERCASE'] = shiftedLocation.toLowerCase();
//     }
//
//     if (shiftedMainRoad != null && shiftedMainRoad.isNotEmpty) {
//       updateData['MAIN_ROAD'] = shiftedMainRoad;
//       updateData['MAIN_ROAD_LOWERCASE'] = shiftedMainRoad.toLowerCase();
//     }
//
//     // Update edited by fields
//     updateData['EDITED_BY_NAME'] = prefs.getString('user_name') ?? 'Unknown';
//     updateData['EDITED_BY_ID'] = prefs.getString('id') ?? 'Unknown';
//     updateData['EDITED_BY_PHONE'] = prefs.getString('phone') ?? '';
//     updateData['EDITED_BY_ADMIN_TYPE'] = prefs.getString('Designation_name') ?? 'Unknown';
//     updateData['EDITED_BY_DATE_MILLIS'] = nowMillis;
//     updateData['EDITED_DATE'] = Timestamp.fromDate(now);
//     updateData['LAST_UPDATED'] = Timestamp.fromDate(now);
//
//     // Update the customer document
//     await db
//         .collection('CUSTOMERS')
//         .doc(customerId)
//         .set(updateData, SetOptions(merge: true));
//
//     print('✅ Customer updated successfully with shifted data: $customerId');
//     return true;
//   } catch (e) {
//     print('❌ Error updating customer with shifted data: $e');
//     return false;
//   }
// }
