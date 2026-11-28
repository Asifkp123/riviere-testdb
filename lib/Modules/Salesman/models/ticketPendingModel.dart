import 'package:cloud_firestore/cloud_firestore.dart';

class TicketModelSm {
  final String docId;
  final String assignedRoute;
  final String buildingName;
  final String calledStatus;
  final String callType;
  final String callTypeStatus;
  final Timestamp createdAt;
  final String customerCategory;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String customerCode;
  final String mainIssue;
  final String region;
  final String regionId;
  final String roomNumber;
  final String floor;
  final String routeNumber;
  final String subIssue;
  final String subDetailsIssue;
  final int dsrBottles;
  final int replacementBottleCount;
  final double customerPrice;
  final String buildingNumber;
  final String complaintBrief;
  final String enquiryId;
  List<Map<String, dynamic>>? orderedProducts;
  final DateTime? rescheduledDate;
  final String? rescheduledRemark;
  final bool? isCompleted;
  final DateTime? completedDate;


  String? addedBy;
  String? addedById;
  int? bottleCount;
  String? bottleType;
  String? complaintDetails;
  String? complaintId;
  String? filledFiveGallonBottleId;
  double? latitude;
  double? longitude;
  String customerStatus;
  String? customerWhatsapp;
  String? emailId;
  String? buildingLocation;
  String location;
  String mainRoad;
  final String streetName;
  String? remarks;
  String? salesManagerRemark;
  String? salesmanRemark;
  String? get approvedRemark => salesManagerRemark;
  String? get requestRemark => salesmanRemark;
  String addedDate;
  String agreementId;
  String? focCancelled;
  String? selectedChannel;
  String? shiftedBuildingName;
  String? shiftedFloor;
  String? shiftedRegion;
  String? shiftedRegionId;
  String? shiftedRoomNumber;
  String? shiftedRoute;
  String? shiftedRouteId;
  String? shiftedBuildingNumber;
  String? shiftedLandMark;
  String? shiftedStreetName;
  double? shiftedStreetLat;
  double? shiftedStreetLong;
  String? shiftedLocation;
  String? shiftingLocation;
  String? shiftedMainRoad;
  String? shiftedBuildingId;
  String? assignedRegion;
  String? assignedRegionId;
  String? fromCustomer;
  final String customerMessage;
  final String acknowledgmentStatus;
  String? rejectionRemark; 
  List<dynamic>? shiftedDeliveryDay;
  List<dynamic>? damageItems;
  TicketModelSm({
    required this.docId,
    required this.assignedRoute,
    required this.buildingName,
    required this.calledStatus,
    required this.callType,
    required this.callTypeStatus,
    required this.createdAt,
    required this.customerCategory,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    this.customerCode = '',
    required this.mainIssue,
    required this.region,
    required this.regionId,
    required this.roomNumber,
    required this.floor,
    required this.routeNumber,
    required this.subIssue,
    required this.subDetailsIssue,
    required this.dsrBottles,
    this.replacementBottleCount = 0,
    required this.customerPrice,
    required this.buildingNumber,
    required this.complaintBrief,
    required this.enquiryId,
    required this.customerMessage,


    this.addedBy,
    this.addedById,
    this.bottleCount,
    this.bottleType,
    this.complaintDetails,
    this.complaintId,
    this.filledFiveGallonBottleId,
    this.latitude,
    this.longitude,
    required this.customerStatus,
    this.customerWhatsapp,
    this.emailId,
    this.buildingLocation,
    required this.location,
    required this.mainRoad,
    required this.streetName,
    this.remarks,
    this.salesManagerRemark,
    this.salesmanRemark,
    required this.addedDate,
    required this.agreementId,
    this.focCancelled,
    this.selectedChannel,
    this.shiftedBuildingName,
    this.shiftedFloor,
    this.shiftedRegion,
    this.shiftedRegionId,
    this.shiftedRoomNumber,
    this.shiftedRoute,
    this.shiftedRouteId,
    this.shiftedBuildingNumber,
    this.shiftedLandMark,
    this.shiftedStreetName,
    this.shiftedStreetLat,
    this.shiftedStreetLong,
    this.shiftedLocation,
    this.shiftingLocation,
    this.shiftedMainRoad,
    this.shiftedBuildingId,
    this.assignedRegion,
    this.assignedRegionId,
    this.orderedProducts,
    this.fromCustomer,
    required this.acknowledgmentStatus,
    this.rejectionRemark,
    this.rescheduledDate,
    this.rescheduledRemark,
    this.shiftedDeliveryDay,
    this.damageItems,
    this.isCompleted,
    this.completedDate,
  });

