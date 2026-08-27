import 'package:flutter/material.dart';

class ReportFilterModel {
  final DateTimeRange? dateRange;

  final String? route;
  final String? serviceDay;
  final String? location;
  final String? staff;
  final String? product;

  final String? region;
  final String? customerType;
  final String? staffType;

  // Building Details
  final String? buildingName;
  final String? buildingNumber;

  // Others & Consumption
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
  final String? dsrBottles;
  final String? price;

  const ReportFilterModel({
    this.dateRange,
    this.route,
    this.serviceDay,
    this.location,
    this.staff,
    this.product,
    this.region,
    this.customerType,
    this.staffType,
    this.buildingName,
    this.buildingNumber,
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
    this.dsrBottles,
    this.price,
  });

  bool get hasAnyFilter =>
      dateRange != null ||
      route != null ||
      (serviceDay != null && serviceDay!.isNotEmpty) ||
      location != null ||
      staff != null ||
      product != null ||
      region != null ||
      customerType != null ||
      staffType != null ||
      buildingName != null ||
      buildingNumber != null ||
      isPetBottleCustomer ||
      isPetBottleFoc ||
      isMfoc ||
      isFoc ||
      consumptionBottle != null ||
      createdDateRange != null ||
      purchaseDateRange != null ||
      dsrBottles != null ||
      price != null;
}
