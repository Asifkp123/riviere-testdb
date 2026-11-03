import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceRequestSalesManOld {
  final String serviceRequestId;
  final String customerId;
  final String requestStatus;
  final Timestamp createdDate;
  final Timestamp pickedupDate;
  final Timestamp serviceDate;
  final Timestamp returnDate;
  final Timestamp inProgressDate;
  final Timestamp completedDate;
  final Timestamp approvalAwaitDate;
  final Timestamp postponedDate;
  final Timestamp serviceDateTime;
  final Timestamp servicePendingDate;
  final int createdDateMillis;
  final String complaintTitle;
  final String complaintDetails;
  final String servicePhoto;
  final String customerName;
  final String customerPhone;
  final String customerType;
  final String buildingname;
  final String buildingno;
  final String routeno;
  final String floorno;
  final String addedByName;
  final String roomNo;
  final String whatsappnum;
  final String email;
  final String location;
  final String street;
  final String mainroad;
  final String salesmanName;
  final String salesexeutiveName;
  final String region;
  final double customerPrice;
  final List<dynamic> deliveryDay;
  final List<Map<String, dynamic>> charges;
  final FiveGallonBottleModelServiceRequest? fiveGallonBottle; // Made nullable
  final Map<String, ProductsModelServiceRequest>? products;
  final List<String>? customerPhoneNumbers; // Made nullable and typed
  // Uint8List? serviceProductImage;
  String? serviceProductImage;

  ServiceRequestSalesManOld({
    required this.serviceRequestId,
    required this.customerId,
    required this.requestStatus,
    required this.createdDate,
    required this.pickedupDate,
    required this.serviceDate,
    required this.returnDate,
    required this.inProgressDate,
    required this.completedDate,
    required this.approvalAwaitDate,
    required this.postponedDate,
    required this.serviceDateTime,
    required this.servicePendingDate,
    required this.createdDateMillis,
    required this.complaintTitle,
    required this.complaintDetails,
    required this.servicePhoto,
    required this.customerName,
    required this.customerPhone,
    required this.customerType,
    required this.buildingname,
    required this.buildingno,
    required this.routeno,
    required this.floorno,
    required this.addedByName,
    required this.roomNo,
    required this.whatsappnum,
    required this.email,
    required this.location,
    required this.street,
    required this.mainroad,
    required this.salesmanName,
    required this.salesexeutiveName,
    required this.region,
    required this.customerPrice,
    required this.deliveryDay,
    required this.charges,
    this.fiveGallonBottle, // Optional
    this.products,
    this.customerPhoneNumbers,
    this.serviceProductImage, // Optional
  });

  // Factory method to create a ServiceRequest from Firestore document
  factory ServiceRequestSalesManOld.fromFirestore(Map<String, dynamic> data) {
    List<Map<String, dynamic>> chargesList = [];
    if (data['CHARGES'] != null && data['CHARGES'] is List) {
      chargesList = (data['CHARGES'] as List)
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }
    List<String>? customerPhoneNumbersList = [];
    if (data['CUSTOMER_PHONE_NUMBERS'] != null &&
        data['CUSTOMER_PHONE_NUMBERS'] is List) {
      customerPhoneNumbersList = (data['CUSTOMER_PHONE_NUMBERS'] as List)
          .map((item) => item.toString()) // Convert each item to String
          .toList();
    }

    // Uint8List? serviceProductImage;
    // if (data["image"] != null) {
    //   try {
    //     if (data["image"] is Blob) {
    //       serviceProductImage = (data["image"] as Blob).bytes;
    //     }
    //   } catch (e) {
    //     print("Error handling image data: $e");
    //   }
    // }

    String? imageUrl;
    if (data["image"] != null && data["image"] is String) {
      imageUrl = data["image"] as String;
    }
    return ServiceRequestSalesManOld(
        serviceRequestId: data['SERVICE_REQUEST_ID'] ?? '',
        customerId: data['CUSTOMER_ID'] ?? '',
        requestStatus: data['REQUEST_STATUS'] ?? '',
        createdDate: data['CREATED_AT'] ?? Timestamp.now(),
        pickedupDate: data['PICKED_UP_TIMESTAMP'] ?? Timestamp.now(),
        serviceDate: data['ESTIMATED_SERVICE_TIME'] ?? Timestamp.now(),
        returnDate: data['ESTIMATED_RETURN_TIME'] ?? Timestamp.now(),
        inProgressDate: data['INPROGRESS_TIME'] ?? Timestamp.now(),
        completedDate: data['COMPLETED_TIME'] ?? Timestamp.now(),
        approvalAwaitDate: data['APPROVALREQUEST_TIME'] ?? Timestamp.now(),
        postponedDate: data['POSTPONED_TIME'] ?? Timestamp.now(),
        serviceDateTime: data['SERVICE_TIME'] ?? Timestamp.now(),
        servicePendingDate: data['SERVICEPENDING_TIME'] ?? Timestamp.now(),
        createdDateMillis: data['CREATED_DATE_MILLIS'] ?? 0,
        complaintTitle: data['COMPLAINT_TITLE'] ?? data['MAIN_ISSUE'] ?? '',
        complaintDetails:
            data['COMPLAINT_DETAILS'] ?? data['COMPLAINT_BRIEF'] ?? '',
        servicePhoto: data['SERVICE_PHOTO'] ?? '',
        customerName: data['CUSTOMER_NAME'] ?? '',
        customerPhone: data['CUSTOMER_PHONE'] ?? '',
        customerType: data['CUSTOMER_TYPE'] ?? '',
        buildingname: data['BUILDING_NAME'] ?? '',
        buildingno: data['ROOM_NUMBER'] ?? '',
        routeno: data['ROUTE_NUMBER'] ?? '',
        floorno: data['FLOOR'] ?? '',
        addedByName: data['ADDED_ADMIN_NAME'] ?? '',
        roomNo: data['ROOM_NUMBER'] ?? '',
        whatsappnum: data['WHATSAPP_NUMBER'] ?? '',
        email: data['EMAIL'] ?? '',
        location: data['LOCATION'] ?? '',
        street: data['STREET_NAME'] ?? '',
        mainroad: data['MAIN_ROAD'] ?? '',
        salesmanName: data['ADDED_BY_NAME'] ?? '',
        salesexeutiveName: data['ADDED_BY_NAME'] ?? '',
        region: data['REGION'] ?? '',
        customerPrice: (data['CUSTOMER_PRICE'] as double?) ?? 0.0,
        deliveryDay: data['DELIVERY_DAY'] is List
            ? data['DELIVERY_DAY']
            : (data['DELIVERY_DAY'] != null ? [data['DELIVERY_DAY']] : []),
        charges: chargesList, //
        fiveGallonBottle: data['FIVE_GALLON_BOTTLE'] != null
            ? FiveGallonBottleModelServiceRequest.fromMap(
                data['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>)
            : null,
        products: data['PRODUCTS'] != null
            ? (data['PRODUCTS'] as Map<String, dynamic>).map((key, value) =>
                MapEntry(
                    key,
                    ProductsModelServiceRequest.fromMap(
                        value as Map<String, dynamic>)))
            : null,
        customerPhoneNumbers: customerPhoneNumbersList.isNotEmpty
            ? customerPhoneNumbersList
            : null,
       serviceProductImage: imageUrl);
  }

  // Convert ServiceRequest to Map (optional, for saving back to Firestore)
  Map<String, dynamic> toMap() {
    return {
      'SERVICE_REQUEST_ID': serviceRequestId,
      'CUSTOMER_ID': customerId,
      'REQUEST_STATUS': requestStatus,
      'CREATED_AT': createdDate,
      'ESTIMATED_SERVICE_TIME': serviceDate,
      'ESTIMATED_RETURN_TIME': returnDate,
      'PICKED_UP_TIMESTAMP': pickedupDate,
      'INPROGRESS_TIME': inProgressDate,
      'COMPLETED_TIME': completedDate,
      'APPROVALREQUEST_TIME': approvalAwaitDate,
      'POSTPONED_TIME': postponedDate,
      'SERVICE_TIME': serviceDateTime,
      'SERVICEPENDING_TIME': servicePendingDate,
      'CREATED_DATE_MILLIS': createdDateMillis,
      'COMPLAINT_TITLE': complaintTitle,
      'COMPLAINT_DETAILS': complaintDetails,
      'SERVICE_PHOTO': servicePhoto,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_TYPE': customerType,
      'BUILDING_NAME': buildingname,
      'ROOM_NUMBER': buildingno,
      'ROUTE_NUMBER': routeno,
      'FLOOR': floorno,
      'ADDED_ADMIN_NAME': addedByName,
      'ROOM_NUMBER': roomNo,
      'WHATSAPP_NUMBER': whatsappnum,
      'EMAIL': email,
      'LOCATION': location,
      'STREET_NAME': street,
      'MAIN_ROAD': mainroad,
      'ADDED_BY_NAME': salesmanName,
      'ADDED_BY_NAME': salesexeutiveName,
      'charges': charges,
      'CUSTOMER_PHONE_NUMBERS': customerPhoneNumbers ?? [],
      'DELIVERY_DAY': deliveryDay,
      // 'image': serviceProductImage != null ? Blob(serviceProductImage!) : null,
      'image': serviceProductImage ?? '',
    };
  }
}

class ServiceRequestSalesMan {
  final String serviceRequestId;
  final String customerId;
  final String customerCode;
  String requestStatus;
  final Timestamp createdDate;
  final Timestamp pickedupDate;
  Timestamp serviceDate;
  final Timestamp returnDate;
  Timestamp inProgressDate;
  final Timestamp completedDate;
  final Timestamp approvalAwaitDate;
  Timestamp postponedDate;
  final Timestamp serviceDateTime;
  final Timestamp servicePendingDate;
  final int createdDateMillis;
  final String complaintTitle;
  final String complaintDetails;
  final String servicePhoto;
  final String customerName;
  final String customerPhone;
  final String customerType;
  final String buildingname;
  final String buildingno;
  final String routeno;
  final String floorno;
  final String addedByName;
  final String roomNo;
  final String whatsappnum;
  final String email;
  final String location;
  final String street;
  final String mainroad;
  final String salesmanName;
  final String salesexeutiveName;
  final String region;
  final double customerPrice;
  final List<dynamic> deliveryDay;
  final String serialNumber;
  final List<Map<String, dynamic>> charges;
  // final FiveGallonBottleModelServiceRequest? fiveGallonBottle; // Made nullable
  final Map<String, ProductsModelServiceRequest>? products;
  final List<String>? customerPhoneNumbers; // Made nullable and typed
  // Uint8List? serviceProductImage;
  String? serviceProductImage;
  final String postponedReason;
  Timestamp statusDate;
  final String trn;
  final Timestamp? finishServiceBy;
  final String? spareStatus;
  final String customerMessage;
  final String acknowledgmentStatus;
  String? serviceAmount;
  final String rejectedReason;
  final String rejectedBy;
  final Timestamp? rejectedDate;
  final List<dynamic> sparePartsList;

  ServiceRequestSalesMan({
    required this.serviceRequestId,
    required this.customerId,
    required this.customerCode,
    required this.requestStatus,
    required this.createdDate,
    required this.pickedupDate,
    required this.serviceDate,
    required this.returnDate,
    required this.inProgressDate,
    required this.completedDate,
    required this.approvalAwaitDate,
    required this.postponedDate,
    required this.serviceDateTime,
    required this.servicePendingDate,
    required this.createdDateMillis,
    required this.complaintTitle,
    required this.complaintDetails,
    required this.servicePhoto,
    required this.customerName,
    required this.customerPhone,
    required this.customerType,
    required this.buildingname,
    required this.buildingno,
    required this.routeno,
    required this.floorno,
    required this.addedByName,
    required this.roomNo,
    required this.whatsappnum,
    required this.email,
    required this.location,
    required this.street,
    required this.mainroad,
    required this.salesmanName,
    required this.salesexeutiveName,
    required this.region,
    required this.customerPrice,
    required this.deliveryDay,
    required this.serialNumber,
    required this.charges,
    // this.fiveGallonBottle, // Optional
    this.products,
    this.customerPhoneNumbers,
    this.serviceProductImage, // Optional
    required this.postponedReason, // Optional
    required this.statusDate, // Optional
    required this.trn, // Optional
    this.finishServiceBy,
    this.spareStatus,
    required this.customerMessage,
    required this.acknowledgmentStatus,
    this.serviceAmount,  
    this.rejectedReason = '',
    this.rejectedBy = '',
    this.rejectedDate,
    this.sparePartsList = const [],
  });

  // Factory method to create a ServiceRequest from Firestore document
  factory ServiceRequestSalesMan.fromFirestore(Map<String, dynamic> data) {
    List<Map<String, dynamic>> chargesList = [];
    if (data['CHARGES'] != null && data['CHARGES'] is List) {
      chargesList = (data['CHARGES'] as List)
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }
    List<String>? customerPhoneNumbersList = [];
    if (data['CUSTOMER_PHONE_NUMBERS'] != null &&
        data['CUSTOMER_PHONE_NUMBERS'] is List) {
      customerPhoneNumbersList = (data['CUSTOMER_PHONE_NUMBERS'] as List)
          .map((item) => item.toString()) // Convert each item to String
          .toList();
    }

    // Uint8List? serviceProductImage;
    // if (data["image"] != null) {
    //   try {
    //     if (data["image"] is Blob) {
    //       serviceProductImage = (data["image"] as Blob).bytes;
    //     }
    //   } catch (e) {
    //     print("Error handling image data: $e");
    //   }
    // }

    final String? firebaseImageUrl = (data['image'] ?? data['SERVICE_PHOTO'])?.toString();
    final Map<String, dynamic>? productRaw =
        data['PRODUCTS'] as Map<String, dynamic>?;

    ProductsModelServiceRequest? productModel;
    if (productRaw != null) {
      productModel = ProductsModelServiceRequest.fromMap(productRaw);
    }

// 2️⃣ Wrap the single product in a map for the `products` field
    final Map<String, ProductsModelServiceRequest>? productsMap =
        productModel != null ? {'product1': productModel} : null;
    print("ProductModel: $productsMap");

    return ServiceRequestSalesMan(
      serviceRequestId: data['SERVICE_REQUEST_ID'] ?? '',
      customerId: data['CUSTOMER_ID'] ?? '',
      customerCode: data['CUSTOMER_CODE'] ?? '',
      requestStatus: data['REQUEST_STATUS'] ?? '',
      createdDate: data['CREATED_AT'] ?? Timestamp.now(),
      pickedupDate: data['PICKED_UP_TIMESTAMP'] ?? Timestamp.now(),
      serviceDate: data['ESTIMATED_SERVICE_TIME'] ?? Timestamp.now(),
      returnDate: data['ESTIMATED_RETURN_TIME'] ?? Timestamp.now(),
      inProgressDate: data['INPROGRESS_TIME'] ?? Timestamp.now(),
      completedDate: data['COMPLETED_TIME'] ?? Timestamp.now(),
      approvalAwaitDate: data['APPROVALREQUEST_TIME'] ?? Timestamp.now(),
      postponedDate: data['POSTPONED_TIME'] ?? Timestamp.now(),
      serviceDateTime: data['SERVICE_TIME'] ?? Timestamp.now(),
      servicePendingDate: data['SERVICEPENDING_TIME'] ?? Timestamp.now(),
      createdDateMillis: data['CREATED_DATE_MILLIS'] ?? 0,
      complaintTitle: data['COMPLAINT_TITLE'] ?? data['MAIN_ISSUE'] ?? '',
      complaintDetails:
          data['COMPLAINT_DETAILS'] ?? data['COMPLAINT_BRIEF'] ?? '',
      servicePhoto: data['SERVICE_PHOTO'] ?? '',
      customerName: data['CUSTOMER_NAME'] ?? '',
      customerPhone: data['CUSTOMER_PHONE'] ?? '',
      customerType: data['CUSTOMER_CATEGORY'] ?? '',
      buildingname: data['BUILDING_NAME'] ?? '',
      buildingno: data['ROOM_NUMBER'] ?? '',
      routeno: data['ROUTE_NUMBER'] ?? '',
      floorno: data['FLOOR'] ?? '',
      addedByName: data['ADDED_ADMIN_NAME'] ?? '',
      roomNo: data['ROOM_NUMBER'] ?? '',
      whatsappnum: data['WHATSAPP_NUMBER'] ?? '',
      email: data['EMAIL'] ?? '',
      location: data['LOCATION'] ?? '',
      street: data['STREET_NAME'] ?? '',
      mainroad: data['MAIN_ROAD'] ?? '',
      salesmanName: data['ADDED_BY_NAME'] ?? '',
      salesexeutiveName: data['ADDED_BY_NAME'] ?? '',
      region: data['REGION'] ?? '',
      customerPrice: (data['CUSTOMER_PRICE'] as double?) ?? 0.0,
      deliveryDay: data['DELIVERY_DAY'] is List
          ? data['DELIVERY_DAY']
          : (data['DELIVERY_DAY'] != null ? [data['DELIVERY_DAY']] : []),
      serialNumber: data['SERIAL_NUMBER'] ?? '',
      charges: chargesList, //
      // fiveGallonBottle: data['FIVE_GALLON_BOTTLE'] != null
      //     ? FiveGallonBottleModelServiceRequest.fromMap(data['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>)
      //     : null,
      products: productsMap,

      // products: data['PRODUCTS'] != null
      //     ? (data['PRODUCTS'] as Map<String, dynamic>).map((key, value) =>
      //     MapEntry(key, ProductsModelServiceRequest.fromMap(value as Map<String, dynamic>)))
      //     : null,
      customerPhoneNumbers:
          customerPhoneNumbersList.isNotEmpty ? customerPhoneNumbersList : null,
      serviceProductImage: firebaseImageUrl,
      postponedReason: data['POSTPONED_REASON'] ?? '',
      statusDate: data['STATUS_DATE'] ?? Timestamp.now(),
      trn: data['TRN_NUMBER'] ?? '',
      finishServiceBy: data['FINISH_SERVICE_BY'],
      spareStatus: data['SPARE_STATUS'] ?? '',
      customerMessage: data['CUSTOMER_MESSAGE'] ?? '',
      acknowledgmentStatus: data['ACKNOWLEDGMENT_STATUS'] ?? 'PENDING',
      serviceAmount: data['SERVICE_AMOUNT']?.toString() ?? '', 
      sparePartsList: (data['SPARE_PARTS_LIST'] as List<dynamic>?) ?? const [],
      rejectedReason: data['REJECTED_REASON'] ?? data['SPARE_REJECTED_REASON'] ?? '',
      rejectedBy: data['SPARE_REJECTED_BY'] ?? data['REJECTED_BY'] ?? '',
      rejectedDate: data['SPARE_REJECTED_DATE'] is Timestamp
          ? data['SPARE_REJECTED_DATE']
          : (data['REJECTED_DATE'] is Timestamp ? data['REJECTED_DATE'] : null),
    );
  }

  // Convert ServiceRequest to Map (optional, for saving back to Firestore)
  Map<String, dynamic> toMap() {
    return {
      'SERVICE_REQUEST_ID': serviceRequestId,
      'CUSTOMER_ID': customerId,
      'CUSTOMER_CODE': customerCode,
      'REQUEST_STATUS': requestStatus,
      'CREATED_AT': createdDate,
      'ESTIMATED_SERVICE_TIME': serviceDate,
      'ESTIMATED_RETURN_TIME': returnDate,
      'PICKED_UP_TIMESTAMP': pickedupDate,
      'INPROGRESS_TIME': inProgressDate,
      'COMPLETED_TIME': completedDate,
      'APPROVALREQUEST_TIME': approvalAwaitDate,
      'POSTPONED_TIME': postponedDate,
      'SERVICE_TIME': serviceDateTime,
      'SERVICEPENDING_TIME': servicePendingDate,
      'CREATED_DATE_MILLIS': createdDateMillis,
      'COMPLAINT_TITLE': complaintTitle,
      'COMPLAINT_DETAILS': complaintDetails,
      'SERVICE_PHOTO': servicePhoto,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_CATEGORY': customerType,
      'BUILDING_NAME': buildingname,
      'ROOM_NUMBER': buildingno,
      'ROUTE_NUMBER': routeno,
      'FLOOR': floorno,
      'ADDED_ADMIN_NAME': addedByName,
      'ROOM_NUMBER': roomNo,
      'WHATSAPP_NUMBER': whatsappnum,
      'EMAIL': email,
      'LOCATION': location,
      'STREET_NAME': street,
      'MAIN_ROAD': mainroad,
      'ADDED_BY_NAME': salesmanName,
      'ADDED_BY_NAME': salesexeutiveName,
      // 'charges': charges,
      'CUSTOMER_PHONE_NUMBERS': customerPhoneNumbers ?? [],
      'DELIVERY_DAY': deliveryDay,
      'SERIAL_NUMBER': serialNumber,
      // 'image': serviceProductImage != null ? Blob(serviceProductImage!) : null,
      'image': serviceProductImage ?? '',
      'POSTPONED_REASON': postponedReason,
      'STATUS_DATE': statusDate,
      'FINISH_SERVICE_BY': finishServiceBy,
      'SPARE_STATUS': spareStatus,
      'CUSTOMER_MESSAGE': customerMessage,
      'ACKNOWLEDGMENT_STATUS': acknowledgmentStatus,
      'SERVICE_AMOUNT': serviceAmount ?? '',
      'SPARE_PARTS_LIST': sparePartsList,
    };
  }
}

class ServiceReport {
  final String sl;
  final String serialNumber;
  final String complaint;
  final String complaintBrief;
  final String customer;
  final String customerId;
  final String customerCode;
  final String region;
  final String regionId;
  final String route;
  final String salesman;
  final String saleType;
  final DateTime initiationDate;
  final DateTime? servicedDate;
  final DateTime? returnedDate;
  final String? damageRemark;
  final String? complaintStatus;
  final String? technicianName;
  final DateTime? damageDate;

  // ✅ PRODUCTS map fields
  final String productName;
  final String productCategory;
  final String productId;
  final String customerRegion;
  final String productSaleType;

  ServiceReport({
    required this.sl,
    required this.serialNumber,
    required this.complaint,
    required this.complaintBrief,
    required this.customer,
    required this.customerId,
    required this.customerCode,
    required this.region,
    required this.regionId,
    required this.route,
    required this.salesman,
    required this.saleType,
    required this.initiationDate,
    this.servicedDate,
    this.returnedDate,
    this.damageRemark,
    this.complaintStatus,
    this.technicianName,
    this.damageDate,
    this.productName = '',
    this.productCategory = '',
    this.productId = '',
    this.customerRegion = '',
    this.productSaleType = '',
  });

  factory ServiceReport.fromMap(Map<String, dynamic> data) {
    // ✅ PRODUCTS map extract
    final products = data['PRODUCTS'] as Map<String, dynamic>? ?? {};

    return ServiceReport(
      sl: '',
      serialNumber: data['SERIAL_NUMBER'] ?? "",
      complaint: data['MAIN_ISSUE'] ?? "",
      complaintBrief: data['COMPLAINT_BRIEF'] ?? "",
      customer: data['CUSTOMER_NAME'] ?? "",
      customerId: data['CUSTOMER_ID'] ?? "",
      customerCode: data['CUSTOMER_CODE'] ?? "",
      region: data['REGION'] ?? "",
      regionId: data['REGION_ID'] ?? "",
      route: data['ROUTE_NUMBER'] ?? "",
      salesman: data['ADDED_ADMIN_NAME'] ?? "",
      saleType: data['SALE_TYPE'] ?? "",
      initiationDate: (data['CREATED_AT'] is Timestamp)
          ? (data['CREATED_AT'] as Timestamp).toDate()
          : DateTime.now(),
      servicedDate: (data['SERVICE_TIME'] is Timestamp)
          ? (data['SERVICE_TIME'] as Timestamp).toDate()
          : null,
      returnedDate: (data['RETURNED_TIME'] is Timestamp)
          ? (data['RETURNED_TIME'] as Timestamp).toDate()
          : null,
      damageRemark: data['DAMAGE_REASON'] ?? "",
      complaintStatus: data['REQUEST_STATUS'] ?? "",
      technicianName: data['DAMAGE_USER_NAME'] ?? "",
      damageDate: (data['DAMAGE_DATE'] is Timestamp)
          ? (data['DAMAGE_DATE'] as Timestamp).toDate()
          : null,

      // ✅ PRODUCTS map-ൽ നിന്ന്
      productName: products['PRODUCT_NAME'] ?? "",
      productCategory: products['PRODUCT_CATEGORY_NAME'] ?? "",
      productId: products['PRODUCT_ID'] ?? "",
      customerRegion: products['CUSTOMER_REGION'] ?? "",
      productSaleType: products['SALE_TYPE'] ?? "",
    );
  }
}

class ServiceTechNotificationModel {
  final String id;
  final String title;
  final String description;
  final Timestamp addedDate;
  final String region;
  final String route;
  final dynamic viewedBy;

  ServiceTechNotificationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.addedDate,
    required this.region,
    required this.route,
    this.viewedBy,
  });

  factory ServiceTechNotificationModel.fromFirestore(
      Map<String, dynamic> data) {
    final String docId =
        '${data['id'] ?? ''}'.isNotEmpty ? '${data['id']}' : '';
    final String notifId =
        '${data['NOTIFICATION_ID'] ?? ''}'.isNotEmpty ? '${data['NOTIFICATION_ID']}' : '';
    return ServiceTechNotificationModel(
      id: notifId.isNotEmpty ? notifId : docId,
      title: data['NOTIFICATION_TITLE'] ?? '',
      description: data['NOTIFICATION_DESCRIPTION'] ?? '',
      addedDate: data['NOTIFICATION_ADDED_TIME'] ?? Timestamp.now(),
      region: (data['NOTIFICATION_REGION'] as List<dynamic>?)?.join(', ') ?? '',
      route: (data['NOTIFICATION_ROUTES'] as List<dynamic>?)?.join(', ') ?? '',
      viewedBy: data['VIEWED_BY'],
    );
  }
}

