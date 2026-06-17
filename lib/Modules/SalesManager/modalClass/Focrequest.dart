import 'package:cloud_firestore/cloud_firestore.dart';

class FOCCombinedModel {
  final String? id;
  final String? enquiryId;
  final String? addedByName;
  final String? addedByPhone;
  final int? numberOfBottles;
  final String? region;
  final String? regionId;
  final String? remarks;
  final String? addedDate;
  final String? requestedDate;
  final String? routeNumber;
  final String? customerId;
  final String? status;
  final String? addedByType;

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
  final String? requestFrom;
  final Map<String, dynamic>? petBottleProducts;

  FOCCombinedModel({
    this.id,
    this.enquiryId,
    this.addedByName,
    this.addedByPhone,
    this.numberOfBottles,
    this.region,
    this.regionId,
    this.remarks,
    this.addedDate,
    this.requestedDate,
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
    this.requestFrom,
    this.petBottleProducts,
    this.addedByType,
  });

  factory FOCCombinedModel.fromData({
    required String id,
    required Map<String, dynamic> focData,
    String? filterByApprovalStatus,
  }) {
    Map<String, dynamic>? rawProducts =
        focData['PET_BOTTLE_PRODUCTS'] as Map<String, dynamic>?;

    Map<String, dynamic>? filteredProducts;

    if (rawProducts != null) {
      if (filterByApprovalStatus != null) {
        final entries = rawProducts.entries.where((entry) {
          final productMap = entry.value as Map<String, dynamic>?;
          return productMap?['FOC_APPROVAL_STATUS'] == filterByApprovalStatus;
        });
        filteredProducts = entries.isNotEmpty
            ? Map<String, dynamic>.fromEntries(entries)
            : null;
      } else {
        filteredProducts = rawProducts;
      }
    }
    return FOCCombinedModel(
      id: id,
      enquiryId: focData['ENQUIRY_ID'] as String?,
      addedByName: focData['ADDED_BY_NAME'] as String?,
      addedByPhone: focData['ADDED_BY_PHONE'] as String?,
      numberOfBottles: focData['NUMBER_OF_BOTTLES'] is int
          ? focData['NUMBER_OF_BOTTLES'] as int?
          : (focData['NUMBER_OF_BOTTLES'] as num?)?.toInt(),
      region: focData['REGION'] as String?,
      regionId: focData['REGION_ID'] as String?,
      remarks: focData['REMARKS'] as String?,
      addedDate: (focData['ADDED_DATE'] is Timestamp)
          ? _formatDate((focData['ADDED_DATE'] as Timestamp).toDate())
          : null,
      requestedDate: (focData['REQUESTED_TIME'] is Timestamp)
          ? _formatDate((focData['REQUESTED_TIME'] as Timestamp).toDate())
          : (focData['REJECTED_TIME'] is Timestamp)
              ? _formatDate((focData['REJECTED_TIME'] as Timestamp).toDate())
              : (focData['APPROVED_TIME'] is Timestamp)
                  ? _formatDate(
                      (focData['APPROVED_TIME'] as Timestamp).toDate())
                  : (focData['ADDED_DATE'] is Timestamp)
                      ? _formatDate(
                          (focData['ADDED_DATE'] as Timestamp).toDate())
                      : null,
      routeNumber: focData['ROUTE_NUMBER'] as String? ??
          focData?['ROUTE_NUMBER'] as String?,
      customerId: focData['CUSTOMER_ID'] as String?,
      status: focData['STATUS'] as String?,
      buildingName: focData?['BUILDING_NAME'] as String?,
      roomNumber: focData?['ROOM_NUMBER'] as String?,
      customerName: focData?['CUSTOMER_NAME'] as String?,
      customerPhone: focData?['WHATSAPP_NUMBER'] as String?,
      price: focData?['CUSTOMER_PRICE']?.toString(),
      floorNumber: focData?['FLOOR']?.toString(),
      customerCategory: focData?['CUSTOMER_CATEGORY']?.toString(),
      buildingNumber: focData?['BUILDING_NUMBER']?.toString(),
      customerLat: focData?['LATITUDE']?.toString(),
      customerLong: focData?['LONGITUDE']?.toString(),
      focStatus: focData?['STATUS']?.toString(),
      requestFrom: focData?['REQUEST_FROM']?.toString(),
      petBottleProducts: filteredProducts,
      addedByType: focData?['ADDED_ADMIN_TYPE']?.toString(),
    );
  }

  static String _formatDate(DateTime date) {
    final hour =
        date.hour > 12 ? date.hour - 12 : (date.hour == 0 ? 12 : date.hour);
    final period = date.hour >= 12 ? 'PM' : 'AM';
    final minute = date.minute.toString().padLeft(2, '0');
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year} ${hour.toString().padLeft(2, '0')}:$minute $period';
  }
}