  @override
  String toString() {
    return toMap().entries.map((e) {
      return '${e.key}: ${e.value}';
    }).join('\n');
  }

  factory TicketModelSm.fromMap(Map<String, dynamic> map, String docId) {
    print("🔥 DAMAGE_ITEMS raw from Firestore: ${map['DAMAGE_ITEMS']}");
    print("Type: ${map['DAMAGE_ITEMS']?.runtimeType}");
    DateTime? resDate;
    if (map['RESCHEDULED_DATE'] != null && map['RESCHEDULED_DATE'] is Timestamp) {
      resDate = (map['RESCHEDULED_DATE'] as Timestamp).toDate();
    }
    print("DEBUG: TicketModelSm.fromMap for docId: $docId");
    print("DEBUG: map['DELIVERY_DAY'] raw value: ${map['DELIVERY_DAY']}");
    return TicketModelSm(
      docId:docId,
      assignedRoute: map['ASSIGNED_ROUTE']?.toString() ?? '',
      buildingName: map['BUILDING_NAME']?.toString() ?? '',
      calledStatus: map['CALLED_STATUS']?.toString() ?? '',
      callType: map['CALL_TYPE']?.toString() ?? '',
      callTypeStatus: map['CALL_TYPE_STATUS']?.toString() ?? '',
      createdAt: map['CREATED_AT'] ?? Timestamp.now(),
      customerCategory: map['CUSTOMER_CATEGORY']?.toString() ?? '',
      customerId:map['CUSTOMER_ID']?.toString()??'',
      customerName: map['CUSTOMER_NAME']?.toString() ?? '',
      customerPhone: map['CUSTOMER_PHONE']?.toString() ?? '',
      customerCode: map['CUSTOMER_CODE']?.toString() ?? '',
      mainIssue: map['MAIN_ISSUE']?.toString() ?? '',
      region: map['REGION']?.toString() ?? '',
      regionId: map['REGION_ID']?.toString() ?? '',
      roomNumber: map['ROOM_NUMBER']?.toString() ?? '',
      floor: map['FLOOR']?.toString() ?? '',
      routeNumber: map['ROUTE_NUMBER']?.toString() ?? '',
      subIssue: map['SUB_ISSUE']?.toString() ?? '',
      subDetailsIssue: map['SUB_DETAILS_ISSUE']?.toString() ?? '',
      dsrBottles: map['DSR_BOTTLES'] is int ? map['DSR_BOTTLES'] : int.tryParse(map['DSR_BOTTLES']?.toString() ?? '0') ?? 0,
      replacementBottleCount: map['REPLACEMENT_BOTTLE_COUNT'] is int
          ? map['REPLACEMENT_BOTTLE_COUNT']
          : int.tryParse(map['REPLACEMENT_BOTTLE_COUNT']?.toString() ?? '0') ?? 0,
      customerPrice: map['CUSTOMER_PRICE'] is num
          ? (map['CUSTOMER_PRICE'] as num).toDouble()
          : double.tryParse(map['CUSTOMER_PRICE']?.toString() ?? '0') ?? 0.0,
      buildingNumber: map['BUILDING_NUMBER']?.toString() ?? '',
      complaintBrief: map['COMPLAINT_BRIEF']?.toString() ?? '', enquiryId:map['ENQUIRY_ID']?.toString() ?? '',
      customerMessage: map['CUSTOMER_MESSAGE']?.toString() ?? '',


      addedBy: map['ADDED_BY'] is List
          ? (map['ADDED_BY'] as List).join(', ')
          : (map['ADDED_BY'] != null && map['ADDED_BY'].toString().trim().isNotEmpty
          ? map['ADDED_BY'].toString()
          : (map['ADDED_ADMIN_TYPE']?.toString() ?? '-')),
      addedById: map['ADDED_BY_ID']?.toString() ?? '-',
      bottleCount: (map['BOTTLE_COUNT'] is int && map['BOTTLE_COUNT'] > 0)
          ? map['BOTTLE_COUNT']
          : (int.tryParse(map['BOTTLE_COUNT']?.toString() ?? '0') ?? 0) > 0
          ? int.tryParse(map['BOTTLE_COUNT']?.toString() ?? '0')
          : (int.tryParse(map['REPLACEMENT_BOTTLE_COUNT']?.toString() ?? '0') ?? 0),
      bottleType: map['BOTTLE_TYPE'] is List
          ? (map['BOTTLE_TYPE'] as List).join(', ')
          : map['BOTTLE_TYPE']?.toString() ?? '-',
      complaintDetails: map['COMPLAINT_DETAILS'] is List
          ? (map['COMPLAINT_DETAILS'] as List).join(', ')
          : map['COMPLAINT_DETAILS']?.toString() ?? '-',
      complaintId: map['COMPLAINT_ID']?.toString() ?? '-',
      filledFiveGallonBottleId: map['FILLED_FIVE_GALLON_BOTTLE_ID']?.toString() ?? '-',
      latitude: map['LATITUDE'] is num
          ? (map['LATITUDE'] as num).toDouble()
          : double.tryParse(map['LATITUDE']?.toString() ?? '0') ?? 0.0,
      longitude: map['LONGITUDE'] is num
          ? (map['LONGITUDE'] as num).toDouble()
          : double.tryParse(map['LONGITUDE']?.toString() ?? '0') ?? 0.0,
      customerStatus: map['CUSTOMER_STATUS'] is List
          ? (map['CUSTOMER_STATUS'] as List).join(', ')
          : map['CUSTOMER_STATUS']?.toString() ?? '-',
      customerWhatsapp: map['CUSTOMER_WHATSAP']?.toString() ?? '-',
      emailId: map['EMAIL_ID'] is List
          ? (map['EMAIL_ID'] as List).join(', ')
          : map['EMAIL_ID']?.toString() ?? '-',
      buildingLocation: map['BUILDING_LOCATION'] is List
          ? (map['BUILDING_LOCATION'] as List).join(', ')
          : map['BUILDING_LOCATION']?.toString() ?? '-',
      location: map['LOCATION'] is List
          ? (map['LOCATION'] as List).join(', ')
          : map['LOCATION']?.toString() ?? '-',
      mainRoad: map['MAIN_ROAD'] is List
          ? (map['MAIN_ROAD'] as List).join(', ')
          : map['MAIN_ROAD']?.toString() ?? '-',
      streetName: map['STREET_NAME'] is List
          ? (map['STREET_NAME'] as List).join(', ')
          : map['STREET_NAME']?.toString() ?? '-',
      remarks: map['REMARKS'] is List
          ? (map['REMARKS'] as List).join(', ')
          : map['REMARKS']?.toString() ?? '-',
      salesManagerRemark: map['SM_REMARK']?.toString(),
      salesmanRemark: map['REQUEST_REMARK']?.toString(),
      addedDate: map['ADDED_DATE']?.toString() ?? '-',
      agreementId: map['AGREEMENT_ID']?.toString() ?? '-',
      focCancelled: map['FOC_CANCELLED']?.toString() ?? '-',
      selectedChannel: map['SELECTED_CHANNEL']?.toString(),
      shiftedBuildingName: map['SHIFTED_BUILDING_NAME']?.toString(),
      shiftedFloor: map['SHIFTED_FLOOR']?.toString(),
      shiftedRegion: map['SHIFTED_REGION']?.toString(),
      shiftedRegionId: map['SHIFTED_REGION_ID']?.toString(),
      shiftedRoomNumber: map['SHIFTED_ROOM_NUMBER']?.toString(),
      shiftedRoute: map['SHIFTED_ROUTE']?.toString(),
      shiftedRouteId: map['SHIFTED_ROUTE_ID']?.toString(),
      shiftedBuildingNumber: map['SHIFTED_BUILDING_NUMBER']?.toString(),
      shiftedLandMark: map['SHIFTED_LAND_MARK']?.toString(),
      shiftedStreetName: map['SHIFTED_STREET_NAME']?.toString(),
      shiftedStreetLat: map['SHIFTED_STREET_LAT'] is num
          ? (map['SHIFTED_STREET_LAT'] as num).toDouble()
          : double.tryParse(map['SHIFTED_STREET_LAT']?.toString() ?? '0') ?? 0.0,
      shiftedStreetLong: map['SHIFTED_STREET_LONG'] is num
          ? (map['SHIFTED_STREET_LONG'] as num).toDouble()
          : double.tryParse(map['SHIFTED_STREET_LONG']?.toString() ?? '0') ?? 0.0,
      shiftedLocation: (map['SHIFTED_LOCATION'] != null &&
              map['SHIFTED_LOCATION'].toString().trim().isNotEmpty &&
              map['SHIFTED_LOCATION'].toString().trim().toLowerCase() != 'unknown addresss')
          ? map['SHIFTED_LOCATION'].toString()
          : (map['SHIFTING_LOCATION']?.toString() ?? ''),
      shiftingLocation: map['SHIFTING_LOCATION']?.toString(),
      shiftedMainRoad: map['SHIFTED_MAIN_ROAD']?.toString(),
      shiftedBuildingId: map['SHIFTED_BUILDING_ID']?.toString(),
      assignedRegion: map['ASSIGNED_REGION']?.toString(),
      assignedRegionId: map['ASSIGNED_REGION_ID']?.toString(),
      orderedProducts: map['ORDERED_PRODUCTS'] is Map
          ? (Map<String, dynamic>.from(map['ORDERED_PRODUCTS'] as Map)).entries.map((e) {
              final product = Map<String, dynamic>.from(e.value as Map);
              return {
                'id': e.key.toString(),
                'category': product['CATEGORY']?.toString() ?? '',
                'image': product['IMAGE']?.toString() ?? '',
                'name': product['NAME']?.toString() ?? '',
                'price': (product['PRICE'] is num) ? (product['PRICE'] as num).toDouble() : double.tryParse(product['PRICE']?.toString() ?? '0') ?? 0.0,
                'quantity': (product['QUANTITY'] is int) ? product['QUANTITY'] : int.tryParse(product['QUANTITY']?.toString() ?? '0') ?? 0,
                'totalPrice': (product['TOTAL_PRICE'] is num) ? (product['TOTAL_PRICE'] as num).toDouble() : double.tryParse(product['TOTAL_PRICE']?.toString() ?? '0') ?? 0.0,
              };
            }).toList()
          : null,
      fromCustomer: map['FROM_CUSTOMER'] ?? '',
      acknowledgmentStatus: map['ACKNOWLEDGMENT_STATUS'] ?? 'PENDING',
      rejectionRemark: map['REJECTION_REMARK']?.toString(),
      rescheduledDate: resDate,
      rescheduledRemark: map['RESCHEDULED_REMARK']?.toString(),
      shiftedDeliveryDay: map['DELIVERY_DAY'] is List ? map['DELIVERY_DAY'] : [],
      damageItems: (map['DAMAGE_ITEMS'] is List && (map['DAMAGE_ITEMS'] as List).isNotEmpty)
          ? List<dynamic>.from(map['DAMAGE_ITEMS'])
          : (map['REPLACEMENT_BOTTLE_COUNT'] != null
          ? [
        {
          'quantity': map['REPLACEMENT_BOTTLE_COUNT'],
          'productId': '',
          'productName': '',
          'productCategory': 'Five Gallon Filled Damage Bottle',
        }
      ]
          : []),
      isCompleted: map['IS__TASK_COMPLETED'] == true,
      completedDate: map['COMPLETED_DATE'] != null
          ? (map['COMPLETED_DATE'] is Timestamp
              ? (map['COMPLETED_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(map['COMPLETED_DATE'].toString()))
          : null,
    );

  }
  Map<String, dynamic> toMap() {
    print("🚀 Saving DAMAGE_ITEMS: ${damageItems?.length ?? 0}");
    print("Content: $damageItems");
    return {
      'IS__TASK_COMPLETED': isCompleted,

      'DOC_ID': docId,
      'ASSIGNED_ROUTE': assignedRoute,
      'BUILDING_NAME': buildingName,
      'CALLED_STATUS': calledStatus,
      'CALL_TYPE': callType,
      'CALL_TYPE_STATUS': callTypeStatus,
      'CREATED_AT': createdAt,
      'CUSTOMER_CATEGORY': customerCategory,
      'CUSTOMER_ID': customerId,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_CODE': customerCode,
      'MAIN_ISSUE': mainIssue,
      'REGION': region,
      'REGION_ID': regionId,
      'ROOM_NUMBER': roomNumber,
      'FLOOR': floor,
      'ROUTE_NUMBER': routeNumber,
      'SUB_ISSUE': subIssue,
      'SUB_DETAILS_ISSUE': subDetailsIssue,
      'ENQUIRY_ID': enquiryId,
      'CUSTOMER_MESSAGE': customerMessage,

      'ADDED_BY': addedBy,
      'ADDED_BY_ID': addedById,
      'BOTTLE_COUNT': bottleCount,
      'BOTTLE_TYPE': bottleType,
      'COMPLAINT_DETAILS': complaintDetails,
      'COMPLAINT_ID': complaintId,
      'FILLED_FIVE_GALLON_BOTTLE_ID': filledFiveGallonBottleId,
      'CUSTOMER_STATUS': customerStatus,
      'CUSTOMER_WHATSAP': customerWhatsapp,
      'EMAIL_ID': emailId,
      'BUILDING_LOCATION': buildingLocation,
      'LOCATION': location,
      'MAIN_ROAD': mainRoad,
      'STREET_NAME': streetName,
      'REMARKS': remarks,
      'SM_REMARK': salesManagerRemark,
      'REQUEST_REMARK': salesmanRemark,
      'ADDED_DATE': addedDate,
      'AGREEMENT_ID': agreementId,
      'FOC_CANCELLED': focCancelled,
      'SELECTED_CHANNEL': selectedChannel,
      'SHIFTED_BUILDING_NAME': shiftedBuildingName,
      'SHIFTED_FLOOR': shiftedFloor,
      'SHIFTED_REGION': shiftedRegion,
      'SHIFTED_REGION_ID': shiftedRegionId,
      'SHIFTED_ROOM_NUMBER': shiftedRoomNumber,
      'SHIFTED_ROUTE': shiftedRoute,
      'SHIFTED_ROUTE_ID': shiftedRouteId,
      'SHIFTED_BUILDING_NUMBER': shiftedBuildingNumber,
      'SHIFTED_LAND_MARK': shiftedLandMark,
      'SHIFTED_STREET_NAME': shiftedStreetName,
      'SHIFTED_STREET_LAT': shiftedStreetLat,
      'SHIFTED_STREET_LONG': shiftedStreetLong,
      'SHIFTED_LOCATION': shiftedLocation,
      'SHIFTED_MAIN_ROAD': shiftedMainRoad,
      'SHIFTED_BUILDING_ID': shiftedBuildingId,
      'ASSIGNED_REGION': assignedRegion,
      'ASSIGNED_REGION_ID': assignedRegionId,
      'ACKNOWLEDGMENT_STATUS': acknowledgmentStatus,
      'REJECTION_REMARK': rejectionRemark,
      'RESCHEDULED_DATE': rescheduledDate != null ? Timestamp.fromDate(rescheduledDate!) : null,
      'RESCHEDULED_REMARK': rescheduledRemark,
      'DELIVERY_DAY': shiftedDeliveryDay,
      'DAMAGE_ITEMS': damageItems ?? [],
      'COMPLETED_DATE': completedDate != null ? Timestamp.fromDate(completedDate!) : null,
      if (orderedProducts != null)
        'ORDERED_PRODUCTS': {
          for (var product in orderedProducts!)
            product['id'].toString(): {
              'CATEGORY': product['category'],
              'IMAGE': product['image'],
              'NAME': product['name'],
              'PRICE': product['price'],
              'QUANTITY': product['quantity'],
              'TOTAL_PRICE': product['totalPrice'],
            }
        },
    };
  }
}



class ComplaintProductModel {
  final String docId;
  final String productCategoryId;
  final String productCategoryName;
  final String productName;
  final String productDescription;
  final int piecesCount;

  ComplaintProductModel({
    required this.docId,
    required this.productCategoryId,
    required this.productCategoryName,
    required this.productName,
    required this.productDescription,
    required this.piecesCount,
  });

  factory ComplaintProductModel.fromMap(Map<String, dynamic> map) {
    return ComplaintProductModel(
      docId: map['PRODUCT_ID'] ?? '',
      productCategoryId: map['PRODUCT_CATEGORY_ID'] ?? '',
      productCategoryName: map['PRODUCT_CATEGORY_NAME'] ?? '',
      productName: map['PRODUCT_NAME'] ?? '',
      productDescription: map['PRODUCT_DESCRIPTION'] ?? '',
      piecesCount: map['PIECES_COUNT'] ?? 0,
    );
  }
}