// FiveGallonBottleModel Class
class FiveGallonBottleModelServiceRequest {
  final int deposit;
  final int facility;
  final double totalPrice;
  final double totalCount;
  final double depositPrice;
  final double facilityPrice;

  FiveGallonBottleModelServiceRequest({
    required this.deposit,
    required this.facility,
    required this.totalPrice,
    required this.totalCount,
    required this.depositPrice,
    required this.facilityPrice,
  });

  factory FiveGallonBottleModelServiceRequest.fromMap(
      Map<String, dynamic> map) {
    return FiveGallonBottleModelServiceRequest(
      deposit: (map['DEPOSIT'] as num? ?? 0).toInt(),
      facility: (map['FACILITY'] as num? ?? 0).toInt(),
      totalPrice: (map['TOTAL_PRICE'] as num? ?? 0).toDouble(),
      totalCount: (map['TOTAL_COUNT'] as num? ?? 0).toDouble(),
      depositPrice: (map['DEPOSIT_PRICE'] as num? ?? 0).toDouble(),
      facilityPrice: (map['FACILITY_PRICE'] as num? ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'DEPOSIT': deposit,
      'FACILITY': facility,
      'TOTAL_PRICE': totalPrice,
      'TOTAL_COUNT': totalCount,
      'DEPOSIT_PRICE': depositPrice,
      'FACILITY_PRICE': facilityPrice,
    };
  }
}

class ProductsModelServiceRequest {
  final String productId;
  final String productName;
  final String productCategory;
  final String returnProductId;
  final String plans;
  final double price;

