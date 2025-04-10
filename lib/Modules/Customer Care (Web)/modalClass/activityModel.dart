import 'dart:typed_data';

import 'package:riviere/Models/newProductModel.dart';

import 'modals.dart';


class ActivityModel{
  int sl;
  String id;
  String callType;
  String complaintBrief;
  String createdAt;
  String customerId;
  String customerMessage;
  String customerName;
  String customerPhoneNumber;
  String customerRegion;
  String customerRoute;
  String date;
  String forwardedById;
  String agentName;
  String issue;
  String role;
  String time;
  String customerBuildingName;
  String customerCategory;
  String customerDeliveryDay;
  String customerFloorNo;
  String customerRoomNo;
  String vacationFromDate;
  String vacationToDate;
  String assignedTo;
  String deliveryDay;
  String dsrShift;
  String landMark;
  String shiftedDate;
  String shiftedBuildingName;
  String shiftedBuildingNumber;
  String shiftedFloor;
  String shiftedLandmark;
  String shiftedRoomNo;
  String shiftedStreet;
  String shiftedRegion;
  String shiftedRoute;
  String dsrBottles;
  //new customer
  String location;
  String streetName;
  String mainRoad;
  String fiveGallon;
  String minidispenser;
  String bottleRack;
  String hotcoolDispenser;
  String deliveryDate;
  String customerStatus;
  String customerNextDeliveryDate;
  Uint8List? photo;
  String paymentType;
  String requiredBottles;

  String newRegion;
  String newRoute;
  String newCustomerCategory;
  String newBuildingName;
  String newCustomerName;
  List<SelectedProduct> productModel;
  bool urgentOrder;
  String phoneOrderDeliveryDate;
  String calledStatus;







  // String image;
  ActivityModel(
      this.sl,
      this.id,
      this.callType,
      this.complaintBrief,
      this.createdAt,
      this.customerId,
      this.customerMessage,
      this.customerName,
      this.customerPhoneNumber,
      this.customerRegion,
      this.customerRoute,
      this.date,
      this.forwardedById,
      this.agentName,
      this.issue,
      this.role,
      this.time,
      this.customerBuildingName,
      this.customerCategory,
      this.customerDeliveryDay,
      this.customerFloorNo,
      this.customerRoomNo,
      this.vacationFromDate,
      this.vacationToDate,
      this.assignedTo,
      this.deliveryDay,
      this.dsrShift,
      this.landMark,
      this.shiftedDate,
      this.shiftedBuildingName,
      this.shiftedBuildingNumber,
      this.shiftedFloor,
      this.shiftedLandmark,
      this.shiftedRoomNo,
      this.shiftedStreet,
      this.shiftedRegion,
      this.shiftedRoute,
      this.dsrBottles,

      this.location,
      this.streetName,
      this.mainRoad,
      this.fiveGallon,
      this.minidispenser,
      this.bottleRack,
      this.hotcoolDispenser,
      this.deliveryDate,
      this.customerStatus,
      this.customerNextDeliveryDate,
      this.photo,
      this.paymentType,
      this.requiredBottles,
      this.newRegion,
      this.newRoute,
      this.newCustomerCategory,
      this.newBuildingName,
      this.newCustomerName,
      this.productModel,
      this.urgentOrder,
      this.phoneOrderDeliveryDate,
      this.calledStatus,


      );

}