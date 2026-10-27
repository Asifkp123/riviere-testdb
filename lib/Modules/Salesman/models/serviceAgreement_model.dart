import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../Customer Care (Web)/modalClass/Ticket.dart';

class ServiceAgreementModelForSalesman {
  String agreementId;
  String billId;
  String customerId;
  String customerCode;
  String customerName;
  String customerPhone;
  String agreementType;
  String buildingName;
  String buildingNumber;
  String buildingId;
  String landMark;
  String region;
  String roomNumber;
  String route;
  String floor;
  DateTime addedDate;
  double totalPrice;
  double totalBillAmount;
  double totalSalesAmount;
  final FiveGallonBottleModel fiveGallonBottle;
  final Map<String, AgreementProductModel> products;
  bool isExpanded;
  List<dynamic> serviceDay;
  String email;
  int focBottles;
  int mfocBottles;
  int filledFiveGallonBottle;
  String trn;
  Map<String, dynamic>? lostProductsNotGiven;
  Map<String, dynamic>? petBottleProducts;
  String? productStatus;
  final List<CouponData> couponData;
  String? referralByName;
  String? referralByStaffType;

  ServiceAgreementModelForSalesman({
    required this.agreementId,
    required this.billId,
    required this.customerId,
    required this.customerCode,
    required this.customerName,
    required this.customerPhone,
    required this.agreementType,
    required this.buildingName,
    required this.buildingNumber,
    required this.buildingId,
    required this.region,
    required this.landMark,
    required this.roomNumber,
    required this.route,
    required this.floor,
    required this.addedDate,
    FiveGallonBottleModel? fiveGallonBottle,
    required this.products,
    required this.isExpanded,
    required this.totalPrice,
    required this.totalBillAmount,
    required this.totalSalesAmount,
    required this.serviceDay,
    required this.email,
    required this.focBottles,
    required this.mfocBottles,
    required this.filledFiveGallonBottle,
    required this.trn,
    this.lostProductsNotGiven,
    this.petBottleProducts,
    this.productStatus,
    this.couponData = const [],
    this.referralByName = '',
    this.referralByStaffType = '',
  }) : fiveGallonBottle = fiveGallonBottle ??
      FiveGallonBottleModel(
        deposit: 0,
        facility: 0,
        totalPrice: 0,
        totalCount: 0,
        depositPrice: 0,
        facilityPrice: 0,
      );