  ProductsModelServiceRequest({
    required this.productId,
    required this.productName,
    required this.productCategory,
    required this.returnProductId,
    required this.plans,
    required this.price,
  });

  factory ProductsModelServiceRequest.fromMap(Map<String, dynamic> map) {
    return ProductsModelServiceRequest(
      productId: map['PRODUCT_ID']?.toString() ?? '',
      productName: map['PRODUCT_NAME']?.toString() ?? '',
      productCategory: map['PRODUCT_CATEGORY_NAME']?.toString() ?? '',
      returnProductId: map['RETURN_PRODUCT_ID']?.toString() ?? '', // if exists
      plans: map['SALE_TYPE'] ?? '',
      price: (map['PRODUCT_PRICE'] != null)
          ? double.tryParse(map['PRODUCT_PRICE'].toString()) ?? 0
          : 0,
    );
  }

  factory ProductsModelServiceRequest.empty() {
    return ProductsModelServiceRequest(
      productId: '',
      productName: '',
      productCategory: '',
      returnProductId: '',
      plans: '',
      price: 0,
    );
  }

  @override
  String toString() {
    return 'ProductsModelServiceRequest(productId: $productId, name: $productName, category: $productCategory, price: $price)';
  }
}

class ReturnAgreementItem {
  final String productName;
  final int salesCount;

