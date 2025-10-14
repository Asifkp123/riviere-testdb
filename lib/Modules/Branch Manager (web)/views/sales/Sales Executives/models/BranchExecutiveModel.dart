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
  MemoryImage? salesManPhoto;

  BranchWiseExcecutiveModel(
      this.id,
      this.name,
      this.empID,
      this.phoneNumber,
      this.routeNo,
      this.emiratesID, {
        String? base64Image,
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
