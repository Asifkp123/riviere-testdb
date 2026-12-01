import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../../SalesManager/modalClass/coupenModel.dart';
import '../../Salesman/models/serviceAgreement_model.dart';

class CustomerDetailsModel {
  final String? agreementID;
  final String addedByName;
  final String? addedById;
  final String? addedByPhone;
  final String? addedByType;
  final String enquiryId;
  final String customerId;
  final String customerCode;
  final String customerName;
  final String customerPhone;
  final List<dynamic> customerPhoneNumbers;
  final String classification;
  final String isBachelor;
  final String isExistingCustomer;
  final String isPetBottleCustomer;
  final String isCreditCustomer;
  final String approvedCreditCustomer;
  final String creditCustomerStatus;
  final double customerPrice;
  final String customerType;
  final String buildingName;
  final String buildingNumber;
  final String buildingId;
  final String location;
  final String region;
  final String regionId;
  final String route;
  final String routeId;
  final String floor;
  final String roomNumber;
  final DateTime? followUpDate;
  final String whatsappNumber;
  final String email;
  final String buildingLocation;
  final String trnNumber;
  final String streetName;
  final String mainRoad;
  final String landMark;
  final List<dynamic> serviceDay;
  final double latitude;
  final double longitude;
  final int requiredBottles;
  final int noOfDispensers;
  final String previousSupplier;
  final String previousSupplierId;
  final double currentPrice;
  final int weeklyConsumption;
  String dndStatus;
  final String remarks;
  final String authorityName;
  final String designation;
  final String staffPhone;
  final String paymentMode;
  final String paymentTerm;
  final String creditLimit;
  final List<dynamic> paymentType;
  final String customerStatus;
  final String dbStatus;
  final DateTime? vacationFrom;
  final DateTime? vacationTo;
  final String vacationRemarks;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? joinedDate;
  final DateTime? customerJoinedDate;
  final List<FollowUpHistoryModel> followUpHistoryList;
  final FiveGallonBottleModel fiveGallonBottle;
  final Map<String, dynamic> products;
  final Map<String, dynamic> oldProducts;
  final Map<String, dynamic> coupons;
  double totalAmount;
  int dsrBottles;
  int approvedFocBottles;
  final DateTime? lastServiceDate;
  final DateTime? inActiveDate;
  final DateTime? activeDate;
  final String? section;
  final int? focBottlesCount;
  bool? enableDndStatus;
  final String? customerTaxCategory;
  final String? poNumber;
  double totalVatAmount;
  final String? priceChangeStatus;
  final int? marketingFocBottlesCount;
  final int? approvedMarketingFocBottles;
  final String? marketingFocStatus;
  final String? sameCustomerStatus;
  final List<CouponDetailModel> couponDetails;
  String? extraRequestedStatus;
  int? extraRequestedCount;
  int? extraApprovedFocCount;
  int? extraRequestedMFOCCount;
  final Map<String, dynamic> petBottleProducts;
  final String? productStatus;
  final String orderStatus;
  final String oneTimeCustomer;
  final String isNewCustomerEnquiry;
  final dynamic transactionImage;
  final dynamic confirmedImage;
  final String referralCode;
  final String referralByName;
  final String referralByStaffType;
  final bool isLandline;
  final bool isNew;
  CustomerDetailsModel({
    required this.agreementID,
    required this.addedByName,
    required this.enquiryId,
    required this.customerId,
    required this.customerCode,
    required this.customerName,
    required this.customerPhone,
    required this.customerPhoneNumbers,
    this.transactionImage,
    this.confirmedImage,
    this.referralCode = '',
    this.referralByName = '',
    this.referralByStaffType = '',
    this.isLandline = false,
    this.addedById,
    this.addedByType,
    this.addedByPhone,
    this.classification = 'Residence Customer',
    this.isBachelor = 'NO',
    this.isExistingCustomer = 'NO',
    this.isPetBottleCustomer = 'NO',
    this.isCreditCustomer = 'NO',
    this.approvedCreditCustomer = 'NO',
    this.creditCustomerStatus = '',
    this.customerPrice = 0.0,
    this.customerType = '',
    this.buildingName = '',
    this.buildingNumber = '',
    this.buildingId = '',
    this.location = '',
    this.region = '',
    required this.regionId,
    this.route = '',
    this.routeId = '',
    this.floor = '',
    this.roomNumber = '',
    this.followUpDate,
    this.whatsappNumber = '',
    this.email = '',
    this.buildingLocation = '',
    this.trnNumber = '',
    this.streetName = '',
    this.mainRoad = '',
    this.landMark = '',
    this.serviceDay = const [],
    this.latitude = 0,
    this.longitude = 0,
    this.requiredBottles = 0,
    this.noOfDispensers = 0,
    this.previousSupplier = '',
    this.previousSupplierId = '',
    this.currentPrice = 0,
    this.weeklyConsumption = 0,
    this.dndStatus = '',
    this.remarks = '',
    this.authorityName = '',
    this.designation = '',
    this.staffPhone = '',
    this.paymentMode = '',
    this.paymentTerm = '',
    this.creditLimit = '',
    this.paymentType = const [],
    this.customerStatus = '',
    this.dbStatus = '',
    this.vacationFrom,
    this.vacationTo,
    this.vacationRemarks = '',
    this.createdAt,
    this.updatedAt,
    this.joinedDate,
    this.customerJoinedDate,
    required this.followUpHistoryList,
    required this.fiveGallonBottle,
    this.products = const {},
    this.oldProducts = const {},
    this.coupons = const {},
    this.totalAmount = 0,
    this.dsrBottles = 0,
    this.approvedFocBottles = 0,
    this.lastServiceDate,
    this.inActiveDate,
    this.activeDate,
    this.section,
    this.focBottlesCount,
    this.enableDndStatus,
    this.customerTaxCategory,
    this.poNumber,
    required this.totalVatAmount,
    this.priceChangeStatus,
    this.marketingFocBottlesCount,
    this.approvedMarketingFocBottles,
    this.marketingFocStatus,
    this.sameCustomerStatus,
    this.couponDetails = const [],
    this.extraRequestedStatus,
    this.extraRequestedCount,
    this.extraApprovedFocCount,
    this.extraRequestedMFOCCount,
    this.petBottleProducts = const {},
    this.productStatus,
    this.orderStatus = '',
    this.oneTimeCustomer = '',
    this.isNewCustomerEnquiry = '',
    this.isNew = false,

  });

  factory CustomerDetailsModel.fromAgreement(
      ServiceAgreementModelForSalesman order) {
    return CustomerDetailsModel(
      agreementID: order.agreementId,
      addedByName: "",
      enquiryId: '',
      customerId: order.customerId,
      customerCode: order.customerCode,
      customerName: order.customerName,
      customerPhone: order.customerPhone,
      customerPhoneNumbers: [],
      regionId: order.region,
      buildingName: order.buildingName,
      buildingNumber: order.buildingNumber,
      buildingId: order.buildingId,
      route: order.route,
      routeId: '',
      floor: order.floor,
      roomNumber: order.roomNumber,
      dndStatus: "",
      customerStatus: "",
      dbStatus: "",
      followUpHistoryList: [],
      fiveGallonBottle: order.fiveGallonBottle,
      products: order.products,
      createdAt: order.addedDate,
      joinedDate: order.addedDate,
      customerJoinedDate: order.addedDate,
      email: order.email,
      followUpDate: order.addedDate.add(const Duration(days: 7)),
      serviceDay: _parseList(order.serviceDay),
      landMark: order.landMark,
      requiredBottles: 0,
      customerPrice: 0,
      customerType: '',
      totalAmount: 0,
      totalVatAmount: 0,
      sameCustomerStatus: "",
      petBottleProducts: order.petBottleProducts ?? {},
      orderStatus: '',
      isNewCustomerEnquiry: '',
      isLandline: false,
    );
  }