  ReturnAgreementItem({
    required this.productName,
    required this.salesCount,
  });
}

class SalesReturnTableItem {
  final String itemName;
  final String serialno;
  final String saleType;
  final int quantity;

  SalesReturnTableItem({
    required this.itemName,
    required this.serialno,
    required this.saleType,
    required this.quantity,
  });
}

class SalesExtraTableItem {
  final String itemName;
  final String serialno;
  final String saleType;
  final int quantity;

  SalesExtraTableItem({
    required this.itemName,
    required this.serialno,
    required this.saleType,
    required this.quantity,
  });
}

/// return product

class ReturnProductTaskModel {
  final String taskId;
  final String customerCategory;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String region;
  final String regionId;
  final String route;
  final String floor;
  final String roomNo;
  final String buildingName;
  final String buildingNo;
  final String status;
  final int dsrBottles;
  final Timestamp createdDate;

  ReturnProductTaskModel({
    required this.taskId,
    required this.customerCategory,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.region,
    required this.regionId,
    required this.route,
    required this.floor,
    required this.roomNo,
    required this.buildingName,
    required this.buildingNo,
    required this.status,
    required this.dsrBottles,
    required this.createdDate,
  });

  // Create model from Firestore Map
  factory ReturnProductTaskModel.fromMap(
      Map<String, dynamic> map, String documentId) {
    return ReturnProductTaskModel(
      taskId: documentId,
      customerCategory: map['CUSTOMER_CATEGORY'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      customerPhone: map['CUSTOMER_PHONE'] ?? '',
      region: map['REGION'] ?? '',
      regionId: map['REGION_ID'] ?? '',
      route: map['ROUTE_NUMBER'] ?? '',
      floor: map['FLOOR'] ?? '',
      roomNo: map['ROOM_NUMBER'] ?? '',
      buildingName: map['BUILDING_NAME'] ?? '',
      buildingNo: map['BUILDING_NUMBER'] ?? '',
      status: map['RETURN_STATUS'] ?? '',
      dsrBottles: map['DSR_BOTTLES'] ?? 0,
      createdDate: map['CREATED_AT'] ?? Timestamp.now(),
    );
  }

  // Create model from Firestore DocumentSnapshot
  factory ReturnProductTaskModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return ReturnProductTaskModel.fromMap(data, snapshot.id);
  }

