import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../models/locationModel.dart';

class SalesExecutiveProvider with ChangeNotifier {

  final FirebaseFirestore db = FirebaseFirestore.instance;

  bool is220mlselected = false;
  bool is300mlselected = false;
  bool is500mlselected = false;
  bool is1Lselected = false;
  bool isHotCoolDispenser = false;
  bool isBottleRak = false;
  bool isMiniWaterDispenser = false;
  bool isManualPump = false;
  bool isTissueDoubleply = false;
  bool isDropdown = false;
  bool isCouponGenerated = false;
  bool isExpanded = false;
  int depositQuantity = 0;
  int facilityQuantity = 0;
  int sales220mlCount = 0;
  int sales300mlCount = 0;
  int sales500mlCount = 0;
  int sales1LCount = 0;
  int salesHotCoolDispenser = 0;
  int salesBottleRak = 0;
  int salesMiniWaterDispenser = 0;
  int salesManualPamp = 0;
  int salesTissueDoublePly = 0;
  int paidBottlesFOC = 0;

  Set<int> selectedManualCoupons = {};
  Set<int> selectedDigitalCoupons = {};

  void showAddFOC() {
    isExpanded = true;
    notifyListeners();
  }

  void incrementPaidBottlesFOC() {
    paidBottlesFOC++;
    notifyListeners();
  }

  void decrementPaidBottlesFOC() {
    if (paidBottlesFOC > 0) paidBottlesFOC--;
    notifyListeners();
  }

  void addSelectedAccessory(int index) {
    if (!selectedAccessories.contains(index)) {
      selectedAccessories.add(index);
      notifyListeners();
    }
  }

  void removeSelectedBottle(int index) {
    selectedBottles.remove(index);
    notifyListeners();
  }

  void removeSelectedAccessory(int index) {
    selectedAccessories.remove(index);
    notifyListeners();
  }

  void toggleDropDown() {
    isDropdown = !isDropdown;
    notifyListeners();
  }

  void generateCoupon() {
    isCouponGenerated = true;
    notifyListeners();
  }

  void toggleManualCoupon(int index) {
    if (selectedManualCoupons.contains(index)) {
      selectedManualCoupons.remove(index);
    } else {
      selectedManualCoupons.add(index);
    }
    notifyListeners();
  }

  void toggleDigitalCoupon(int index) {
    if (selectedDigitalCoupons.contains(index)) {
      selectedDigitalCoupons.remove(index);
    } else {
      selectedDigitalCoupons.add(index);
    }
    notifyListeners();
  }

  void selectHotCoolDispenser() {
    isHotCoolDispenser = true;
    notifyListeners();
  }

  void selectBottleRak() {
    isBottleRak = true;
    notifyListeners();
  }

  void selectMiniWaterDispenser() {
    isMiniWaterDispenser = true;
    notifyListeners();
  }

  void selectManualPamp() {
    isManualPump = true;
    notifyListeners();
  }

  void selectTissueDoublePly() {
    isTissueDoubleply = true;
    notifyListeners();
  }

  void select300ml() {
    is300mlselected = true;
    notifyListeners();
  }

  void select500ml() {
    is500mlselected = true;
    notifyListeners();
  }

  void select1L() {
    is1Lselected = true;
    notifyListeners();
  }

  void select200ml() {
    is220mlselected = true;
    notifyListeners();
  }

  void unSelect200ml() {
    is220mlselected = false;
    notifyListeners();
  }

  void unSelect300ml() {
    is300mlselected = false;
    notifyListeners();
  }

  void unSelect500ml() {
    is500mlselected = false;
    notifyListeners();
  }

  void unSelect1L() {
    is1Lselected = false;
    notifyListeners();
  }

  void unSelectHotCoolDispenser() {
    isHotCoolDispenser = false;
    notifyListeners();
  }

  void unSelectBottleRak() {
    isBottleRak = false;
    notifyListeners();
  }

  void unselectMiniWaterDispenser() {
    isMiniWaterDispenser = false;
    notifyListeners();
  }

  void unselectManualPamp() {
    isManualPump = false;
    notifyListeners();
  }

  void unselectTissueDoublePly() {
    isTissueDoubleply = false;
    notifyListeners();
  }

  void increaseDepositQuantity() {
    depositQuantity++;
    notifyListeners();
  }

  void decreaseDepositQuantity() {
    if (depositQuantity > 0) {
      depositQuantity--;
      notifyListeners();
    }
  }