  factory CustomerDetailsModel.dummy() {
    return CustomerDetailsModel(
        agreementID: "${DateTime.now().millisecondsSinceEpoch.toString()}",
        addedByName: 'John Smith',
        enquiryId: 'ENQ-20250311-001',
        customerId: 'CUST-0012345',
        customerCode: 'CUST-0012345',
        customerName: 'Ahmed Al Mansouri',
        customerPhone: '+97150123456',
        customerPhoneNumbers: [],
        classification: 'Residence Customer',
        isBachelor: 'NO',
        isExistingCustomer: 'NO',
        isPetBottleCustomer: 'NO',
        isCreditCustomer: 'NO',
        approvedCreditCustomer: 'NO',
        creditCustomerStatus: '',
        customerPrice: 15.5,
        customerType: 'Pet Bottle Customer',
        buildingName: 'Al Fattan Tower',
        buildingNumber: 'B-123',
        buildingId: '123456790',
        location: 'Dubai Marina',
        region: 'Dubai',
        route: 'Marina Route 3',
        routeId: '15252523',
        floor: '15',
        roomNumber: '1503',
        followUpDate: DateTime.now().add(const Duration(days: 7)),
        whatsappNumber: '+97150123456',
        email: 'ahmed.mansouri@example.com',
        buildingLocation: 'Marina Walk',
        trnNumber: '0',
        streetName: 'Marina Promenade',
        mainRoad: 'Sheikh Zayed Road',
        landMark: 'Near Marina Mall',
        serviceDay: ['_'],
        latitude: 25.0657,
        longitude: 55.1417,
        requiredBottles: 8,
        noOfDispensers: 2,
        previousSupplier: 'Aqua Fresh',
        previousSupplierId: 'Aqua Fresh',
        currentPrice: 16.0,
        weeklyConsumption: 10,
        dndStatus: 'NO',
        remarks: 'Customer prefers delivery before 10 AM',
        authorityName: 'Fatima Hassan',
        isLandline: false,
        designation: 'Office Manager',
        staffPhone: '+97150789101',
        paymentMode: 'Card',
        paymentTerm: 'Monthly',
        creditLimit: '2000',
        paymentType: ['Cash'],
        customerStatus: 'Active',
        dbStatus: 'Active',
        vacationFrom: DateTime.now().add(const Duration(days: 10)),
        vacationTo: DateTime.now().add(const Duration(days: 20)),
        vacationRemarks: 'Customer on vacation',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        joinedDate: DateTime.now(),
        customerJoinedDate: DateTime.now(),
        followUpHistoryList: [
          FollowUpHistoryModel(
            'Initial contact made. Customer interested in our service',
            DateTime.now(),
            DateTime.now(),
          ),
        ],
        fiveGallonBottle: FiveGallonBottleModel(
          deposit: 2,
          facility: 2,
          totalPrice: 140.0,
          totalCount: 8.0,
          depositPrice: 50.0,
          facilityPrice: 40.0,
          totalVatAmount: 143.5,
        ),
        products: {
          'product1': ProductsModel(
            productId: '123456789',
            productName: '5 Gallon Water Bottle',
            price: 15.5,
            quantity: 8,
            plans: 'Weekly',
            originalPrice: 10.0,
          ),
        },
        coupons: {
          'coupon1': CouponModel(
            couponId: 'COUP001',
            qty: 1,
            name: 'New Customer Discount',
            price: 15.5,
            symbol: 'AED',
            offerPrice: 14.0,
            offer: 152,
            region: 'Dubai',
            offerPercentage: '10',
            isSelected: true,
            couponVatAmountTotal: 10,
          ),
        },
        totalAmount: 124.0,
        dsrBottles: 1,
        approvedFocBottles: 0,
        regionId: 'R1739871714485000',
        lastServiceDate: DateTime.now(),
        inActiveDate: DateTime.now(),
        section: "Section A",
        totalVatAmount: 0,
        petBottleProducts: const {},
        orderStatus: '');
  }

  // ✅ FIXED copyWith - now includes extraRequestedStatus and extraRequestedCount
  CustomerDetailsModel copyWith({
    String? agreementID,
    String? addedByName,
    String? addedById,
    String? addedByPhone,
    String? addedByType,
    String? enquiryId,
    String? customerId,
    String? customerCode,
    String? name,
    String? phone,
    List<dynamic>? customerPhoneNumbers,
    String? classification,
    String? isBachelor,
    String? isExistingCustomer,
    String? isPetBottleCustomer,
    String? isCreditCustomer,
    String? approvedCreditCustomer,
    String? creditCustomerStatus,
    double? customerPrice,
    String? customerType,
    String? buildingName,
    String? buildingNumber,
    String? buildingId,
    String? location,
    String? region,
    String? regionId,
    String? route,
    String? routeId,
    String? floor,
    String? roomNumber,
    DateTime? followUpDate,
    String? whatsappNumber,
    String? email,
    String? buildingLocation,
    String? trnNumber,
    String? streetName,
    String? mainRoad,
    String? landMark,
    List<dynamic>? serviceDay,
    double? latitude,
    double? longitude,
    int? requiredBottles,
    int? noOfDispensers,
    String? previousSupplier,
    String? previousSupplierId,
    double? currentPrice,
    int? weeklyConsumption,
    String? dndStatus,
    String? remarks,
    String? authorityName,
    String? designation,
    String? staffPhone,
    String? paymentMode,
    String? paymentTerm,
    String? creditLimit,
    List<dynamic>? paymentType,
    String? customerStatus,
    String? dbStatus,
    DateTime? vacationFrom,
    DateTime? vacationTo,
    String? vacationRemarks,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? joinedDate,
    DateTime? customerJoinedDate,
    List<FollowUpHistoryModel>? followUpHistoryList,
    FiveGallonBottleModel? fiveGallonBottle,
    Map<String, dynamic>? products,
    Map<String, dynamic>? coupons,
    double? totalAmount,
    int? dsrBottles,
    int? approvedFocBottles,
    DateTime? lastServiceDate,
    DateTime? inActiveDate,
    final String? section,
    final int? focBottlesCount,
    bool? enableDndStatus,
    String? poNumber,
    String? customerTaxCategory,
    double? totalVatAmount,
    String? priceChangeStatus,
    int? marketingFocBottlesCount,
    int? approvedMarketingFocBottles,
    String? marketingFocStatus,
    String? sameCustomerStatus,
    String? extraRequestedStatus, // ✅ ADDED
    int? extraRequestedCount, // ✅ ADDED
    int? extraApprovedFocCount, // ✅ ADDED
    int? extraRequestedMFOCCount,
    Map<String, dynamic>? petBottleProducts,
    String? orderStatus,
    String? isNewCustomerEnquiry,
    String? referralCode,
    String? referralByName,
    String? referralByStaffType,
    bool? isLandline,
    bool? isNew,
  }) {
    return CustomerDetailsModel(
      agreementID: agreementID ?? this.agreementID,
      addedByName: addedByName ?? this.addedByName,
      addedById: addedById ?? this.addedById,
      addedByPhone: addedByPhone ?? this.addedByPhone,
      addedByType: addedByType ?? this.addedByType,
      enquiryId: enquiryId ?? this.enquiryId,
      customerId: customerId ?? this.customerId,
      customerCode: customerCode ?? this.customerCode,
      customerName: name ?? this.customerName,
      customerPhone: phone ?? this.customerPhone,
      customerPhoneNumbers: customerPhoneNumbers ?? this.customerPhoneNumbers,
      classification: classification ?? this.classification,
      isBachelor: isBachelor ?? this.isBachelor,
      isExistingCustomer: isExistingCustomer ?? this.isExistingCustomer,
      isPetBottleCustomer: isPetBottleCustomer ?? this.isPetBottleCustomer,
      isCreditCustomer: isCreditCustomer ?? this.isCreditCustomer,
      approvedCreditCustomer:
          approvedCreditCustomer ?? this.approvedCreditCustomer,
      creditCustomerStatus: creditCustomerStatus ?? this.creditCustomerStatus,
      customerPrice: customerPrice ?? this.customerPrice,
      customerType: customerType ?? this.customerType,
      buildingName: buildingName ?? this.buildingName,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      buildingId: buildingId ?? this.buildingId,
      location: location ?? this.location,
      region: region ?? this.region,
      regionId: regionId ?? this.regionId,
      route: route ?? this.route,
      routeId: routeId ?? this.routeId,
      floor: floor ?? this.floor,
      roomNumber: roomNumber ?? this.roomNumber,
      followUpDate: followUpDate ?? this.followUpDate,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      email: email ?? this.email,
      buildingLocation: buildingLocation ?? this.buildingLocation,
      trnNumber: trnNumber ?? this.trnNumber,
      streetName: streetName ?? this.streetName,
      mainRoad: mainRoad ?? this.mainRoad,
      landMark: landMark ?? this.landMark,
      serviceDay: serviceDay ?? this.serviceDay,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      requiredBottles: requiredBottles ?? this.requiredBottles,
      noOfDispensers: noOfDispensers ?? this.noOfDispensers,
      previousSupplier: previousSupplier ?? this.previousSupplier,
      previousSupplierId: previousSupplierId ?? this.previousSupplierId,
      currentPrice: currentPrice ?? this.currentPrice,
      weeklyConsumption: weeklyConsumption ?? this.weeklyConsumption,
      dndStatus: dndStatus ?? this.dndStatus,
      remarks: remarks ?? this.remarks,
      authorityName: authorityName ?? this.authorityName,
      designation: designation ?? this.designation,
      staffPhone: staffPhone ?? this.staffPhone,
      paymentMode: paymentMode ?? this.paymentMode,
      paymentTerm: paymentTerm ?? this.paymentTerm,
      creditLimit: creditLimit ?? this.creditLimit,
      paymentType: paymentType ?? this.paymentType,
      customerStatus: customerStatus ?? this.customerStatus,
      dbStatus: dbStatus ?? this.dbStatus,
      vacationFrom: vacationFrom ?? this.vacationFrom,
      vacationTo: vacationTo ?? this.vacationTo,
      vacationRemarks: vacationRemarks ?? this.vacationRemarks,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      joinedDate: joinedDate ?? this.joinedDate,
      customerJoinedDate: customerJoinedDate ?? this.customerJoinedDate,
      followUpHistoryList:
          followUpHistoryList ?? List.from(this.followUpHistoryList),
      fiveGallonBottle: fiveGallonBottle ?? this.fiveGallonBottle,
      products: products != null ? Map.from(products) : Map.from(this.products),
      coupons: coupons != null ? Map.from(coupons) : Map.from(this.coupons),
      totalAmount: totalAmount ?? this.totalAmount,
      dsrBottles: dsrBottles ?? this.dsrBottles,
      approvedFocBottles: approvedFocBottles ?? this.approvedFocBottles,
      lastServiceDate: lastServiceDate ?? this.lastServiceDate,
      inActiveDate: inActiveDate ?? this.inActiveDate,
      section: section ?? this.section,
      focBottlesCount: focBottlesCount ?? this.focBottlesCount,
      enableDndStatus: enableDndStatus ?? this.enableDndStatus,
      poNumber: poNumber ?? this.poNumber,
      customerTaxCategory: customerTaxCategory ?? this.customerTaxCategory,
      totalVatAmount: totalVatAmount ?? this.totalVatAmount,
      priceChangeStatus: priceChangeStatus ?? this.priceChangeStatus,
      marketingFocBottlesCount:
          marketingFocBottlesCount ?? this.marketingFocBottlesCount,
      approvedMarketingFocBottles:
          approvedMarketingFocBottles ?? this.approvedMarketingFocBottles,
      marketingFocStatus: marketingFocStatus ?? this.marketingFocStatus,
      sameCustomerStatus: sameCustomerStatus ?? this.sameCustomerStatus,
      extraRequestedStatus:
          extraRequestedStatus ?? this.extraRequestedStatus, // ✅ FIXED
      extraRequestedCount:
          extraRequestedCount ?? this.extraRequestedCount, // ✅ FIXED
      extraApprovedFocCount:
          extraApprovedFocCount ?? this.extraApprovedFocCount, // ✅ FIXED
      extraRequestedMFOCCount:
          extraRequestedMFOCCount ?? this.extraRequestedMFOCCount, // ✅ FIXED
      petBottleProducts: petBottleProducts ?? this.petBottleProducts,
      orderStatus: orderStatus ?? this.orderStatus,
      isNewCustomerEnquiry: isNewCustomerEnquiry ?? this.isNewCustomerEnquiry,
      referralCode: referralCode ?? this.referralCode,
      referralByName: referralByName ?? this.referralByName,
      referralByStaffType: referralByStaffType ?? this.referralByStaffType,
      isLandline: isLandline ?? this.isLandline,
      isNew: isNew ?? this.isNew,
    );
  }

