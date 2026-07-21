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
      }) {
    if (base64Image != null && base64Image.isNotEmpty) {
      try {
        final Uint8List bytes = base64Decode(base64Image);
        salesManPhoto = MemoryImage(bytes);
      } catch (_) {
        salesManPhoto = null;
      }
    } else {
      salesManPhoto = null;
    }
  }
}

