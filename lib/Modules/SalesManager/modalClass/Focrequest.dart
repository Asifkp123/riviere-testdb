import 'package:cloud_firestore/cloud_firestore.dart';

class FOCCombinedModel {
  final String? id;
  final String? addedByName;
  final String? addedByPhone;
  final int? numberOfBottles;
  final String? region;
  final String? regionId;
  final String? remarks;
  final String? requestDate;
  final String? routeNumber;
  final String? customerId;
  final String? status;

  // From ENQUIRIES
  final String? buildingName;
  final String? roomNumber;
  final String? customerName;
  final String? customerPhone;
  final String? price;
  final String? floorNumber;
  final String? customerCategory;
  final String? buildingNumber;
  final String? customerLat;
  final String? customerLong;
  final String? focStatus;

  FOCCombinedModel({
    this.id,
    this.addedByName,
    this.addedByPhone,
    this.numberOfBottles,
    this.region,
    this.regionId,
    this.remarks,
    this.requestDate,
    this.routeNumber,
    this.customerId,
    this.status,
    this.buildingName,
    this.roomNumber,
    this.customerName,
    this.customerPhone,
    this.price,
    this.floorNumber,
    this.customerCategory,
    this.buildingNumber,
    this.customerLat,
    this.customerLong,
    this.focStatus,
  });

  factory FOCCombinedModel.fromData({
    required String id,
    required Map<String, dynamic> focData,
    required Map<String, dynamic>? enquiryData,
  }) {
    return FOCCombinedModel(
      id: id,

      addedByName: focData['ADDED_BY_NAME'] as String?,
      addedByPhone: focData['ADDED_BY_PHONE'] as String?,
      numberOfBottles: focData['NUMBER_OF_BOTTLES'] is int
          ? focData['NUMBER_OF_BOTTLES'] as int?
          : (focData['NUMBER_OF_BOTTLES'] as num?)?.toInt(),
      region: focData['REGION'] as String?,
      regionId: focData['REGION_ID'] as String?,
      remarks: focData['REMARKS'] as String?,
      requestDate: (focData['REQUEST_DATE'] is Timestamp)
          ? _formatDate((focData['REQUEST_DATE'] as Timestamp).toDate())
          : null,
      routeNumber: focData['ROUTE_NUMBER'] as String? ??
          enquiryData?['ROUTE_NUMBER'] as String?,
      customerId: focData['CUSTOMER_ID'] as String?,
      status: focData['STATUS'] as String?,

      // From ENQUIRIES collection
      buildingName: enquiryData?['BUILDING_NAME'] as String?,
      roomNumber: enquiryData?['ROOM_NUMBER'] as String?,
      customerName: enquiryData?['CUSTOMER_NAME'] as String?,
      customerPhone: enquiryData?['WHATSAPP_NUMBER'] as String?,
      price: enquiryData?['CUSTOMER_PRICE']?.toString(),
      floorNumber: enquiryData?['FLOOR']?.toString(),
      customerCategory: enquiryData?['CUSTOMER_CATEGORY']?.toString(),
      buildingNumber: enquiryData?['BUILDING_NUMBER']?.toString(),
      customerLat: enquiryData?['LATITUDE']?.toString(),
      customerLong: enquiryData?['LONGITUDE']?.toString(),
      focStatus: enquiryData?['STATUS']?.toString(),
    );
  }

  static String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}
