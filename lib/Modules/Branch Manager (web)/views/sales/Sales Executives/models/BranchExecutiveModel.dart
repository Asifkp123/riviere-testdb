import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';

class BranchWiseExcecutiveModel {
  String id;
  String name;
  String empID;
  String phoneNumber;
  String routeNo;
  String emiratesID;
  String regionID;
  String regionName;
  String jobRole;


  String vacationFrom;
  String vacationTo;

  List<String> routeList = [];
  String userId = '';

  MemoryImage? salesManPhoto;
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

  BranchWiseExcecutiveModel(
      this.id,
      this.name,
      this.empID,
      this.phoneNumber,
      this.routeNo,
      this.emiratesID,
      this.regionID,
      this.regionName,
      this.jobRole, {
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
        salesManPhoto = null;
      }
    } else {
      salesManPhoto = null;
    }
  }
}

