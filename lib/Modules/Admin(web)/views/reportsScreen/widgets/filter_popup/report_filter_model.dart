import 'package:flutter/material.dart';

class ReportFilterModel {
  final DateTimeRange? dateRange;

  final String? route;
  final String? shiftedRoute;
  final String? serviceDay;
  final List<String> serviceDays;
  final String? location;
  final String? staff;
  final String? product;
  final String? customerName;
  final String? status;

  final String? region;
  final String? shiftedRegion;
  final String? customerType;
  final String? customerCategory;
  final String? staffType;
  final String? cancelType;
  final String? addedByStaffType;
  final String? addedByStaff;

  // Service Report Specific Filters
  final String? technicianName;
  final String? complaintType;
  final String? serviceStatus;
  final String? coolerCategory;
  final String? standbyStatus;

  // Building Details
  final String? buildingName;
  final String? buildingNumber;

  // Others & Consumption
  final bool isOneTimeCustomer;
  final bool isPetBottleCustomer;
  final bool isPetBottleFoc;
  final String? petBottleFocQty;
  final bool isMfoc;
  final String? mfocQty;
  final bool isFoc;
  final String? focQty;
  final String? consumptionBottle;
  final DateTimeRange? createdDateRange;
  final DateTimeRange? purchaseDateRange;
  final DateTimeRange? reactiveDateRange;
  final DateTimeRange? inactiveDateRange;
  final String? dsrBottles;
  final String? price;

  const ReportFilterModel({
    this.dateRange,
    this.route,
    this.shiftedRoute,
    this.serviceDay,
    this.serviceDays = const [],
    this.location,
    this.staff,
    this.product,
    this.customerName,
    this.status,
    this.region,
    this.shiftedRegion,
    this.customerType,
    this.customerCategory,
    this.staffType,
    this.cancelType,
    this.addedByStaffType,
    this.addedByStaff,
    this.technicianName,
    this.complaintType,
    this.serviceStatus,
    this.coolerCategory,
    this.standbyStatus,
    this.buildingName,
    this.buildingNumber,
    this.isOneTimeCustomer = false,
    this.isPetBottleCustomer = false,
    this.isPetBottleFoc = false,
    this.petBottleFocQty,
    this.isMfoc = false,
    this.mfocQty,
    this.isFoc = false,
    this.focQty,
    this.consumptionBottle,
    this.createdDateRange,
    this.purchaseDateRange,
    this.reactiveDateRange,
    this.inactiveDateRange,
    this.dsrBottles,
    this.price,
  });

  bool get hasAnyFilter =>
      dateRange != null ||
      route != null ||
      shiftedRoute != null ||
      (serviceDay != null && serviceDay!.isNotEmpty) ||
      serviceDays.isNotEmpty ||
      location != null ||
      staff != null ||
      product != null ||
      customerName != null ||
      status != null ||
      region != null ||
      shiftedRegion != null ||
      customerType != null ||
      customerCategory != null ||
      staffType != null ||
      (cancelType != null && cancelType!.isNotEmpty) ||
      addedByStaffType != null ||
      addedByStaff != null ||
      technicianName != null ||
      complaintType != null ||
      serviceStatus != null ||
      coolerCategory != null ||
      standbyStatus != null ||
      buildingName != null ||
      buildingNumber != null ||
      isOneTimeCustomer ||
      isPetBottleCustomer ||
      isPetBottleFoc ||
      isMfoc ||
      isFoc ||
      consumptionBottle != null ||
      createdDateRange != null ||
      purchaseDateRange != null ||
      reactiveDateRange != null ||
      inactiveDateRange != null ||
      dsrBottles != null ||
      price != null;

  ReportFilterModel copyWith({
    DateTimeRange? dateRange,
    String? route,
    String? shiftedRoute,
    String? serviceDay,
    List<String>? serviceDays,
    String? location,
    String? staff,
    String? product,
    String? customerName,
    String? status,
    String? region,
    String? shiftedRegion,
    String? customerType,
    String? customerCategory,
    String? staffType,
    String? cancelType,
    String? addedByStaffType,
    String? addedByStaff,
    String? technicianName,
    String? complaintType,
    String? serviceStatus,
    String? coolerCategory,
    String? standbyStatus,
    String? buildingName,
    String? buildingNumber,
    bool? isOneTimeCustomer,
    bool? isPetBottleCustomer,
    bool? isPetBottleFoc,
    String? petBottleFocQty,
    bool? isMfoc,
    String? mfocQty,
    bool? isFoc,
    String? focQty,
    String? consumptionBottle,
    DateTimeRange? createdDateRange,
    DateTimeRange? purchaseDateRange,
    DateTimeRange? reactiveDateRange,
    DateTimeRange? inactiveDateRange,
    String? dsrBottles,
    String? price,
  }) {
    return ReportFilterModel(
      dateRange: dateRange ?? this.dateRange,
      route: route ?? this.route,
      shiftedRoute: shiftedRoute ?? this.shiftedRoute,
      serviceDay: serviceDay ?? this.serviceDay,
      serviceDays: serviceDays ?? this.serviceDays,
      location: location ?? this.location,
      staff: staff ?? this.staff,
      product: product ?? this.product,
      customerName: customerName ?? this.customerName,
      status: status ?? this.status,
      region: region ?? this.region,
      shiftedRegion: shiftedRegion ?? this.shiftedRegion,
      customerType: customerType ?? this.customerType,
      customerCategory: customerCategory ?? this.customerCategory,
      staffType: staffType ?? this.staffType,
      cancelType: cancelType ?? this.cancelType,
      addedByStaffType: addedByStaffType ?? this.addedByStaffType,
      addedByStaff: addedByStaff ?? this.addedByStaff,
      technicianName: technicianName ?? this.technicianName,
      complaintType: complaintType ?? this.complaintType,
      serviceStatus: serviceStatus ?? this.serviceStatus,
      coolerCategory: coolerCategory ?? this.coolerCategory,
      standbyStatus: standbyStatus ?? this.standbyStatus,
      buildingName: buildingName ?? this.buildingName,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      isOneTimeCustomer: isOneTimeCustomer ?? this.isOneTimeCustomer,
      isPetBottleCustomer: isPetBottleCustomer ?? this.isPetBottleCustomer,
      isPetBottleFoc: isPetBottleFoc ?? this.isPetBottleFoc,
      petBottleFocQty: petBottleFocQty ?? this.petBottleFocQty,
      isMfoc: isMfoc ?? this.isMfoc,
      mfocQty: mfocQty ?? this.mfocQty,
      isFoc: isFoc ?? this.isFoc,
      focQty: focQty ?? this.focQty,
      consumptionBottle: consumptionBottle ?? this.consumptionBottle,
      createdDateRange: createdDateRange ?? this.createdDateRange,
      purchaseDateRange: purchaseDateRange ?? this.purchaseDateRange,
      reactiveDateRange: reactiveDateRange ?? this.reactiveDateRange,
      inactiveDateRange: inactiveDateRange ?? this.inactiveDateRange,
      dsrBottles: dsrBottles ?? this.dsrBottles,
      price: price ?? this.price,
    );
  }
}


