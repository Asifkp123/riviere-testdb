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
  bool isSpareStaff;
  bool isDeactivated;
  String status;

bool _isValidImageHeader(Uint8List bytes) {
  if (bytes.length < 4) return false;
  if (bytes[0] == 0xFF && bytes[1] == 0xD8 && bytes[2] == 0xFF) return true;
  if (bytes[0] == 0x89 && bytes[1] == 0x50 && bytes[2] == 0x4E && bytes[3] == 0x47) return true;
  if (bytes[0] == 0x47 && bytes[1] == 0x49 && bytes[2] == 0x46) return true;
  if (bytes[0] == 0x52 && bytes[1] == 0x49 && bytes[2] == 0x46 && bytes[3] == 0x46) return true;
  if (bytes[0] == 0x42 && bytes[1] == 0x4D) return true;
  return false;
}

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
        this.isSpareStaff = false,
        this.isDeactivated = false,
        this.status = '',
      }) {
    if (base64Image != null && base64Image.isNotEmpty) {
      try {
        final Uint8List bytes = base64Decode(base64Image);
        if (_isValidImageHeader(bytes)) {
          salesManPhoto = MemoryImage(bytes);
        } else {
          salesManPhoto = null;
        }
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