  factory ServiceAgreementModelForSalesman.fromCustomerModel(
      CustomerDetailsModel order,String agreementType, String agreementId) {

    final convertedProducts = <String, AgreementProductModel>{};
    order.products.forEach((key, value) {
      if (value is ProductsModel) {
        // Convert ProductsModel to AgreementProductModel
        convertedProducts[key] = AgreementProductModel.fromMap(value.toMap());
      }
    });

    return ServiceAgreementModelForSalesman(
      agreementId: agreementId,
      billId: order.enquiryId,
      customerId: order.customerId,
      customerCode: order.customerCode,
      customerName: order.customerName,
      customerPhone: order.customerPhone,
      agreementType: agreementType,
      buildingName: order.buildingName,
      buildingNumber: order.buildingNumber,
      buildingId: order.buildingId,
      region: order.region,
      landMark: order.landMark,
      roomNumber: order.roomNumber,
      route: order.route,
      floor: order.floor,
      addedDate: order.createdAt ?? DateTime.now(),
      fiveGallonBottle: order.fiveGallonBottle,
      // products: (order.products as Map<String, dynamic>? ?? {})
      //     .map((key, value) =>
      //     MapEntry(key, AgreementProductModel.fromMap(value))),
      products: convertedProducts,
      isExpanded: false,
      totalPrice: order.customerPrice,
      totalBillAmount: order.customerPrice,
      totalSalesAmount: order.customerPrice,
      serviceDay: order.serviceDay,
      email: order.email,
      focBottles:0,
      mfocBottles: 0,
      filledFiveGallonBottle:0,
      trn: order.trnNumber,
      lostProductsNotGiven: null,
      petBottleProducts: order.petBottleProducts,
      productStatus: null,
      couponData: const [],
      referralByName: order.referralByName,
      referralByStaffType: order.referralByStaffType,
    );
  }
  factory ServiceAgreementModelForSalesman.fromMap(Map<String, dynamic> map) {
    print("fromMap - TOTAL_BILL_AMOUNT: ${map["TOTAL_BILL_AMOUNT"]}");

    // The Firestore document stores some "extra" FOC/MFOC counters at the top level,
    // while `FiveGallonBottleModel.fromMap` expects them inside the `FIVE_GALLON_BOTTLE` map.
    // Merge them in so UI/PDF that reads `fiveGallonBottle.focExtra/mFocExtra` can render correctly.
    final Map<String, dynamic> fiveGallonBottleMap =
        Map<String, dynamic>.from((map["FIVE_GALLON_BOTTLE"] as Map?) ?? {});
    fiveGallonBottleMap.putIfAbsent(
      'EXTRA_APPROVED_FOC_COUNT',
      () => map['EXTRA_APPROVED_FOC_COUNT'] ?? map['FOC_BOTTLES'] ?? 0,
    );
    fiveGallonBottleMap.putIfAbsent(
      'EXTRA_APPROVED_MFOC_COUNT',
      () => map['EXTRA_APPROVED_MFOC_COUNT'] ??
          map['APPROVED_MARKETING_FOC_BOTTLES'] ??
          map['M_FOC_BOTTLES'] ??
          0,
    );

    // Extract COUPON_DATA
    List<CouponData> couponDataList = [];
    if (map["COUPON_DATA"] != null && map["COUPON_DATA"] is Map) {
      Map<String, dynamic> couponMap =
          Map<String, dynamic>.from(map["COUPON_DATA"]);
      couponMap.forEach((couponId, couponDataMap) {
        couponDataList.add(
          CouponData.fromMap(
              couponId, Map<String, dynamic>.from(couponDataMap)),
        );
      });
    }

    FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel.fromMap(fiveGallonBottleMap);
    if (fiveGallonBottle.depositPrice == 0.0) {
      double fallbackDepositPrice = 0.0;
      if (map['DEPOSIT_PRICE'] != null) {
        fallbackDepositPrice = (map['DEPOSIT_PRICE'] as num).toDouble();
      } else if (map['DEPOSIT_HOLDINGS'] != null && map['DEPOSIT_HOLDINGS'] is Map) {
        final holdings = map['DEPOSIT_HOLDINGS'] as Map;
        if (holdings.isNotEmpty) {
          final firstHolding = holdings.values.first;
          if (firstHolding is Map && firstHolding['unitPrice'] != null) {
            fallbackDepositPrice = (firstHolding['unitPrice'] as num).toDouble();
          }
        }
      }
      if (fallbackDepositPrice > 0.0) {
        fiveGallonBottle = fiveGallonBottle.copyWith(depositPrice: fallbackDepositPrice);
      }
    }

    return ServiceAgreementModelForSalesman(
      billId: map["BILL_ID"] ?? '',
      customerId: map["CUSTOMER_ID"] ?? '',
      customerCode: map["CUSTOMER_CODE"] ?? '',
      customerName: map["CUSTOMER_NAME"] ?? '',
      customerPhone: map["CUSTOMER_PHONE"] ?? '',
      agreementType: map["AGREEMENT_TYPE"] ?? '',
      buildingName: map["BUILDING_NAME"] ?? '',
      buildingNumber: map["BUILDING_NUMBER"] ?? '',
      buildingId: map["BUILDING_ID"] ?? '',
      region: map["REGION"] ?? '',
      landMark: map["LANDMARK"] ?? '',
      roomNumber: map["ROOM_NUMBER"] ?? '',
      route: map["ROUTE_NUMBER"] ?? '',
      floor: map["FLOOR"] ?? '',
      addedDate: map["ADDED_BY_DATE"] is String
          ? DateTime.parse(map["ADDED_BY_DATE"])
          : map["ADDED_BY_DATE"] is DateTime
          ? map["ADDED_BY_DATE"]
          : map["ADDED_BY_DATE"]?.toDate(),
      fiveGallonBottle: fiveGallonBottle,
      products: (map["PRODUCTS"] as Map<String, dynamic>? ?? {})
          .map((key, value) =>
          MapEntry(key, AgreementProductModel.fromMap(value))),
      isExpanded: false,
      totalPrice: (map["TOTAL_PRICE"] ?? 0).toDouble(),
      totalBillAmount: map["TOTAL_BILL_AMOUNT"] != null
          ? (map["TOTAL_BILL_AMOUNT"] is int
          ? (map["TOTAL_BILL_AMOUNT"] as int).toDouble()
          : (map["TOTAL_BILL_AMOUNT"] as num).toDouble())
          : 0.0,
      totalSalesAmount: map["TOTAL_SALES_AMOUNT"] != null
          ? (map["TOTAL_SALES_AMOUNT"] is int
          ? (map["TOTAL_SALES_AMOUNT"] as int).toDouble()
          : (map["TOTAL_SALES_AMOUNT"] as num).toDouble())
          : 0.0,
      serviceDay: map["DELIVERY_DAY"] is List ? map["DELIVERY_DAY"] : (map["DELIVERY_DAY"] is String ? map["DELIVERY_DAY"].toString().split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList() : []),
      email: map["EMAIL_ID"] ?? '',
      focBottles: map["FOC_BOTTLES"] ?? 0,
      mfocBottles: map["APPROVED_MARKETING_FOC_BOTTLES"] ??
          map["M_FOC_BOTTLES"] ??
          map["EXTRA_APPROVED_MFOC_COUNT"] ??
          0,
      filledFiveGallonBottle: map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
      agreementId: map["AGREEMENT_ID"]??"",
      trn: map["TRN_NUMBER"]??'',
      lostProductsNotGiven: map["LOST_PRODUCTS_NOT_GIVEN"] as Map<String, dynamic>?,
      petBottleProducts: map["PET_BOTTLE_PRODUCTS"] as Map<String, dynamic>?,
      productStatus: map['PRODUCT_STATUS']?.toString(),
      couponData: couponDataList,
      referralByName: (map['REFERAL_BY_NAME'] ?? map['referalByName'] ?? map['REFERRAL_BY_NAME'] ?? map['referralByName'] ?? '').toString(),
      referralByStaffType: (map['REFERAL_BY_STAFF_TYPE'] ?? map['referalByStaffType'] ?? map['REFERRAL_BY_STAFF_TYPE'] ?? map['referralByStaffType'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "AGREEMENT_ID":agreementId,
      "BILL_ID": billId,
      "CUSTOMER_ID": customerId,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_PHONE": customerPhone,
      "AGREEMENT_TYPE": agreementType,
      "BUILDING_NAME": buildingName,
      "BUILDING_NUMBER": buildingNumber,
      "BUILDING_ID": buildingId,
      "REGION": region,
      "LANDMARK": landMark,
      "ROOM_NUMBER": roomNumber,
      "ROUTE_NUMBER": route,
      "FLOOR": floor,
      "ADDED_BY_DATE": addedDate,
      if (referralByName != null && referralByName!.isNotEmpty) "REFERAL_BY_NAME": referralByName,
      if (referralByStaffType != null && referralByStaffType!.isNotEmpty) "REFERAL_BY_STAFF_TYPE": referralByStaffType,
      "FIVE_GALLON_BOTTLE": fiveGallonBottle.toMap(),
      // ✅ Convert back to map<String,dynamic>
      "PRODUCTS": {
        for (var entry in products.entries) entry.key: entry.value.toMap(),
      },
      "TOTAL_PRICE": totalPrice,
      "TOTAL_BILL_AMOUNT": totalBillAmount,
      "TOTAL_SALES_AMOUNT": totalSalesAmount,
      "DELIVERY_DAY": serviceDay,
      "EMAIL_ID": email,
      "FOC_BOTTLES": focBottles,
      if (lostProductsNotGiven != null) "LOST_PRODUCTS_NOT_GIVEN": lostProductsNotGiven,
      if (petBottleProducts != null) "PET_BOTTLE_PRODUCTS": petBottleProducts,
      if (productStatus != null) "PRODUCT_STATUS": productStatus,
      "COUPON_DATA": {
        for (var item in couponData) item.couponId: {
          'NAME': item.name,
          'IMAGE_URL': item.imageUrl,
          'PRICE': item.price,
          'OFFER_PRICE': item.offerPrice,
          'NUMBER_OF_BOTTLES': item.numberOfBottles,
          'OFFER': item.offer,
          'QUANTITY': item.quantity,
          'PRODUCT_ID': item.productId,
          'REGION': item.region,
          'SYMBOL': item.symbol,
        },
      },
    };
  }
}

class AgreementProductModel {
  final String agreementType;
  final String billId;
  final String productId;
  final String productName;
  final String imageUrl;
  final double price;
  final double? originalPrice;
  final int quantity;
  final String? plans;
  final String? productCategory;
  final int lostQuantity;
  final String productStatus;
  final double? couponPrice;
  AgreementProductModel({
    required this.agreementType,
    required this.billId,
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.price,
    this.originalPrice,
    required this.quantity,
    this.plans,
    this.productCategory,
    this.lostQuantity = 0,
    this.productStatus = "Stand By",
    this.couponPrice,
  });

  factory AgreementProductModel.fromMap(Map<String, dynamic> map) {
    return AgreementProductModel(
      agreementType: map['AGREEMENT_TYPE'] ?? '',
      billId: map['BILL_ID'] ?? '',
      productId: map['PRODUCT_ID'] ?? '',
      productName: map['NAME'] ?? '',
      imageUrl: map['IMAGE_URL'] ?? '',
      price: (map['PRICE'] ?? 0).toDouble(),
      originalPrice: map['ORIGINAL_PRICE'] != null
          ? (map['ORIGINAL_PRICE']).toDouble()
          : null,
      quantity: map['QUANTITY'] ?? 0,
      plans: map['PLAN']??"",
      productCategory: map['CATEGORY']??"",
      lostQuantity: map['LOST_QUANTITY'] ?? 0,
      productStatus: map['PRODUCT_STATUS'] ?? "Stand By",
      couponPrice: map['COUPON_PRICE'] != null ? (map['COUPON_PRICE'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'AGREEMENT_TYPE': agreementType,
      'BILL_ID': billId,
      'PRODUCT_ID': productId,
      'NAME': productName,
      'IMAGE_URL': imageUrl,
      'PRICE': price,
      if (originalPrice != null) 'ORIGINAL_PRICE': originalPrice,
      'QUANTITY': quantity,
      'PLAN': plans,
      'CATEGORY': productCategory,
      'LOST_QUANTITY': lostQuantity,
      'PRODUCT_STATUS': productStatus,
      if (couponPrice != null) 'COUPON_PRICE': couponPrice,
    };
  }
}


class PhoneOrderModelForSalesManager{
  String billId;
  String customerId;
  String customerName;
  String customerPhone;
  String agreementType;
  String buildingName;
  String buildingNumber;
  String buildingId;
  String landMark;
  String region;
  String roomNumber;
  String route;
  String floor;
  DateTime addedDate;
  double totalPrice;
int fiveGallonBottle;
  final Map<String, dynamic> products;
  bool isExpanded;
  List<dynamic>  serviceDay;
  String  email;
  int  focBottles;
  PhoneOrderModelForSalesManager({
      required this.billId,
      required this.customerId,
      required this.customerName,
      required this.customerPhone,
      required this.agreementType,
      required this.buildingName,
      required this.buildingNumber,
      required this.buildingId,
      required this.region,
      required this.landMark,
      required this.roomNumber,
      required this.route,
      required this.floor,
      required this.addedDate,
required this.fiveGallonBottle,
  required this.products,
  required this.isExpanded,
  required this.totalPrice,
  required this.serviceDay,
  required this.email,
  required this.focBottles,
});}

class ActivityModelForCustomer{
  String docId;
  String customerId;
  String customerName;
  String customerPhone;
String activityType;
String remark;
String mainIssue;
String shiftLocation;
  DateTime addedDate;
  DateTime vacationToDate;
  DateTime vacationFromDate;
  int fiveGallonBottle;

  ActivityModelForCustomer({
      required this.docId,
      required this.customerId,
      required this.customerName,
      required this.customerPhone,
      required this.activityType,
      required this.remark,
      required this.mainIssue,
      required this.shiftLocation,
      required this.addedDate,
      required this.vacationToDate,
      required this.vacationFromDate,
      required this.fiveGallonBottle,

});}

class DepositTierHolding {
  final double unitPrice;
  int availableQuantity;
  int selectedReturnQty;

  DepositTierHolding({
    required this.unitPrice,
    required this.availableQuantity,
    this.selectedReturnQty = 0,
  });

  double get totalRefundAmount => selectedReturnQty * unitPrice;
}