  void increaseFacilityQuantity() {
    facilityQuantity++;
    notifyListeners();
  }

  void decreaseFacilityQuantity() {
    if (facilityQuantity > 0) {
      facilityQuantity--;
      notifyListeners();
    }
  }

  void increment220mlSale() {
    sales220mlCount++;
    notifyListeners();
  }

  void decrement220mlSale() {
    if (sales220mlCount > 0) {
      sales220mlCount--;
      notifyListeners();
    }
  }

  void increment300mlSale() {
    sales300mlCount++;
    notifyListeners();
  }

  void decrement300mlSale() {
    if (sales300mlCount > 0) {
      sales300mlCount--;
      notifyListeners();
    }
  }

  void increment500mlSale() {
    sales500mlCount++;
    notifyListeners();
  }

  void decrement500mlSale() {
    if (sales500mlCount > 0) {
      sales500mlCount--;
      notifyListeners();
    }
  }

  void increment1LSale() {
    sales1LCount++;
    notifyListeners();
  }

  void decrement1LSale() {
    if (sales1LCount > 0) {
      sales1LCount--;
      notifyListeners();
    }
  }

  void incrementHotCoolDispenserSale() {
    salesHotCoolDispenser++;
    notifyListeners();
  }

  void decrementHotCoolDispenserSale() {
    if (salesHotCoolDispenser > 0) {
      salesHotCoolDispenser--;
      notifyListeners();
    }
  }

  void incrementBottleRakSale() {
    salesBottleRak++;
    notifyListeners();
  }

  void decrementBottleRakSale() {
    if (salesBottleRak > 0) {
      salesBottleRak--;
      notifyListeners();
    }
  }

  void incrementMiniWaterDispenserSale() {
    salesMiniWaterDispenser++;
    notifyListeners();
  }

  void decrementMiniWaterDispenserSale() {
    if (salesMiniWaterDispenser > 0) {
      salesMiniWaterDispenser--;
      notifyListeners();
    }
  }

  void incrementManualPampSale() {
    salesManualPamp++;
    notifyListeners();
  }

  void decrementManualPampSale() {
    if (salesManualPamp > 0) {
      salesManualPamp--;
      notifyListeners();
    }
  }

  void incrementTissueDoublePlySale() {
    salesTissueDoublePly++;
    notifyListeners();
  }

  void decrementTissueDoublePlySale() {
    if (salesTissueDoublePly > 0) {
      salesTissueDoublePly--;
      notifyListeners();
    }
  }

  List<int> selectedBottles = [];
  List<int> selectedAccessories = [];
  // Add new methods for multiple selection
  void addSelectedBottle(int index) {
    if (!selectedBottles.contains(index)) {
      selectedBottles.add(index);
      notifyListeners();
    }
  }

  void clearSelections() {
    selectedBottles.clear();
    selectedAccessories.clear();
    notifyListeners();
  }

  int currentIndex = 0;
  void updateIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  String selectedCustomerCategory = "Residence Customer";

  void setSelectedCategory(String category) {
    selectedCustomerCategory = category;
    notifyListeners();
  }

  bool isBachelor = false;
  void toggleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }
  bool isExistingCustomer = false;
  void existingCustomer(bool value) {
    isExistingCustomer = value;
    notifyListeners();
  }
  String mobileNumber = '';
  String whatsappNumber = '';
  bool isSameAsMobile = false;
  void toggleSameAsMobile(bool value) {
    isSameAsMobile = value;
    enquiryCustomerWhatsappCt.text = isSameAsMobile ? enquiryCustomerPhoneCt.text : '';
    notifyListeners();
  }


  /// add enquiry settings
  TextEditingController enquiryCustomerNameCt = TextEditingController();
  TextEditingController enquiryCustomerPhoneCt = TextEditingController();
  TextEditingController enquiryCustomerWhatsappCt = TextEditingController();
  TextEditingController enquiryCustomerEmailCt = TextEditingController();
  TextEditingController enquiryCustomerLocationCt = TextEditingController();
  TextEditingController enquiryCustomerAuthorityNameCt = TextEditingController();
  TextEditingController enquiryCustomerDesignationCt = TextEditingController();
  TextEditingController enquiryCustomerStaffPhoneCt = TextEditingController();
  TextEditingController enquiryCustomerLandmarkCt = TextEditingController();
  TextEditingController enquiryCustomerMainRoadCt = TextEditingController();
  TextEditingController enquiryCustomerStreetCt = TextEditingController();
  TextEditingController enquiryCustomerFloorCt = TextEditingController();
  TextEditingController enquiryCustomerRoomNumberCt = TextEditingController();
  TextEditingController enquiryCustomerRequiredBottleCt = TextEditingController();
  TextEditingController enquiryCustomerCreditLimitCt = TextEditingController();
  TextEditingController enquiryCustomerNoOfDispenserCt = TextEditingController();
  TextEditingController enquiryCustomerRemarkCt = TextEditingController();
  TextEditingController enquiryCustomerBuildingLocationCt = TextEditingController();
  TextEditingController enquiryCustomerCurrentPrizeCt = TextEditingController();
  TextEditingController enquiryCustomerCurrentWeeklyConsumptionCt = TextEditingController();

  String enquiryCustomerCurrentSupplier="";