  static ReturnProductTaskModel dummy() {
    return ReturnProductTaskModel(
      taskId: "dummy_task_id",
      customerCategory: "Residence Customer",
      customerId: "dummy_customer_id",
      customerName: "Sample Customer",
      customerPhone: "+91 9876543210",
      region: "Sample Region",
      regionId: "region_001",
      route: "Route 01",
      floor: "Ground Floor",
      roomNo: "101",
      buildingName: "101",
      buildingNo: "544",
      status: "PENDING",
      dsrBottles: 3,
      createdDate: Timestamp.now(),
    );
  }

  // CopyWith method for updating specific fields
  ReturnProductTaskModel copyWith({
    String? taskId,
    String? customerCategory,
    String? customerId,
    String? customerName,
    String? customerPhone,
    String? region,
    String? regionId,
    String? route,
    String? floor,
    String? roomNo,
    String? status,
    int? dsrBottles,
    Timestamp? createdDate,
  }) {
    return ReturnProductTaskModel(
      taskId: taskId ?? this.taskId,
      customerCategory: customerCategory ?? this.customerCategory,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      region: region ?? this.region,
      regionId: regionId ?? this.regionId,
      route: route ?? this.route,
      floor: floor ?? this.floor,
      roomNo: roomNo ?? this.roomNo,
      buildingName: buildingName,
      status: status ?? this.status,
      dsrBottles: dsrBottles ?? this.dsrBottles,
      createdDate: createdDate ?? this.createdDate,
      buildingNo: buildingNo,
    );
  }

