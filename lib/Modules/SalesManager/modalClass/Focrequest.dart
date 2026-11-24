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
  final String? customerCode;
  final String? status;
  final String? addedByType;

  String get displayCustomerId =>
      (customerCode != null && customerCode!.trim().isNotEmpty)
          ? customerCode!
          : (customerId ?? '');

  // From ENQUIRIES
  final String? buildingName;
  final String? buildingId;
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

  final String? approvedByName;
  final String? approvedDate;
  final String? approvedPrice;
  final String? customerTaxCategory;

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
    this.customerCode,
    this.status,
    this.buildingName,
    this.buildingId,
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
    this.approvedByName,
    this.approvedDate,
    this.approvedPrice,
    this.customerTaxCategory,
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
          final prodStatus = productMap?['FOC_APPROVAL_STATUS']?.toString().toUpperCase();
          if (prodStatus != null && prodStatus.isNotEmpty) {
            return prodStatus == filterByApprovalStatus.toUpperCase();
          }
          final docStatus = (focData['STATUS'] ?? 'PENDING').toString().toUpperCase();
          return docStatus == filterByApprovalStatus.toUpperCase();
        });
        filteredProducts = entries.isNotEmpty
            ? Map<String, dynamic>.fromEntries(entries)
            : null;
      } else {
        filteredProducts = rawProducts;
      }
    }

    final String? appByName = _extractFirstNonEmpty([
      focData['APPROVED_BY_NAME'],
      focData['APPROVED_REJECTED_BY_NAME'],
      focData['APPROVED_BY'],
      focData['AUTHORITY_NAME'],
      focData['REJECTED_BY_NAME'],
      focData['REJECTED_BY'],
    ]);

    DateTime? rawAppDate;
    final dateCandidates = [
      focData['APPROVED_TIME'],
      focData['APPROVED_DATE'],
      focData['APPROVED_REJECTED_DATE'],
      focData['APPROVED_REJECTED_DATE_MILLIS'],
      focData['REJECTED_TIME'],
      focData['REJECTED_DATE'],
    ];
    for (var candidate in dateCandidates) {
      rawAppDate = _parseDateTime(candidate);
      if (rawAppDate != null) break;
    }

    final String? appDateStr =
        rawAppDate != null ? _formatDate(rawAppDate) : null;

    final String? appPriceStr = focData['APPROVED_PRICE']?.toString() ??
        focData['APPROVED_AMOUNT']?.toString() ??
        focData['CUSTOMER_PRICE']?.toString() ??
        focData['PRICE']?.toString();

    final String? staffNameExtracted = _extractFirstNonEmpty([
      focData['ADDED_BY_NAME'],
      focData['STAFF_NAME'],
      focData['STAFF'],
      focData['ADDED_STAFF_NAME'],
      focData['addedByName'],
    ]);

    final String? staffTypeExtracted = _extractFirstNonEmpty([
      focData['ADDED_ADMIN_TYPE'],
      focData['STAFF_TYPE'],
      focData['ADDED_BY_JOBROLE'],
      focData['DED_ADMIN_TYPE'],
      focData['ADDED_BY_DESIGNATION'],
      focData['ROLE'],
      focData['STAFF_ROLE'],
      focData['DESIGNATION'],
    ]);

    String? taxCat = _extractFirstNonEmpty([
      focData['CUSTOMER_TAX_CATEGORY'],
      focData['TAX_CATEGORY'],
      focData['CUSTOMER_VAT_CATEGORY'],
      focData['CUSTOMER_VAT_TYPE'],
      focData['VAT_TYPE'],
      focData['VAT_CATEGORY'],
      focData['TAX_TYPE'],
      focData['customerTaxCategory'],
    ]);

    if ((taxCat == null || taxCat.isEmpty) && rawProducts != null && rawProducts.isNotEmpty) {
      for (var val in rawProducts.values) {
        if (val is Map<String, dynamic>) {
          taxCat = _extractFirstNonEmpty([
            val['PRODUCT_VAT_CATEGORY'],
            val['TAX_TYPE'],
            val['CUSTOMER_TAX_CATEGORY'],
            val['TAX_CATEGORY'],
            val['VAT_TYPE'],
          ]);
          if (taxCat != null && taxCat.isNotEmpty) break;
        }
      }
    }

    return FOCCombinedModel(
      id: id,
      enquiryId: focData['ENQUIRY_ID'] as String?,
      addedByName: staffNameExtracted,
      addedByPhone: focData['ADDED_BY_PHONE'] as String?,
      numberOfBottles: focData['NUMBER_OF_BOTTLES'] is int
          ? focData['NUMBER_OF_BOTTLES'] as int?
          : (focData['NUMBER_OF_BOTTLES'] as num?)?.toInt(),
      region: focData['REGION'] as String?,
      regionId: focData['REGION_ID'] as String?,
      remarks: focData['REMARKS'] as String?,
      addedDate: (focData['ADDED_DATE'] is Timestamp)
          ? _formatDate((focData['ADDED_DATE'] as Timestamp).toDate())
          : (_parseDateTime(focData['ADDED_DATE']) != null
              ? _formatDate(_parseDateTime(focData['ADDED_DATE'])!)
              : (_parseDateTime(focData['ADDED_DATE_MILLI']) != null
                  ? _formatDate(_parseDateTime(focData['ADDED_DATE_MILLI'])!)
                  : null)),
      requestedDate: (focData['REQUESTED_TIME'] is Timestamp)
          ? _formatDate((focData['REQUESTED_TIME'] as Timestamp).toDate())
          : (_parseDateTime(focData['REQUESTED_TIME']) != null
              ? _formatDate(_parseDateTime(focData['REQUESTED_TIME'])!)
              : (_parseDateTime(focData['REJECTED_TIME']) != null
                  ? _formatDate(_parseDateTime(focData['REJECTED_TIME'])!)
                  : (_parseDateTime(focData['APPROVED_TIME']) != null
                      ? _formatDate(_parseDateTime(focData['APPROVED_TIME'])!)
                      : (_parseDateTime(focData['ADDED_DATE']) != null
                          ? _formatDate(_parseDateTime(focData['ADDED_DATE'])!)
                          : null)))),
      routeNumber: focData['ROUTE_NUMBER'] as String? ??
          focData['ROUTE'] as String?,
      customerId: focData['CUSTOMER_ID'] as String?,
      customerCode: focData['CUSTOMER_CODE']?.toString(),
      status: focData['STATUS'] as String?,
      buildingName: focData['BUILDING_NAME'] as String?,
      buildingId: focData['BUILDING_ID']?.toString(),
      roomNumber: focData['ROOM_NUMBER'] as String?,
      customerName: focData['CUSTOMER_NAME'] as String?,
      customerPhone: focData['WHATSAPP_NUMBER'] as String?,
      price: focData['CUSTOMER_PRICE']?.toString(),
      floorNumber: focData['FLOOR']?.toString(),
      customerCategory: focData['CUSTOMER_CATEGORY']?.toString(),
      buildingNumber: focData['BUILDING_NUMBER']?.toString(),
      customerLat: focData['LATITUDE']?.toString(),
      customerLong: focData['LONGITUDE']?.toString(),
      focStatus: focData['STATUS']?.toString(),
      requestFrom: focData['REQUEST_FROM']?.toString(),
      petBottleProducts: filteredProducts,
      addedByType: staffTypeExtracted,
      approvedByName: appByName,
      approvedDate: appDateStr,
      approvedPrice: appPriceStr,
      customerTaxCategory: taxCat,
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

String? _extractFirstNonEmpty(List<dynamic> values) {
  for (var v in values) {
    if (v != null) {
      final str = v.toString().trim();
      if (str.isNotEmpty && str != 'null') {
        return str;
      }
    }
  }
  return null;
}

DateTime? _parseDateTime(dynamic val) {
  if (val == null) return null;
  if (val is Timestamp) return val.toDate();
  if (val is DateTime) return val;
  if (val is int) return DateTime.fromMillisecondsSinceEpoch(val < 10000000000 ? val * 1000 : val);
  if (val is Map) {
    final sec = val['_seconds'] ?? val['seconds'];
    if (sec is int) {
      return DateTime.fromMillisecondsSinceEpoch(sec * 1000);
    }
    final millis = val['millisecondsSinceEpoch'];
    if (millis is int) {
      return DateTime.fromMillisecondsSinceEpoch(millis);
    }
  }
  if (val is String && val.isNotEmpty && val != 'null') {
    final numVal = int.tryParse(val);
    if (numVal != null && numVal > 0) {
      return DateTime.fromMillisecondsSinceEpoch(numVal < 10000000000 ? numVal * 1000 : numVal);
    }
    return DateTime.tryParse(val);
  }
  return null;
}