  CustomerDetailsModel clone() {
    final List<FollowUpHistoryModel> clonedFollowUpHistory = followUpHistoryList
        .map((history) => FollowUpHistoryModel(
              history.remark,
              DateTime.fromMillisecondsSinceEpoch(
                  history.followUpDate.millisecondsSinceEpoch),
              DateTime.fromMillisecondsSinceEpoch(
                  history.addedDate.millisecondsSinceEpoch),
            ))
        .toList();

    FiveGallonBottleModel clonedFiveGallonBottle = FiveGallonBottleModel(
      deposit: fiveGallonBottle.deposit,
      facility: fiveGallonBottle.facility,
      totalPrice: fiveGallonBottle.totalPrice,
      totalCount: fiveGallonBottle.totalCount,
      depositPrice: fiveGallonBottle.depositPrice,
      facilityPrice: fiveGallonBottle.facilityPrice,
      totalVatAmount: fiveGallonBottle.totalVatAmount,
    );

    final Map<String, dynamic> clonedProducts = {};
    products.forEach((key, value) {
      if (value is ProductsModel) {
        clonedProducts[key] = ProductsModel(
            productId: value.productId,
            productName: value.productName,
            price: value.price,
            productImage: value.productImage,
            quantity: value.quantity,
            plans: value.plans,
            originalPrice: value.originalPrice,
            piecesCount: value.piecesCount);




      }
    });

    final Map<String, dynamic> clonedCoupons = {};
    coupons.forEach((key, value) {
      if (value is CouponModel) {
        clonedCoupons[key] = CouponModel(
          qty: value.qty,
          couponId: value.couponId,
          name: value.name,
          price: value.price,
          symbol: value.symbol,
          offerPrice: value.offerPrice,
          offer: value.offer,
          region: value.region,
          offerPercentage: value.offerPercentage,
          isSelected: value.isSelected,
          couponVatAmountTotal: value.couponVatAmountTotal,
          imageUrl: value.imageUrl,
          leafCount: value.leafCount,
          usedLeafCount: value.usedLeafCount,
        );
      }
    });

    return CustomerDetailsModel(
      agreementID: agreementID,
      addedByName: addedByName,
      addedById: addedById,
      addedByPhone: addedByPhone,
      addedByType: addedByType,
      enquiryId: enquiryId,
      customerId: customerId,
      customerCode: customerCode,
      customerName: customerName,
      customerPhone: customerPhone,
      customerPhoneNumbers: customerPhoneNumbers,
      classification: classification,
      isBachelor: isBachelor,
      isExistingCustomer: isExistingCustomer,
      isPetBottleCustomer: isPetBottleCustomer,
      isCreditCustomer: isCreditCustomer,
      approvedCreditCustomer: approvedCreditCustomer,
      creditCustomerStatus: creditCustomerStatus,
      customerPrice: customerPrice,
      customerType: customerType,
      buildingName: buildingName,
      buildingNumber: buildingNumber,
      buildingId: buildingId,
      location: location,
      region: region,
      regionId: regionId,
      route: route,
      routeId: routeId,
      floor: floor,
      roomNumber: roomNumber,
      followUpDate: followUpDate != null
          ? DateTime.fromMillisecondsSinceEpoch(
              followUpDate!.millisecondsSinceEpoch)
          : null,
      whatsappNumber: whatsappNumber,
      email: email,
      buildingLocation: buildingLocation,
      trnNumber: trnNumber,
      streetName: streetName,
      mainRoad: mainRoad,
      landMark: landMark,
      serviceDay: serviceDay,
      latitude: latitude,
      longitude: longitude,
      requiredBottles: requiredBottles,
      noOfDispensers: noOfDispensers,
      previousSupplier: previousSupplier,
      previousSupplierId: previousSupplierId,
      currentPrice: currentPrice,
      weeklyConsumption: weeklyConsumption,
      dndStatus: dndStatus,
      remarks: remarks,
      authorityName: authorityName,
      designation: designation,
      staffPhone: staffPhone,
      paymentMode: paymentMode,
      paymentTerm: paymentTerm,
      creditLimit: creditLimit,
      paymentType: paymentType,
      customerStatus: customerStatus,
      dbStatus: dbStatus,
      vacationFrom: vacationFrom != null
          ? DateTime.fromMillisecondsSinceEpoch(
              vacationFrom!.millisecondsSinceEpoch)
          : null,
      vacationTo: vacationTo != null
          ? DateTime.fromMillisecondsSinceEpoch(
              vacationTo!.millisecondsSinceEpoch)
          : null,
      vacationRemarks: vacationRemarks,
      createdAt: createdAt != null
          ? DateTime.fromMillisecondsSinceEpoch(
              createdAt!.millisecondsSinceEpoch)
          : null,
      updatedAt: updatedAt != null
          ? DateTime.fromMillisecondsSinceEpoch(
              updatedAt!.millisecondsSinceEpoch)
          : null,
      joinedDate: joinedDate != null
          ? DateTime.fromMillisecondsSinceEpoch(
              joinedDate!.millisecondsSinceEpoch)
          : null,
      customerJoinedDate: customerJoinedDate != null
          ? DateTime.fromMillisecondsSinceEpoch(
              customerJoinedDate!.millisecondsSinceEpoch)
          : null,
      followUpHistoryList: clonedFollowUpHistory,
      fiveGallonBottle: clonedFiveGallonBottle,
      products: clonedProducts,
      coupons: clonedCoupons,
      totalAmount: totalAmount,
      dsrBottles: dsrBottles,
      approvedFocBottles: approvedFocBottles,
      lastServiceDate: lastServiceDate != null
          ? DateTime.fromMillisecondsSinceEpoch(
              lastServiceDate!.millisecondsSinceEpoch)
          : null,
      inActiveDate: inActiveDate != null
          ? DateTime.fromMillisecondsSinceEpoch(
              inActiveDate!.millisecondsSinceEpoch)
          : null,
      section: section,
      enableDndStatus: enableDndStatus,
      poNumber: poNumber,
      totalVatAmount: totalVatAmount,
      priceChangeStatus: priceChangeStatus,
      marketingFocBottlesCount: marketingFocBottlesCount,
      approvedMarketingFocBottles: approvedMarketingFocBottles,
      marketingFocStatus: marketingFocStatus,
      sameCustomerStatus: sameCustomerStatus,
      extraRequestedStatus: extraRequestedStatus, // ✅ ADDED
      extraRequestedCount: extraRequestedCount, // ✅ ADDED
      extraApprovedFocCount: extraApprovedFocCount, // ✅ ADDED
      extraRequestedMFOCCount: extraRequestedMFOCCount, // ✅ ADDED
      petBottleProducts: Map.from(petBottleProducts),
      orderStatus: orderStatus,
      isNewCustomerEnquiry: isNewCustomerEnquiry,
      referralCode: referralCode,
      referralByName: referralByName,
      referralByStaffType: referralByStaffType,
      isLandline: isLandline,
    );
  }