DateTime enquiryFollowUpDate=DateTime.now();
  double enquiryBuildingLocationLat=0;
  double enquiryBuildingLocationLong=0;
  String selectedDay="Monday";
  String paymentMode="Cash";
  String paymentTerm="6 month";
  bool enquiryDndStatus=false;

  setCurrentSupplier(String value){
    enquiryCustomerCurrentSupplier=value;
    notifyListeners();
  }
  setDndStatus(bool value){
    enquiryDndStatus=value;
    notifyListeners();
  }
  final List<String> daysOfWeek = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Saturday',
    'Sunday',
  ];
  List<String> paymentModesList = [
    'Cash',
    'Upi',
    'Cheque',
  ];
  List<String> paymentTermsList = [
    '6 month',
    '7 month',
    '8 month',
  ];

  /// add enquiry
  addEnquiry(BuildContext context){
    print("entere to add enquiry");
    HashMap<String, Object> enquiryMap = HashMap();
    DateTime now = DateTime.now();
    String key = DateTime.now().millisecondsSinceEpoch.toString();
    enquiryMap["ADDED_DATE"]=DateTime.now();
    enquiryMap["NAME"]=enquiryCustomerNameCt.text;
    enquiryMap["PHONE"]=enquiryCustomerPhoneCt.text;
    enquiryMap["EMAIL_ID"]=enquiryCustomerEmailCt.text;
    enquiryMap["CUSTOMER_CATEGORY"]=selectedCustomerCategory;
    enquiryMap["BACHELOR"]=isBachelor;
    enquiryMap["EXISTING_CUSTOMER"]=isExistingCustomer;
    enquiryMap["SAME_AS_MOBILE"]=isSameAsMobile;
    if(isSameAsMobile){
      enquiryMap["WHATSAPP_NUMBER"]=enquiryCustomerPhoneCt.text;
    }else{
      enquiryMap["WHATSAPP_NUMBER"]=enquiryCustomerWhatsappCt.text;
    }
    enquiryMap["ROUTE"]="109";/// its dummy
    enquiryMap["STREET_NAME"]=enquiryCustomerStreetCt.text;
    enquiryMap["MAIN_ROAD"]=enquiryCustomerMainRoadCt.text;
    enquiryMap["LAND_MARK"]=enquiryCustomerLandmarkCt.text;
    enquiryMap["BUILDING_NAME"]=enquiryCustomerMainRoadCt.text;
    enquiryMap["REQUIRED_BOTTLES"]=enquiryCustomerRequiredBottleCt.text;
    enquiryMap["FLOOR"]=enquiryCustomerFloorCt.text;
    enquiryMap["ROOM_NUMBER"]=enquiryCustomerRoomNumberCt.text;
    enquiryMap["NUMBER_OF_DISPENSER"]=enquiryCustomerNoOfDispenserCt.text.isNotEmpty?int.parse(enquiryCustomerNoOfDispenserCt.text):0;
    enquiryMap["DND_STATUS"]=enquiryDndStatus?"YES":"NO";
    enquiryMap["REMARKS"]=enquiryCustomerRemarkCt.text;
    enquiryMap["DELIVERY_DAY"]=selectedDay;
    enquiryMap["LOCATION"]=enquiryCustomerLocationCt.text;
    enquiryMap["BOTTLE_PRIZE"]=6.5;
    enquiryMap["CURRENT_WEEKLY_CONSUMPTION"]=double.parse(enquiryCustomerCurrentWeeklyConsumptionCt.text);
    enquiryMap["CURRENT_PRIZE"]=double.parse(enquiryCustomerCurrentPrizeCt.text);
    enquiryMap["LATITUDE"]=enquiryBuildingLocationLat;
    enquiryMap["LONGITUDE"]=enquiryBuildingLocationLong;
    enquiryMap["BUILDING_LOCATION"]=enquiryCustomerBuildingLocationCt.text;
    enquiryMap["CURRENT_SUPPLIER"]=enquiryCustomerCurrentSupplier;
    enquiryMap["FOLLOW_UP_DATE"]=enquiryFollowUpDate;
    enquiryMap["FOLLOW_UP_DATE_MILLIS"]=enquiryFollowUpDate.millisecondsSinceEpoch;
    enquiryMap["ADDED_BY_ID"]='';
    enquiryMap["ADDED_BY_NAME"]='';
    enquiryMap["ADDED_BY_PHONE"]='';
    enquiryMap["ADDED_BY_DATE"]=now;
    enquiryMap["ADDED_BY_DATE_MILLIS"]=DateTime.now().millisecondsSinceEpoch;
    enquiryMap["ENQUIRY_STATUS"]="SAVE";
    /// corporate customer
    enquiryMap["AUTHORITY_NAME"]=enquiryCustomerAuthorityNameCt.text;
    enquiryMap["DESIGNATION"]=enquiryCustomerDesignationCt.text;
    enquiryMap["STAFF_PHONE"]=enquiryCustomerStaffPhoneCt.text;
    enquiryMap["CREDIT_LIMIT"]=enquiryCustomerCreditLimitCt.text;
    enquiryMap["PAYMENT_MODE"]=paymentMode;
    enquiryMap["PAYMENT_TERM"]=paymentTerm;

    db.collection("ENQUIRIES").doc("EN$key").set(enquiryMap);
    notifyListeners();
    finish(context);
  }
  /// select week
  pickWeek(String week){
    selectedDay= week;
    notifyListeners();
  }
  /// select payment mode
  selectPaymentMode(String value){
    paymentMode= value;
    notifyListeners();
  }
  /// select payment terms
  selectPaymentTerms(String value){
    paymentTerm= value;
    notifyListeners();
  }
  ///
  /// pick Location lat long
  pickLocationLatAndLong(LatLng location,String address){
    enquiryBuildingLocationLat=location.latitude;
    enquiryBuildingLocationLong=location.longitude;
    enquiryCustomerBuildingLocationCt.text=address;
    notifyListeners();

  }
  
  /// fetch location
  List<LocationModel>locationList=[];
  List<LocationModel>filteredLocationList=[];
  fetchLocation() async {
    try {
      filteredLocationList.clear();
      locationList.clear();
      final QuerySnapshot querySnapshot = await db.collection("LOCATIONS").get();
      if (querySnapshot.docs.isNotEmpty) {
        locationList = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return LocationModel(
            data["LOCATION_ID"] ?? "",
            data["LOCATION_NAME"] ?? "",
            data["LOCATION_REGION"] ?? "",
            data["LOCATION_ROUTE"] ?? "",
          );
        }).toList();
        filteredLocationList=locationList;
        notifyListeners();
      }
    } catch (error) {
      print("Error fetching locations: $error");
    }
  }

  /// add new location

addNewLocation(BuildContext context,String route,String region,String locationName){
  HashMap<String, Object> addMap = HashMap();
  enquiryCustomerLocationCt.text=locationName;
  String key = DateTime.now().millisecondsSinceEpoch.toString();
  locationList.add(LocationModel(key, locationName, region, route));
  filteredLocationList = List.from(locationList);

  addMap["LOCATION_ID"] =
  addMap["ADDED_BY"] ="";
  addMap["ADDED_BY_NAME"] ="";
  addMap["ADDED_BY_PHONE"] ="";
  addMap["ADDED_BY_ID"] ="";
  addMap["ADDED_BY_TYPE"] ="SALES_EXECUTIVE";
  addMap["ADDED_DATE"] =DateTime.now();
  addMap["ADDED_DATE_MILLI"] =DateTime.now().millisecondsSinceEpoch;
  addMap["LOCATION_NAME"] =locationName;
  addMap["LOCATION_REGION"] =region;
  addMap["LOCATION_ROUTE"] =route;
  db.collection("LOCATIONS").doc(key).set(addMap);
  notifyListeners();
  finish(context);

}

setLocation(String location){
  enquiryCustomerLocationCt.text=location;
  notifyListeners();
}


}



