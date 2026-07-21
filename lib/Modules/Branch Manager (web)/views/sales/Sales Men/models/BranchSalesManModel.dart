import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';

class BranchSalesManModel {
  String docId;
  String staffId;
  String staffName;
  String staffPhone;
  List<String> routeNumber;
  List<String> routeIds;
  String region;
  String regionId;
  bool searchType;
  double creditLimit;
  String staffJobRole;
  String empID;
  String emaratesID;
  String section;
  MemoryImage? salesManPhoto;

  String vacationFrom;
  String vacationTo;

  BranchSalesManModel(
      this.docId,
      this.staffId,
      this.staffName,
      this.staffPhone,
      this.routeNumber,
      this.routeIds,
      this.region,
      this.regionId,
      this.searchType,
      this.creditLimit,
      this.staffJobRole,
      this.empID,
      this.emaratesID,
      this.section,
      {
        String? base64Image,
        this.vacationFrom = '',
        this.vacationTo = '',
      }) {
    if (base64Image != null && base64Image.isNotEmpty) {
      try {
        final Uint8List bytes = base64Decode(base64Image);
        salesManPhoto = MemoryImage(bytes);
      } catch (_) {
        salesManPhoto = null; // fallback if decoding fails
      }
    } else {
      salesManPhoto = null;
    }
  }
}


class BranchManagerDetails{
  String id;
  String name;
  String phoneNumber;
  String staffRegion;
  BranchManagerDetails(this.id,this.name,this.phoneNumber,this.staffRegion);
}