  static double _toDoubleSafe(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String && value.isNotEmpty) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }

  static int _toIntSafe(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static DateTime? _parseDateSafe(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is Map) {
      final sec = value['_seconds'] ??
          value['seconds'] ??
          value['_seconds_'] ??
          value['seconds_'];
      if (sec != null) {
        final secNum = num.tryParse(sec.toString()) ?? 0;
        final nano = value['_nanoseconds'] ?? value['nanoseconds'] ?? 0;
        final nanoNum = num.tryParse(nano.toString()) ?? 0;
        return DateTime.fromMillisecondsSinceEpoch(
            (secNum * 1000 + (nanoNum / 1000000)).round());
      }
    }
    if (value is int) {
      final ms = value < 10000000000 ? value * 1000 : value;
      return DateTime.fromMillisecondsSinceEpoch(ms);
    }
    if (value is double) {
      final ms = value < 10000000000 ? (value * 1000).toInt() : value.toInt();
      return DateTime.fromMillisecondsSinceEpoch(ms);
    }
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty ||
          trimmed.toLowerCase() == 'nil' ||
          trimmed.toLowerCase() == 'null' ||
          trimmed == '-') {
        return null;
      }

      // Check if string is purely numeric (epoch timestamp)
      final numericVal = int.tryParse(trimmed);
      if (numericVal != null) {
        final ms = numericVal < 10000000000 ? numericVal * 1000 : numericVal;
        return DateTime.fromMillisecondsSinceEpoch(ms);
      }

      // Try ISO 8601 (e.g. 2025-10-18, 2025-10-18T10:00:00Z)
      final parsedIso = DateTime.tryParse(trimmed);
      if (parsedIso != null) return parsedIso;

      // Extract the date part before any space or "T" or comma (e.g. "18/10/2025 05:00:47 PM")
      final datePart = trimmed.split(RegExp(r'[\s,T]'))[0].trim();

      if (datePart.contains('/')) {
        final parts = datePart.split('/');
        if (parts.length == 3) {
          final p0 = int.tryParse(parts[0].trim());
          final p1 = int.tryParse(parts[1].trim());
          final p2 = int.tryParse(parts[2].trim());
          if (p0 != null && p1 != null && p2 != null) {
            if (p0 > 1000) {
              // yyyy/MM/dd
              return DateTime(p0, p1, p2);
            } else {
              // dd/MM/yyyy or dd/MM/yy
              final year = p2 < 100 ? p2 + 2000 : p2;
              return DateTime(year, p1, p0);
            }
          }
        }
      }

      if (datePart.contains('-')) {
        final parts = datePart.split('-');
        if (parts.length == 3) {
          final p0 = int.tryParse(parts[0].trim());
          final p1 = int.tryParse(parts[1].trim());
          final p2 = int.tryParse(parts[2].trim());
          if (p0 != null && p1 != null && p2 != null) {
            if (p0 > 1000) {
              // yyyy-MM-dd
              return DateTime(p0, p1, p2);
            } else {
              // dd-MM-yyyy or dd-MM-yy
              final year = p2 < 100 ? p2 + 2000 : p2;
              return DateTime(year, p1, p0);
            }
          }
        }
      }

      final formats = [
        'dd/MM/yyyy',
        'd/M/yyyy',
        'dd-MM-yyyy',
        'd-M-yyyy',
        'dd/MM/yy',
        'dd-MM-yy',
        'MM/dd/yyyy',
        'd MMMM yyyy',
        'MMMM d, yyyy',
        'd MMM yyyy',
        'MMM d, yyyy',
      ];
      for (final fmt in formats) {
        try {
          return DateFormat(fmt).parseLoose(trimmed);
        } catch (_) {}
      }
    }
    return null;
  }

  factory CustomerDetailsModel.fromMap(Map<String, dynamic> map, String id) {
    print(map["EXTRA_FOC_REQUESTED"].toString() + ' LFRFRLFMRF ');
    print(map["EXTRA_FOC_REQUEST_STATUS"]);
    print(map["TOTAL_BILL_AMOUNT"]);
    print("fwjbhbghjfsbgfh");
    List<FollowUpHistoryModel> followUpHistory = [];
    String initialRemark = map['REMARKS']?.toString() ?? '';
    if (initialRemark.isEmpty) {
      initialRemark = 'Nil';
    }

    DateTime addedDate = DateTime.now();
    if (map['ADDED_DATE'] != null) {
      if (map['ADDED_DATE'] is Timestamp) {
        addedDate = (map['ADDED_DATE'] as Timestamp).toDate();
      } else if (map['ADDED_DATE'] is int) {
        addedDate = DateTime.fromMillisecondsSinceEpoch(map['ADDED_DATE']);
      }
    }

    DateTime followUpDate = addedDate.add(const Duration(days: 7));
    if (map['FOLLOW_UP_DATE'] != null) {
      if (map['FOLLOW_UP_DATE'] is Timestamp) {
        followUpDate = (map['FOLLOW_UP_DATE'] as Timestamp).toDate();
      } else if (map['FOLLOW_UP_DATE'] is int) {
        followUpDate = DateTime.fromMillisecondsSinceEpoch(map['FOLLOW_UP_DATE']);
      }
    }

    if (map['FOLLOWUP_HISTORY'] != null) {
      try {
        followUpHistory =
            (map['FOLLOWUP_HISTORY'] as List<dynamic>).map((item) {
          final itemMap = item as Map<String, dynamic>;
          
          DateTime dateVal = DateTime.now();
          if (itemMap['DATE'] != null) {
            dateVal = itemMap['DATE'] is Timestamp 
                ? (itemMap['DATE'] as Timestamp).toDate() 
                : DateTime.fromMillisecondsSinceEpoch(itemMap['DATE'] as int);
          }
          
          DateTime addedDateVal = DateTime.now();
          if (itemMap['ADDED_DATE'] != null) {
            addedDateVal = itemMap['ADDED_DATE'] is Timestamp 
                ? (itemMap['ADDED_DATE'] as Timestamp).toDate() 
                : DateTime.fromMillisecondsSinceEpoch(itemMap['ADDED_DATE'] as int);
          }

          return FollowUpHistoryModel(
            itemMap['REMARKS'] ?? '',
            dateVal,
            addedDateVal,
          );
        }).toList();
        followUpHistory.sort((b, a) => a.addedDate.compareTo(b.addedDate));
      } catch (e) {
        print('Error parsing FOLLOWUP_HISTORY: $e');
        followUpHistory = [];
      }
    }

    if (followUpHistory.isEmpty) {
      followUpHistory = [
        FollowUpHistoryModel(
          initialRemark,
          followUpDate,
          addedDate,
        )
      ];
    }

    FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
      deposit: 0,
      facility: 0,
      totalPrice: 0,
      totalCount: 0,
      depositPrice: 0,
      facilityPrice: 0,
      totalVatAmount: 0,
    );
    if (map['FIVE_GALLON_BOTTLE'] != null) {
      try {
        fiveGallonBottle = FiveGallonBottleModel.fromMap(
            map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>);
      } catch (e) {
        print('Error parsing FIVE_GALLON_BOTTLE: $e');
      }
    }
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

    List<CouponDetailModel> couponDetails = [];
    if (map['COUPON_DETAILS'] != null) {
      try {
        couponDetails = (map['COUPON_DETAILS'] as List<dynamic>)
            .map((e) => CouponDetailModel.fromMap(e as Map<String, dynamic>))
            .toList();
      } catch (e) {
        print('Error parsing COUPON_DETAILS: $e');
      }
    }

    Map<String, dynamic> products = {};
    if (map['PRODUCTS'] != null) {
      try {
        final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
        productsMap.forEach((key, value) {
          products[key] = ProductsModel.fromMap(value as Map<String, dynamic>);
        });
      } catch (e) {
        print('Error parsing PRODUCTS: $e');
      }
    }
    Map<String, dynamic> oldProducts = {};
    if (map['PRE_PRODUCTS'] != null) {
      try {
        final productsMap = map['PRE_PRODUCTS'] as Map<String, dynamic>;
        productsMap.forEach((key, value) {
          products[key] = ProductsModel.fromMap(value as Map<String, dynamic>);
        });
      } catch (e) {
        print('Error parsing PRE_PRODUCTS: $e');
      }
    }

    Map<String, dynamic> petBottleProducts = {};
    if (map['PET_BOTTLE_PRODUCTS'] != null) {
      try {
        final petMap = map['PET_BOTTLE_PRODUCTS'] as Map<String, dynamic>;
        petMap.forEach((key, value) {
          petBottleProducts[key] =
              ProductsModel.fromMap(value as Map<String, dynamic>);
        });
      } catch (e) {
        print('Error parsing PET_BOTTLE_PRODUCTS: $e');
      }
    }

    Map<String, CouponModel> coupons = {};

    return CustomerDetailsModel(
      agreementID: map["AGREEMENT_ID"] ??
          "${DateTime.now().millisecondsSinceEpoch.toString()}",
      addedByName: map['ADDED_BY_NAME'] ?? '',
      addedById: map['ADDED_BY_ID']?.toString() ?? '',
      addedByType: map['ADDED_ADMIN_TYPE'] ?? '',
      enquiryId: map['ENQUIRY_ID'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      customerCode: map['CUSTOMER_CODE'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      customerPhone: map['CUSTOMER_PHONE'] ?? "",
      customerPhoneNumbers: map['CUSTOMER_PHONE_NUMBERS'] ?? [],
      classification: map["CUSTOMER_CATEGORY"] == "Residence"
          ? "Residence Customer"
          : map["CUSTOMER_CATEGORY"] == "shop"
              ? "Shop"
              : map["CUSTOMER_CATEGORY"] ?? 'Residence Customer',
      customerType: map['CUSTOMER_TYPE']?.toString() ?? '',
      isBachelor: map['CUSTOMER_BACHELOR'] ?? 'NO',
      isExistingCustomer: map['CUSTOMER_EXISTING_CUSTOMER'] ?? 'NO',
      isPetBottleCustomer: map['PET_BOTTLE_CUSTOMER'] ?? 'NO',
      isCreditCustomer: map['CREDIT_CUSTOMER'] ?? 'NO',
      approvedCreditCustomer: map['APPROVED_CREDIT_CUSTOMER'] ?? 'NO',
      creditCustomerStatus: map['CREDIT_CUSTOMER_STATUS'] ?? '',
      customerPrice: _toDoubleSafe(map['CUSTOMER_PRICE']),
      buildingName: (map['BUILDING_NAME'] != null &&
              map['BUILDING_NAME'].toString().trim().isNotEmpty &&
              map['BUILDING_NAME'].toString().trim().toUpperCase() != 'NIL')
          ? map['BUILDING_NAME'].toString().trim()
          : (map['BUILDING_NAME_LOWERCASE'] != null &&
                  map['BUILDING_NAME_LOWERCASE'].toString().trim().isNotEmpty &&
                  map['BUILDING_NAME_LOWERCASE'].toString().trim().toUpperCase() != 'NIL')
              ? map['BUILDING_NAME_LOWERCASE'].toString().trim()
              : '',
      buildingNumber: map['BUILDING_NUMBER']?.toString() ?? '',
      buildingId: map['BUILDING_ID']?.toString() ?? '',
      location: (map['LOCATION'] != null &&
              map['LOCATION'].toString().trim().isNotEmpty)
          ? map['LOCATION'].toString().trim()
          : (map['BUILDING_LOCATION'] != null &&
                  map['BUILDING_LOCATION'].toString().trim().isNotEmpty)
              ? map['BUILDING_LOCATION'].toString().trim()
              : (map['LOCATION_LOWERCASE']?.toString().trim() ?? ''),
      region: map['REGION'] ?? '',
      route: (map['ROUTE_NUMBER'] != null &&
              map['ROUTE_NUMBER'].toString().trim().isNotEmpty)
          ? map['ROUTE_NUMBER'].toString().trim()
          : (map['ROUTE']?.toString().trim() ?? ''),
      routeId: (map['ROUTE_ID'] != null &&
              map['ROUTE_ID'].toString().trim().isNotEmpty)
          ? map['ROUTE_ID'].toString().trim()
          : (map['ASSIGNED_ROUTE_ID']?.toString().trim() ?? ''),
      floor: map['FLOOR'] ?? '',
      roomNumber: map['ROOM_NUMBER'] ?? '',
      followUpDate: map['FOLLOW_UP_DATE'] != null
          ? (map['FOLLOW_UP_DATE'] is Timestamp
              ? (map['FOLLOW_UP_DATE'] as Timestamp).toDate()
              : map['FOLLOW_UP_DATE'] is DateTime
                  ? map['FOLLOW_UP_DATE'] as DateTime
                  : null)
          : null,
      whatsappNumber: (map['WHATSAPP_NUMBER'] != null &&
              map['WHATSAPP_NUMBER'].toString().trim().isNotEmpty)
          ? map['WHATSAPP_NUMBER'].toString().trim()
          : (map['CUSTOMER_WHATSAP'] != null &&
                  map['CUSTOMER_WHATSAP'].toString().trim().isNotEmpty)
              ? map['CUSTOMER_WHATSAP'].toString().trim()
              : (map['CUSTOMER_WHATSAPP_NUMBERS'] is List &&
                      (map['CUSTOMER_WHATSAPP_NUMBERS'] as List).isNotEmpty)
                  ? map['CUSTOMER_WHATSAPP_NUMBERS'][0].toString().trim()
                  : '',
      email: (map['EMAIL_ID'] != null &&
              map['EMAIL_ID'].toString().trim().isNotEmpty)
          ? map['EMAIL_ID'].toString().trim()
          : (map['EMAIL'] != null && map['EMAIL'].toString().trim().isNotEmpty)
              ? map['EMAIL'].toString().trim()
              : (map['CUSTOMER_EMAIL'] != null &&
                      map['CUSTOMER_EMAIL'].toString().trim().isNotEmpty)
                  ? map['CUSTOMER_EMAIL'].toString().trim()
                  : (map['EMAIL_ID_LOWERCASE']?.toString().trim() ?? ''),
      buildingLocation: (map['BUILDING_LOCATION'] != null &&
              map['BUILDING_LOCATION'].toString().trim().isNotEmpty)
          ? map['BUILDING_LOCATION'].toString().trim()
          : (map['LOCATION']?.toString().trim() ?? ''),
      trnNumber: map['TRN_NUMBER'] ?? '',
      streetName: map['STREET_NAME'] ?? '',
      mainRoad: map['MAIN_ROAD'] ?? '',
      landMark: (map['LAND_MARK'] != null && map['LAND_MARK'].toString().trim().isNotEmpty)
          ? map['LAND_MARK'].toString().trim()
          : (map['LANDMARK'] != null && map['LANDMARK'].toString().trim().isNotEmpty)
              ? map['LANDMARK'].toString().trim()
              : (map['LAND_MARK_LOWERCASE']?.toString().trim() ??
                  map['LANDMARK_LOWERCASE']?.toString().trim() ??
                  ''),
      serviceDay: _parseList(map['DELIVERY_DAYS'] ??
          map['DELIVERY_DAY'] ??
          map['SERVICE_DAYS'] ??
          map['SERVICE_DAY']),
      latitude: _toDoubleSafe(map['LATITUDE']),
      longitude: _toDoubleSafe(map['LONGITUDE']),
      requiredBottles: _toIntSafe(map['REQUIRED_BOTTLES']),
      noOfDispensers: _toIntSafe(map['NUMBER_OF_DISPENSER']),
      previousSupplier: map['CURRENT_SUPPLIER'] ?? '',
      previousSupplierId: map['CURRENT_SUPPLIER_ID'] ?? '',
      currentPrice: _toDoubleSafe(map['CURRENT_PRICE']),
      weeklyConsumption: _toIntSafe(map['CURRENT_WEEKLY_CONSUMPTION']),
      dndStatus: map['DND_STATUS'] ?? '',
      remarks: map['REMARKS'] ?? '',
      authorityName: map['AUTHORITY_NAME'] ?? '',
      designation: map['DESIGNATION'] ?? '',
      staffPhone: map['STAFF_PHONE'] ?? '',
      paymentMode: map['PAYMENT_MODE'] ?? '',
      paymentTerm: map['PAYMENT_TERM'] ?? '',
      creditLimit: map['CREDIT_LIMIT'] ?? '',
      paymentType: _parseList(map['PAYMENT_TYPE']),
      customerStatus: map['CUSTOMER_STATUS'] ?? '',
      dbStatus: map['STATUS'] ?? '',
      vacationFrom: map['VACATION_FROM'] != null
          ? (map['VACATION_FROM'] is Timestamp
              ? (map['VACATION_FROM'] as Timestamp).toDate()
              : map['VACATION_FROM'] is DateTime
                  ? map['VACATION_FROM'] as DateTime
                  : null)
          : null,
      vacationTo: map['VACATION_TO'] != null
          ? (map['VACATION_TO'] is Timestamp
              ? (map['VACATION_TO'] as Timestamp).toDate()
              : map['VACATION_TO'] is DateTime
                  ? map['VACATION_TO'] as DateTime
                  : null)
          : null,
      vacationRemarks: map['VACATION_REMARKS'] ?? '',
      createdAt: map['ADDED_DATE'] != null
          ? (map['ADDED_DATE'] is Timestamp
              ? (map['ADDED_DATE'] as Timestamp).toDate()
              : map['ADDED_DATE'] is DateTime
                  ? map['ADDED_DATE'] as DateTime
                  : null)
          : null,
      joinedDate: _parseDateSafe(map['JOINED_DATE']),
      customerJoinedDate: _parseDateSafe(map['CUSTOMER_JOINED_DATE']),
      updatedAt: map['FOLLOW_UP_DATE'] != null
          ? (map['FOLLOW_UP_DATE'] is Timestamp
              ? (map['FOLLOW_UP_DATE'] as Timestamp).toDate()
              : map['FOLLOW_UP_DATE'] is DateTime
                  ? map['FOLLOW_UP_DATE'] as DateTime
                  : null)
          : null,
      followUpHistoryList: followUpHistory ?? [],
      fiveGallonBottle: fiveGallonBottle,
      products: products,
      oldProducts: oldProducts,
      coupons: coupons,
      totalAmount: _toDoubleSafe(map['TOTAL_AMOUNT']),
      dsrBottles: _toIntSafe(map["DSR_BOTTLES"] ?? 0),
      approvedFocBottles: _toIntSafe(map["APPROVED_FOC_BOTTLES"]),
      regionId: map['REGION_ID'] ?? '',
      lastServiceDate: map['LAST_SERVICE_DATE'] != null
          ? (map['LAST_SERVICE_DATE'] is Timestamp
              ? (map['LAST_SERVICE_DATE'] as Timestamp).toDate()
              : map['LAST_SERVICE_DATE'] is DateTime
                  ? map['LAST_SERVICE_DATE'] as DateTime
                  : null)
          : null,
      inActiveDate: _parseDateSafe(map['INACTIVE_DATE'] ??
          map['inactiveDate'] ??
          map['INACTIVE_DATE_MILLIS'] ??
          map['inactiveDateMillis'] ??
          map['inactive_date']),
      activeDate: (map['REACTIVE_DATE'] ?? map['ACTIVE_DATE']) != null
          ? ((map['REACTIVE_DATE'] ?? map['ACTIVE_DATE']) is Timestamp
              ? ((map['REACTIVE_DATE'] ?? map['ACTIVE_DATE']) as Timestamp).toDate()
              : (map['REACTIVE_DATE'] ?? map['ACTIVE_DATE']) is DateTime
                  ? (map['REACTIVE_DATE'] ?? map['ACTIVE_DATE']) as DateTime
                  : null)
          : null,
      section: map["SECTION"] ?? "",
      focBottlesCount: map["NUMBER_OF_FOC_BOTTLES"] ?? 0,
      enableDndStatus: (map["DND_STATUS"] ?? "") == "YES" ? true : false,
      customerTaxCategory: map['CUSTOMER_TAX_CATEGORY'] ?? 'INCLUDING',
      poNumber: map['PO_NUMBER'] ?? '-',
      totalVatAmount: _toDoubleSafe(map['VAT_AMOUNT']),
      priceChangeStatus: map['PRICE_CHANGE_STATUS'] ?? '',
      marketingFocBottlesCount:
          _toIntSafe(map['NUMBER_OF_MARKETING_FOC_BOTTLES']),
      approvedMarketingFocBottles:
          _toIntSafe(map['APPROVED_MARKETING_FOC_BOTTLES']),
      marketingFocStatus: map['MARKETING_FOC_STATUS'] ?? '',
      sameCustomerStatus: map['SAME_CUSTOMER_STATUS'] ?? '',
      couponDetails: couponDetails,
      extraRequestedStatus: map['EXTRA_FOC_REQUEST_STATUS'] ?? 'NO',
      extraRequestedCount: (map['EXTRA_FOC_REQUESTED'] as num?)?.toInt() ?? 0,
      extraApprovedFocCount:
          (map['EXTRA_APPROVED_FOC_COUNT'] as num?)?.toInt() ?? 0,
      extraRequestedMFOCCount:
          (map['EXTRA_MFOC_REQUESTED'] as num?)?.toInt() ?? 0,
      petBottleProducts: petBottleProducts,
      productStatus: map['PRODUCT_STATUS'] ?? '',
      orderStatus: map['ORDER_STATUS'] ?? '',
      oneTimeCustomer: map['ONE_TIME_CUSTOMER'] ?? 'NO',
      isNewCustomerEnquiry: map['IS_NEW_CUSTOMER_ENQUIRY'] ?? 'NO',
      transactionImage: map['TRANSACTION_IMAGE'],
      confirmedImage: map['CONFIRMED_IMAGE'] ?? map['CONFIRMED_IMAGE_URL'],
      referralCode: (map['REFERRAL_CODE'] ?? '').toString(),
      referralByName: (map['REFERAL_BY_NAME'] ?? '').toString(),
      referralByStaffType: (map['REFERAL_BY_STAFF_TYPE'] ?? '').toString(),
      isLandline: map['IS_LANDLINE'] == true,
      isNew: map['IS_NEW'] == true || map['IS_NEW']?.toString().toUpperCase() == 'TRUE',
    );
  }

  static List<dynamic> _parseList(dynamic value) {
    if (value == null) return [];
    if (value is List) return value;
    if (value is String) {
      if (value.isEmpty) return [];
      return value
          .split(', ')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    return value != null ? [value.toString()] : [];
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> productsMap = {};
    products.forEach((key, value) {
      productsMap[key] = value.toMap();
    });
    return {
      'ADDED_BY_NAME': addedByName,
      'ENQUIRY_ID': enquiryId,
      'CUSTOMER_ID': customerId,
      'CUSTOMER_CODE': customerCode,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_PHONE_NUMBERS': customerPhoneNumbers,
      'CUSTOMER_CATEGORY': classification,
      'CUSTOMER_BACHELOR': isBachelor,
      'CUSTOMER_EXISTING_CUSTOMER': isExistingCustomer,
      'PET_BOTTLE_CUSTOMER': isPetBottleCustomer,
      'CREDIT_CUSTOMER': isCreditCustomer,
      'APPROVED_CREDIT_CUSTOMER': approvedCreditCustomer,
      'CREDIT_CUSTOMER_STATUS': creditCustomerStatus,
      'CUSTOMER_PRICE': customerPrice,
      'CUSTOMER_TYPE': customerType,
      'BUILDING_NAME': buildingName,
      'BUILDING_NUMBER': buildingNumber,
      'BUILDING_ID': buildingId,
      'LOCATION': location,
      'REGION': region,
      'ROUTE_NUMBER': route,
      'ROUTE_ID': routeId,
      'FLOOR': floor,
      'ROOM_NUMBER': roomNumber,
      'FOLLOW_UP_DATE':
          followUpDate != null ? Timestamp.fromDate(followUpDate!) : null,
      'WHATSAPP_NUMBER': whatsappNumber,
      'EMAIL_ID': email,
      'BUILDING_LOCATION': buildingLocation,
      'TRN_NUMBER': trnNumber,
      'STREET_NAME': streetName,
      'MAIN_ROAD': mainRoad,
      'LAND_MARK': landMark,
      'DELIVERY_DAY': serviceDay,
      'LATITUDE': latitude,
      'LONGITUDE': longitude,
      'REQUIRED_BOTTLES': requiredBottles,
      'NUMBER_OF_DISPENSER': noOfDispensers,
      'CURRENT_SUPPLIER': previousSupplier,
      'CURRENT_SUPPLIER_ID': previousSupplierId,
      'CURRENT_PRICE': currentPrice,
      'CURRENT_WEEKLY_CONSUMPTION': weeklyConsumption,
      'DND_STATUS': dndStatus,
      'REMARKS': remarks,
      'AUTHORITY_NAME': authorityName,
      'DESIGNATION': designation,
      'STAFF_PHONE': staffPhone,
      'PAYMENT_MODE': paymentMode,
      'PAYMENT_TERM': paymentTerm,
      'CREDIT_LIMIT': creditLimit,
      'PAYMENT_TYPE': paymentType,
      'CUSTOMER_STATUS': customerStatus,
      'VACATION_FROM':
          vacationFrom != null ? Timestamp.fromDate(vacationFrom!) : null,
      'VACATION_TO':
          vacationTo != null ? Timestamp.fromDate(vacationTo!) : null,
      'VACATION_REMARKS': vacationRemarks,
      'ENQUIRY_DATE': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'JOINED_DATE':
          joinedDate != null ? Timestamp.fromDate(joinedDate!) : null,
      'CUSTOMER_JOINED_DATE': customerJoinedDate != null
          ? Timestamp.fromDate(customerJoinedDate!)
          : null,
      'FOLLOWUP_HISTORY': followUpHistoryList,
      'FIVE_GALLON_BOTTLE': fiveGallonBottle.toMap(),
      'PRODUCTS': products,
      'PRE_PRODUCTS': oldProducts,
      'TOTAL_AMOUNT': totalAmount,
      'DSR_BOTTLES': dsrBottles,
      'APPROVED_FOC_BOTTLES': approvedFocBottles,
      'INACTIVE_DATE': inActiveDate != null
          ? Timestamp.fromDate(inActiveDate!)
          : FieldValue.serverTimestamp(),
      "SECTION": section,
      "DND_STATUS": enableDndStatus! ? "YES" : "NO",
      "CUSTOMER_TAX_CATEGORY": customerTaxCategory,
      "PO_NUMBER": poNumber,
      'PRICE_CHANGE_STATUS': priceChangeStatus,
      'NUMBER_OF_MARKETING_FOC_BOTTLES': marketingFocBottlesCount,
      'APPROVED_MARKETING_FOC_BOTTLES': approvedMarketingFocBottles,
      'MARKETING_FOC_STATUS': marketingFocStatus,
      'SAME_CUSTOMER_STATUS': sameCustomerStatus,
      'EXTRA_FOC_REQUEST_STATUS': extraRequestedStatus ?? '',
      'EXTRA_APPROVED_FOC_COUNT': extraApprovedFocCount ?? 0,
      'EXTRA_MFOC_REQUESTED': extraRequestedMFOCCount ?? 0,
      'PET_BOTTLE_PRODUCTS': petBottleProducts,
      'PRODUCT_STATUS': productStatus,
      'ORDER_STATUS': orderStatus,
      'ONE_TIME_CUSTOMER': oneTimeCustomer,
      'IS_NEW_CUSTOMER_ENQUIRY': isNewCustomerEnquiry,
      'IS_NEW': isNew,
      'REFERRAL_CODE': referralCode,
    };
  }
}

class FollowUpHistoryModel {
  String remark;
  DateTime followUpDate;
  DateTime addedDate;

  FollowUpHistoryModel(
    this.remark,
    this.followUpDate,
    this.addedDate,
  );
}

class FiveGallonBottleModel {
  final int deposit;
  final int facility;
  final double totalVatAmount;
  final double totalPrice;
  final double totalCount;
  final double depositPrice;
  final double facilityPrice;
  final int lostFiveGallon;
  int? focExtra;
  int? mFocExtra;
  FiveGallonBottleModel({
    required this.deposit,
    required this.facility,
    required this.totalPrice,
    required this.totalCount,
    required this.depositPrice,
    required this.facilityPrice,
    this.totalVatAmount = 0,
    this.lostFiveGallon = 0,
    this.focExtra,
    this.mFocExtra,
  });

  factory FiveGallonBottleModel.fromMap(Map<String, dynamic> map) {
    return FiveGallonBottleModel(
      deposit: (map['DEPOSIT'] ?? 0).toInt(),
      facility: (map['FACILITY'] ?? 0).toInt(),
      totalVatAmount: (map['FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL'] ?? 0.0).toDouble(),
      totalPrice: (map['TOTAL_PRICE'] ?? 0.0).toDouble(),
      totalCount: (map['TOTAL_COUNT'] ?? 0.0).toDouble(),
      depositPrice: (map['DEPOSIT_PRICE'] ?? 0.0).toDouble(),
      facilityPrice: (map['FACILITY_PRICE'] ?? 0.0).toDouble(),
      lostFiveGallon: (map['LOST_FIVE_GALLON'] ?? 0).toInt(),
      focExtra: (map['EXTRA_APPROVED_FOC_COUNT'] ?? 0).toInt(),
      mFocExtra: (map['EXTRA_APPROVED_MFOC_COUNT'] ?? 0).toInt(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'DEPOSIT': deposit,
      'FACILITY': facility,
      'TOTAL_PRICE': totalPrice,
      'TOTAL_COUNT': totalCount,
      'DEPOSIT_PRICE': totalCount,
      'FACILITY_PRICE': totalCount,
      'LOST_FIVE_GALLON': lostFiveGallon,
    };
  }
  FiveGallonBottleModel copyWith({
    int? deposit,
    int? facility,
    double? totalVatAmount,
    double? totalPrice,
    double? totalCount,
    double? depositPrice,
    double? facilityPrice,
    int? lostFiveGallon,
    int? focExtra,
    int? mFocExtra,
  }) {
    return FiveGallonBottleModel(
      deposit: deposit ?? this.deposit,
      facility: facility ?? this.facility,
      totalVatAmount: totalVatAmount ?? this.totalVatAmount,
      totalPrice: totalPrice ?? this.totalPrice,
      totalCount: totalCount ?? this.totalCount,
      depositPrice: depositPrice ?? this.depositPrice,
      facilityPrice: facilityPrice ?? this.facilityPrice,
      lostFiveGallon: lostFiveGallon ?? this.lostFiveGallon,
      focExtra: focExtra ?? this.focExtra,
      mFocExtra: mFocExtra ?? this.mFocExtra,
    );
  }
}

class ProductsModel {
  final String productId;
  final String productName;
  final double price;
  final double originalPrice;
  int quantity;
  int focCount;
  String plans;
  String productImage;
  String productCategory;
  int salesCount;
  String agreementType;
  String returnProductId;
  String approvalStatus;
  String focApprovalStatus;
  final int salesQty;
  final int facilityQty;
  String productStatus;
  int? piecesCount;
  String taxType;
  ProductsModel({
    required this.productId,
    required this.productName,
    required this.price,
    required this.originalPrice,
    this.quantity = 0,
    this.focCount = 0,
    this.plans = '',
    this.productImage = '',
    this.productCategory = '',
    this.salesCount = 0,
    this.agreementType = '',
    this.returnProductId = '',
    this.approvalStatus = '',
    this.focApprovalStatus = '',
    this.salesQty = 0,
    this.facilityQty = 0,
    this.productStatus = '',
    this.piecesCount,
    this.taxType = '',
  });

  factory ProductsModel.fromMap(Map<String, dynamic> map) {
    return ProductsModel(
      productId: map['PRODUCT_ID'] as String? ?? '',
      productName: map['NAME'] as String? ?? '',
      price: (map['PRICE'] as num? ?? 0).toDouble(),
      quantity: (map['QUANTITY'] as num? ?? 0).toInt(),
      focCount:
          (map['FOC'] as num? ?? map['FOC_QUANTITY'] as num? ?? 0).toInt(),
      plans: map['PLAN'] as String? ?? '',
      productImage: map['IMAGE_URL'] as String? ?? '',
      productCategory: map['CATEGORY'] as String? ?? '',
      salesCount: 0,
      agreementType: map['AGREEMENT_TYPE'] as String? ?? '',
      returnProductId: map['RETURN_PRODUCT_ID'] as String? ?? '',
      approvalStatus: map['APPROVAL_STATUS'] as String? ?? '',
      focApprovalStatus: map['FOC_APPROVAL_STATUS'] as String? ?? '',
      salesQty: (map['SALE_QUANTITY'] ?? 0).toInt(),
      facilityQty: (map['FACILITY_QUANTITY'] ?? 0).toInt(),
      originalPrice: (map['ORIGINAL_PRICE'] as num? ?? 0).toDouble(),
      productStatus: map['PRODUCT_STATUS'] as String? ?? '',
      piecesCount: map['PIECES_COUNT'] != null ? (map['PIECES_COUNT'] as num).toInt() : null,
      taxType: map['PRODUCT_VAT_CATEGORY'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'PRODUCT_ID': productId,
      'NAME': productName,
      'PRICE': price,
      'ORIGINAL_PRICE': originalPrice,
      'QUANTITY': quantity,
      'FOC': focCount,
      'PLAN': plans,
      'IMAGE_URL': productImage,
      'CATEGORY': productCategory,
      'SALE_COUNT': salesCount,
      'AGREEMENT_TYPE': agreementType,
      'RETURN_PRODUCT_ID': returnProductId,
      'APPROVAL_STATUS': approvalStatus,
      'FOC_APPROVAL_STATUS': focApprovalStatus,
      'SALE_QUANTITY': salesQty,
      'FACILITY_QUANTITY': facilityQty,
      'PRODUCT_STATUS': productStatus,
      if (piecesCount != null) 'PIECES_COUNT': piecesCount,
    };
  }

  /// Creates a new instance with optional overrides
  ProductsModel copyWith({
    String? productId,
    String? productName,
    double? price,
    double? originalPrice,
    int? quantity,
    int? focCount,
    String? plans,
    String? productImage,
    String? category,
    int? saleCount,
    String? agreementType,
    String? returnProductId,
    int? piecesCount,
  }) {
    return ProductsModel(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      quantity: quantity ?? this.quantity,
      focCount: focCount ?? this.focCount,
      plans: plans ?? this.plans,
      productImage: productImage ?? this.productImage,
      productCategory: category ?? this.productCategory,
      salesCount: saleCount ?? this.salesCount,
      agreementType: agreementType ?? this.agreementType,
      returnProductId: returnProductId ?? this.returnProductId,
      approvalStatus: approvalStatus ?? this.approvalStatus,
      focApprovalStatus: focApprovalStatus ?? this.focApprovalStatus,
      piecesCount: piecesCount ?? this.piecesCount,
    );
  }

  /// Makes an exact clone (deep copy)
  ProductsModel copy() {
    return ProductsModel(
      productId: productId,
      productName: productName,
      price: price,
      originalPrice: originalPrice,
      quantity: quantity,
      focCount: focCount,
      plans: plans,
      productImage: productImage,
      productCategory: productCategory,
      salesCount: salesCount,
      agreementType: agreementType,
      piecesCount: piecesCount,
    );
  }
}

// class PhoneOrderProducts {
//   final String category;
//   final String name;
//   final double price;
//   final int quantity;
//   final double totalPrice;
//
//   PhoneOrderProducts({
//     required this.category,
//     required this.name,
//     required this.price,
//     required this.quantity,
//     required this.totalPrice,
//   });
//
//   factory PhoneOrderProducts.fromMap(Map<String, dynamic> map) {
//     return PhoneOrderProducts(
//       category: map['CATEGORY'] ?? '',
//       name: map['NAME'] ?? '',
//       price: (map['PRICE'] ?? 0).toDouble(),
//       quantity: map['QUANTITY'] ?? 0,
//       totalPrice: (map['TOTAL_PRICE'] ?? 0).toDouble(),
//     );
//   }
// }

class CouponDetailModel {
  final String couponId;
  final String couponName;
  final double leafPrice;
  final int redeemedCount;
  final double totalAmount;

  CouponDetailModel({
    required this.couponId,
    required this.couponName,
    required this.leafPrice,
    required this.redeemedCount,
    required this.totalAmount,
  });

  factory CouponDetailModel.fromMap(Map<String, dynamic> map) {
    return CouponDetailModel(
      couponId: map['coupon_id']?.toString() ?? '',
      couponName: map['coupon_name']?.toString() ?? '',
      leafPrice: (map['leaf_price'] ?? 0).toDouble(),
      redeemedCount: (map['redeemed_count'] ?? 0) is int
          ? map['redeemed_count']
          : (map['redeemed_count'] ?? 0).toInt(),
      totalAmount: (map['total_amount'] ?? 0).toDouble(),
    );
  }

  CouponDetailModel clone() => CouponDetailModel(
        couponId: couponId,
        couponName: couponName,
        leafPrice: leafPrice,
        redeemedCount: redeemedCount,
        totalAmount: totalAmount,
      );

  Map<String, dynamic> toMap() => {
        'coupon_id': couponId,
        'coupon_name': couponName,
        'leaf_price': leafPrice,
        'redeemed_count': redeemedCount,
        'total_amount': totalAmount,
      };
}

class PhoneOrderProducts {
  final String category;
  final String name;
  final double price;
  final int quantity;
  final double totalPrice;

  PhoneOrderProducts({
    required this.category,
    required this.name,
    required this.price,
    required this.quantity,
    required this.totalPrice,
  });

  factory PhoneOrderProducts.fromMap(Map<String, dynamic> map) {
    final price = (map['PRICE'] ?? 0).toDouble();
    final quantity = map['QUANTITY'] ?? 0;

    return PhoneOrderProducts(
      category: map['CATEGORY'] ?? '',
      name: map['NAME'] ?? '',
      price: price,
      quantity: quantity,
      totalPrice: map['TOTAL_PRICE'] != null
          ? (map['TOTAL_PRICE']).toDouble()
          : price * quantity,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'CATEGORY': category,
      'NAME': name,
      'PRICE': price,
      'QUANTITY': quantity,
      'TOTAL_PRICE': totalPrice,
    };
  }
}
