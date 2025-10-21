import 'package:cloud_firestore/cloud_firestore.dart';

class PhoneOrderModelAdmin{
  int serialNumber;
  String phoneOrderId;
  String customerId;
  String customerName;
  String customerPhone;
  String customerCategory;
  String phoneOrderStatus;
  String region;
  String regionId;
  String buildingName;
  String buildingNumber;
  String buildingId;
  String roomNumber;
  String route;
  String floor;
  String deliveryTime;
  String customerStatus;
  String dndStatus;
  DateTime orderByDate;
  int fiveGallonBottle;
  double customerPrice;
  String cancelReason;
  String cancelType;
  DateTime dateTime;
  String customerwhatsapp;
  String customerlocation;
  String customerstreet;
  String customerEmail;
  String customerMainRoad;
  String addedBy;
  String customerlat;
  String customerlong;
  String orderByName;
  String orderByDesignation;
  int dsr;
  PhoneOrderModelAdmin(
      this.serialNumber,
      this.phoneOrderId,
      this.customerId,this.customerName,
      this.customerCategory,this.customerPhone,this.phoneOrderStatus,this.region,
      this.regionId,this.buildingName,
      this.buildingNumber,
      this.buildingId,
      this.roomNumber,
      this.route,this.floor,
      this.deliveryTime,
      this.customerStatus,
      this.dndStatus,
      this.orderByDate,
      this.fiveGallonBottle,
      this.customerPrice,
      this.cancelReason,
      this.cancelType,
      this.dateTime,
      this. customerwhatsapp,
      this. customerlocation,
      this. customerstreet,
      this. customerEmail,
      this. customerMainRoad,
      this. addedBy,
      this. customerlat,
      this. customerlong,this. orderByName,this. orderByDesignation,this. dsr
      );

}
class FOCCModelAdmin {
  final String? id;
  final String? addedByName;
  final String? addedByPhone;
  final int? numberOfBottles;
  final String? region;
  final String? regionId;
  final String? remarks;
  final DateTime? requestDate;
  final String? routeNumber;
  final String? customerId;
  final String? status;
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
  final int? requestDateMilli;
  FOCCModelAdmin({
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
    this.requestDateMilli,
  });

  factory FOCCModelAdmin.fromData({
    required String id,
    required Map<String, dynamic> focData,
    required Map<String, dynamic>? enquiryData,
  }) {
    return FOCCModelAdmin(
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
          ? (focData['REQUEST_DATE'] as Timestamp).toDate()
          : null,
      routeNumber: focData['ROUTE_NUMBER'] as String?,
      customerId: focData['CUSTOMER_ID'] as String?,
      status: focData['STATUS'] as String?,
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
      requestDateMilli: enquiryData?['REQUEST_DATE_MILLI']??0,
    );
  }

  String? get formattedRequestDate {
    if (requestDate == null) return null;
    return '${requestDate!.day.toString().padLeft(2, '0')}/'
        '${requestDate!.month.toString().padLeft(2, '0')}/'
        '${requestDate!.year}';
  }
}