  @override
  String toString() {
    return 'ReturnProductTaskModel(taskId: $taskId, customerCategory: $customerCategory, customerId: $customerId, customerName: $customerName, customerPhone: $customerPhone, region: $region, regionId: $regionId, route: $route, floor: $floor, roomNo: $roomNo, status: $status, createdDate: $createdDate)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReturnProductTaskModel &&
        other.taskId == taskId &&
        other.customerCategory == customerCategory &&
        other.customerId == customerId &&
        other.customerName == customerName &&
        other.customerPhone == customerPhone &&
        other.region == region &&
        other.regionId == regionId &&
        other.route == route &&
        other.floor == floor &&
        other.roomNo == roomNo &&
        other.status == status &&
        other.createdDate == createdDate;
  }

  @override
  int get hashCode {
    return taskId.hashCode ^
        customerCategory.hashCode ^
        customerId.hashCode ^
        customerName.hashCode ^
        customerPhone.hashCode ^
        region.hashCode ^
        regionId.hashCode ^
        route.hashCode ^
        floor.hashCode ^
        roomNo.hashCode ^
        status.hashCode ^
        createdDate.hashCode;
  }
}

class techProductModel {
  final String productId;
  final String productName;
  final String productDescription;
  final String productImage;
  final String categoryName;
  final int stock;
  final double price;

  techProductModel({
    required this.productId,
    required this.productName,
    required this.productDescription,
    required this.productImage,
    required this.categoryName,
    required this.stock,
    this.price = 0.0,
  });

  factory techProductModel.fromMap(Map<String, dynamic> map, {String region = ''}) {
    double resolvedPrice = 0.0;
    if (map['PRODUCT_PRICE'] != null && map['PRODUCT_PRICE'] is Map) {
      final priceMap = map['PRODUCT_PRICE'] as Map;

      if (region.isNotEmpty && priceMap.containsKey(region)) {
        final regionData = priceMap[region];
        if (regionData is Map) {
          resolvedPrice = (regionData['PRICE'] as num?)?.toDouble() ?? 0.0;
        } else if (regionData is num) {
          resolvedPrice = regionData.toDouble();
        }
      } else {
        for (final entry in priceMap.entries) {
          if (entry.key.toString().trim().toLowerCase() ==
              region.trim().toLowerCase()) {
            final regionData = entry.value;
            if (regionData is Map) {
              resolvedPrice = (regionData['PRICE'] as num?)?.toDouble() ?? 0.0;
            } else if (regionData is num) {
              resolvedPrice = regionData.toDouble();
            }
            break;
          }
        }
      }
    }

    if (resolvedPrice == 0.0 && map['PRICE'] != null) {
      resolvedPrice = (map['PRICE'] as num?)?.toDouble() ?? 0.0;
    }

    return techProductModel(
      productId: map['PRODUCT_ID'] ?? '',
      productName: map['NAME'] ?? '',
      productDescription: map['PRODUCT_DESCRIPTION'] ?? '',
      productImage: map['PRODUCT_IMAGE'] ?? '',
      categoryName: map['PRODUCT_CATEGORY_NAME'] ?? '',
      stock: (map['STOCK'] ?? 0) as int,
      price: resolvedPrice,
    );
  }
}
