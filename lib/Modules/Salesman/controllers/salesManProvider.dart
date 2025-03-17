import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Sales Executive/models/EnquiryModel.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../models/SalesManPhoneOrderModel.dart';
import '../models/buildingDataModel.dart';

class SalesManProvider extends ChangeNotifier {
  SalesExecutiveProvider salesExecutiveProvider;
  SalesManProvider(this.salesExecutiveProvider);

  void update(SalesExecutiveProvider newProvider) {
    salesExecutiveProvider = newProvider;
    notifyListeners();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;

  BuildingsData? buildingsData;

  String selectedCategory = "Customers";
  categorySelection(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  bool isBuildingExpanded(String buildingName) {
    return buildingsData?.buildings[buildingName]?.isExpanded ?? false;
  } // Method to toggle building expansion

  void toggleBuilding(String buildingName) {
    if (buildingsData == null) return;

    final building = buildingsData!.buildings[buildingName];
    if (building == null) return;

    // Use immutable update pattern with copy constructor for efficiency
    final updatedBuilding = building.copyWith(isExpanded: !building.isExpanded);

    // Create a new map only for the changed building
    final newBuildings = Map<String, Building>.from(buildingsData!.buildings);
    newBuildings[buildingName] = updatedBuilding;

    // Update state with a single assignment
    buildingsData = buildingsData!.copyWith(buildings: newBuildings);

    // Only notify listeners once
    notifyListeners();
  }

  bool isFloorExpanded(String buildingName, String floorName) {
    return buildingsData
            ?.buildings[buildingName]?.floors[floorName]?.floorExpanded ??
        false;
  }

  void toggleFloor(String buildingName, String floorName) {
    if (buildingsData == null) return;

    final building = buildingsData!.buildings[buildingName];
    if (building == null) return;

    final floor = building.floors[floorName];
    if (floor == null) return;
    final updatedFloor = floor.copyWith(floorExpanded: !floor.floorExpanded);
    final updatedFloors = Map<String, Floor>.from(building.floors);
    updatedFloors[floorName] = updatedFloor;
    final updatedBuilding = building.copyWith(floors: updatedFloors);
    final updatedBuildings =
        Map<String, Building>.from(buildingsData!.buildings);
    updatedBuildings[buildingName] = updatedBuilding;
    buildingsData = buildingsData!.copyWith(buildings: updatedBuildings);
    notifyListeners();
  }

  bool isExpanding = false;
  notifyIsExpandingList(bool value) {
    isExpanding = value;
    notifyListeners();
  }

  void expandAllBuildings() {
    print("expandAllBuildings : ");
    notifyIsExpandingList(true);
    if (buildingsData == null || buildingsData!.buildings.isEmpty) return;
    final updatedBuildings = buildingsData!.buildings.map((key, building) {
      final updatedFloors = building.floors.map((floorKey, floor) {
        return MapEntry(floorKey, floor.copyWith(floorExpanded: true));
      });

      return MapEntry(
          key, building.copyWith(isExpanded: true, floors: updatedFloors));
    });

    buildingsData = buildingsData!.copyWith(buildings: updatedBuildings);
    notifyIsExpandingList(false);
    notifyListeners();
  }

  void collapseAllBuildings() {
    print("collapseAllBuildings : ");
    notifyIsExpandingList(true);
    if (buildingsData == null || buildingsData!.buildings.isEmpty) return;
    final updatedBuildings = buildingsData!.buildings.map((key, building) {
      final updatedFloors = building.floors.map((floorKey, floor) {
        return MapEntry(floorKey, floor.copyWith(floorExpanded: false));
      });

      return MapEntry(
          key, building.copyWith(isExpanded: false, floors: updatedFloors));
    });

    buildingsData = buildingsData!.copyWith(buildings: updatedBuildings);
    notifyIsExpandingList(false);
    notifyListeners();
  }

  bool isBuildingLoad = false;
  int buildingCustomersCount = 0;
  Future<void> fetchRequiredBottlesForBuilding(
      var startDate, var endDate) async {
    buildingCustomersCount = 0;
    buildingsData = await fetchBuildingFloorEnquiry(startDate, endDate);
    buildingCustomersCount =
        buildingsData?.buildings.values.fold<int>(0, (total, building) {
              return total +
                  building.floors.values.fold<int>(0, (floorTotal, floor) {
                    return floorTotal + floor.enquiries.length;
                  });
            }) ??
            0;
    notifyListeners();
    debugPrint("buildingCustomersCount : $buildingCustomersCount");
  }

  Future<BuildingsData> fetchBuildingFloorEnquiry(
      var startDate, var endDate) async {
    isBuildingLoad = true;
    notifyListeners();
    String today = DateFormat('EEEE').format(startDate);
    final querySnapshot = await db
        .collection('enquiries_test')
        .where("DELIVERY_DAY", isEqualTo: today)
        // .orderBy("timestamp",descending: true)
        .get();
    List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data();
      data['id'] = doc.id; // Add the document ID
      return data;
    }).toList();
    isBuildingLoad = false;

    notifyListeners();
    return BuildingsData.fromEnquiries(rawData);
  }

  TextEditingController dateController = TextEditingController(
    text: DateFormat('E,dd MMM').format(DateTime.now()),
  );

  Future<void> selectDateDialogue({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    Color? iconColor,
    Function(DateTime)? onDateSelected,
  }) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: lastDate,
      firstDate: firstDate,
      initialDate: initialDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: iconColor != null
                ? ColorScheme.light(primary: iconColor)
                : Theme.of(context).colorScheme,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('E,dd MMM').format(pickedDate);
      dateController.text = formattedDate;
      notifyListeners();
      if (onDateSelected != null) {
        onDateSelected(pickedDate);
      }
    }
    return;
  }

  TextEditingController searchController = TextEditingController();
  Future<CustomerDetailsModel?> searchPhoneOrCustomerIdForDetails(
      String route, String regionId, String query) async {
    print("pppppppppppppppppp : " + route);
    print("wwwwwwwwwwwwww : " + regionId);
    print("cccccccccccccccc : " + query);
    try {
      final phoneSnapshot = await db
          .collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE", isEqualTo: route)
          .where('PHONE', isEqualTo: query.trim())
          // .where('PHONE', isGreaterThanOrEqualTo: query.trim())
          // .where('PHONE', isLessThanOrEqualTo: '$query\uf8ff'.trim())
          .get();
      if (phoneSnapshot.docs.first.exists) {
        debugPrint('Customer with phone  exist');
        try {
          return CustomerDetailsModel.fromMap(
              phoneSnapshot.docs.first.data(), phoneSnapshot.docs.first.id);
        } catch (e) {
          print(e.toString() + "wwwwwwwwwwwwwwwwwwwww");
        }
      } else {
        debugPrint('Customer with phone does not exist');
        return null;
      }
    } catch (e) {
      debugPrint('Error getting customer profile: $e');
      return null;
    }
    return null;
  }

  /// create phone order functions

  int saleCount = 0;
  void incrementSale() {
    saleCount++;
    notifyListeners();
  }

  void decrementSale() {
    if (saleCount > 0) {
      saleCount--;
      notifyListeners();
    }
  }

  deliveryTimeSelection(String time) {
    selectedDeliveryTime = time;
    notifyListeners();
  }

  String selectedDeliveryTime = '';
  final List<String> timeOptions = [
    '9:00 AM - 11:00 AM',
    '11:00 AM - 1:00 PM',
    '2:00 PM - 4:00 PM',
    '4:00 PM - 6:00 PM'
  ];
  String phoneOrderSelectDate = "";
  DateTime? phoneOrderSelectDatetime;
  TextEditingController phoneOrderRemarkCt = TextEditingController();
  bool isExpandedCustomerDetails = false;
  void toggle() {
    isExpandedCustomerDetails = true;
    notifyListeners();
  }

  void toggleDismiss() {
    isExpandedCustomerDetails = false;
    notifyListeners();
  }

  clearPhoneOrderControllers() {
    phoneOrderSelectDate = "";
    phoneOrderSelectDatetime = null;
    phoneOrderRemarkCt.clear();
    searchController.clear();
    isExpandedCustomerDetails = false;
    saleCount = 0;
    notifyListeners();
  }

  phoneDateSelected(String pickedDate) {
    phoneOrderSelectDate = pickedDate;
    notifyListeners();
  }

  Future<CustomerDetailsModel?> getCustomerDetails(String customerId) async {
    debugPrint('Customer id $customerId');
    try {
      final docSnapshot =
          await db.collection('customers_test').doc(customerId).get();
      if (docSnapshot.exists) {
        debugPrint('Customer with phone $customerId exist');
        try {
          return CustomerDetailsModel.fromMap(
              docSnapshot.data()!, docSnapshot.id);
        } catch (e) {
          print(e.toString() + "wwwwwwwwwwwwwwwwwwwww");
        }
      } else {
        debugPrint('Customer with phone $customerId does not exist');
        return null;
      }
    } catch (e) {
      debugPrint('Error getting customer profile: $e');
      return null;
    }
    return null;
  }

  createPhoneOrderBySalesMan(CustomerDetailsModel customerData,
      String addedById, String addedByName, String addedByPhone) {
    HashMap<String, Object> phoneMap = HashMap();
    String key = "PHORD${DateTime.now().millisecondsSinceEpoch}";
    phoneMap["PHONE_ORDER_ID"] = key;
    phoneMap["ADDED_DATE"] = DateTime.now();
    phoneMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
    phoneMap["CUSTOMER_NAME"] = customerData.name;
    phoneMap["CUSTOMER_PHONE"] = customerData.phone;
    phoneMap["CUSTOMER_ID"] = customerData.customerId;
    phoneMap["CUSTOMER_CATEGORY"] = customerData.classification;
    phoneMap["DSR_BOTTLE"] = customerData.requiredBottles;
    phoneMap["BUILDING_NAME"] = customerData.buildingName;
    phoneMap["BUILDING_NUMBER"] = customerData.buildingNumber;
    phoneMap["FLOOR_NUMBER"] = customerData.floor;
    phoneMap["ROOM_NUMBER"] = customerData.roomNumber;
    phoneMap["REGION"] = customerData.region;
    phoneMap["ROUTE"] = customerData.route;
    phoneMap["DELIVERY_TIME"] = selectedDeliveryTime;
    phoneMap["ORDER_BY_DATE"] = phoneOrderSelectDatetime!;
    phoneMap["ORDER_BY_DATE_MILLI"] =
        phoneOrderSelectDatetime!.millisecondsSinceEpoch;
    phoneMap["ORDER_BY_NAME"] = addedByName;
    phoneMap["ORDER_BY_ID"] = addedById;
    phoneMap["ORDER_BY_PHONE"] = addedByPhone;
    phoneMap["ORDER_BY_DESIGNATION"] = 'SALES_MAN';
    phoneMap["FIVE_GALLON_BOTTLE"] = saleCount;
    phoneMap["CUSTOMER_LATITUDE"] = customerData.latitude;
    phoneMap["CUSTOMER_LONGITUDE"] = customerData.longitude;
    phoneMap["PHONE_ORDER_STATUS"] = "PENDING";

    db.collection("PHONE_ORDERS").doc(key).set(phoneMap);
    notifyListeners();
  }

  List<SalesManPhoneOrderModel> saleManPhoneOrdersList = [];
  fetchPhoneOrders(String addedById) {
    saleManPhoneOrdersList.clear();
    db
        .collection("PHONE_ORDERS")
        .where("ORDER_BY_ID", isEqualTo: addedById)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        saleManPhoneOrdersList.clear();
        for (var element in value.docs) {
          Map<dynamic, dynamic> map = element.data();
          DateTime orderDate = DateTime.now();
          if (map['ORDER_BY_DATE'] != null) {
            Timestamp timestamp = map['ORDER_BY_DATE'];
            orderDate = timestamp.toDate();
          }
          saleManPhoneOrdersList.add(SalesManPhoneOrderModel(
            map["PHONE_ORDER_ID"] ?? "",
            map["CUSTOMER_ID"] ?? "",
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            map["PHONE_ORDER_STATUS"] ?? "",
            map["REGION"] ?? "",
            map["ROOM_NUMBER"] ?? "",
            map["ROUTE"] ?? "",
            map["FLOOR_NUMBER"] ?? "",
            map["DELIVERY_TIME"] ?? "",
            orderDate,
            map["FIVE_GALLON_BOTTLE"] ?? 0,
          ));
          notifyListeners();
        }
      }
    });
  }

  /// daily sales for sales man

  String selectedPaymentType = '';
  void setSelectedValue(String? value) {
    selectedPaymentType = value ?? '';
    notifyListeners();
  }

  addDailySales(
    CustomerDetailsModel customerData,
    String addedById,
    String addedByName,
    String addedByPhone,
    String addedByDesignation,
  ) {
    HashMap<String, Object> salesMap = HashMap();
    String key = DateTime.now().microsecondsSinceEpoch.toString();
    salesMap["ADDED_BY_ID"] = addedById;
    salesMap["ADDED_BY_NAME"] = addedByName;
    salesMap["ADDED_BY_PHONE"] = addedByPhone;
    salesMap["ADDED_BY_DESIGNATION"] = addedByDesignation;
    salesMap["CURRENT_BOTTLES"] = customerData.requiredBottles;
    salesMap["RETURN_BOTTLES"] = saleCount;
    salesMap["TOTAL_FIVE_GALLON_BOTTLE_PRICE"] =
        customerData.customerPrice * saleCount;
    salesMap["PAYMENT_TYPE"] = selectedPaymentType;
    salesMap["CUSTOMER_ID"] = customerData.customerId;
    salesMap["CUSTOMER_PHONE"] = customerData.phone;
    salesMap["CUSTOMER_NAME"] = customerData.name;
    db.collection("SALES").doc("SL$key").set(salesMap);
  }

  /// service agreements

  int extraFiveGallonDepositQty = 0;
  int extraFiveGallonFacilityQty = 0;
  double extraFiveGallonTotalPrice = 0;

  void incrementFiveGallonDeposit() {
    extraFiveGallonDepositQty++;
    calculateFiveGallonTotalPrice();
    notifyListeners();
  }

  void decrementFiveGallonDeposit() {
    if (extraFiveGallonDepositQty > 0) {
      extraFiveGallonDepositQty--;
      calculateFiveGallonTotalPrice();
      notifyListeners();
    }
  }

  void incrementFiveGallonFacility() {
    extraFiveGallonFacilityQty++;
    notifyListeners();
  }

  void decrementFiveGallonFacility() {
    if (extraFiveGallonFacilityQty > 0) {
      extraFiveGallonFacilityQty--;
      notifyListeners();
    }
  }

  void calculateFiveGallonTotalPrice() {
    extraFiveGallonTotalPrice = extraFiveGallonDepositQty *
        salesExecutiveProvider.fiveGallonBottlePrice;
    notifyListeners();
  }

  DateTime? vacationFromDate;
  DateTime? vacationToDate;
  TextEditingController vacationRemarkController = TextEditingController();

  void setVacationFromDate(DateTime date) {
    vacationFromDate = date;
    notifyListeners();
  }

  void setVacationToDate(DateTime date) {
    vacationToDate = date;
    notifyListeners();
  }

  void clearVacationData() {
    vacationFromDate = null;
    vacationToDate = null;
    vacationRemarkController.clear();
    notifyListeners();
  }

  clearExtraAgreementControllers() {
    extraFiveGallonDepositQty = 0;
    extraFiveGallonFacilityQty = 0;
    extraFiveGallonTotalPrice = 0;
    for (var element in salesExecutiveProvider.accessoriesList) {
      element.isSelected = false;
      element.plans = '';
      element.salesCount = 0;
    }
    notifyListeners();
  }

  Future<bool> markCustomerVacation(CustomerDetailsModel customer) async {
    if (vacationFromDate == null || vacationToDate == null) {
      debugPrint('Vacation dates not set');
      return false;
    }

    try {
      debugPrint(
          'Updating vacation status for customer: ${customer.customerId}');
      debugPrint('From: ${vacationFromDate!.toIso8601String()}');
      debugPrint('To: ${vacationToDate!.toIso8601String()}');

      await db.collection('customers_test').doc(customer.customerId).update({
        'VACATION_STATUS': 'On Vacation',
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        'VACATION_REMARKS': vacationRemarkController.text.trim(),
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'VACATION_UPDATED_BY': 'Fasil',
      });

      clearVacationData();
      debugPrint('Vacation marked successfully');
      return true;
    } catch (e) {
      debugPrint('Error marking vacation: $e');
      return false;
    }
  }

  // Shift Location Controllers
  TextEditingController locationNameController = TextEditingController();
  TextEditingController streetNameController = TextEditingController();
  TextEditingController roadNameController = TextEditingController();
  TextEditingController buildingNameController = TextEditingController();
  TextEditingController routeController = TextEditingController();
  TextEditingController buildingNumberController = TextEditingController();
  TextEditingController floorController = TextEditingController();
  TextEditingController roomNumberController = TextEditingController();
  TextEditingController shiftLocationRemarksController =
      TextEditingController();
  String selectedRegion = '';

  void setSelectedRegion(String region) {
    selectedRegion = region;
    notifyListeners();
  }

  // Focus nodes for shift location
  final FocusNode regionFocusNode = FocusNode();
  final FocusNode locationNameFocusNode = FocusNode();
  final FocusNode streetNameFocusNode = FocusNode();
  final FocusNode roadNameFocusNode = FocusNode();
  final FocusNode buildingNameFocusNode = FocusNode();
  final FocusNode routeFocusNode = FocusNode();
  final FocusNode buildingNumberFocusNode = FocusNode();
  final FocusNode floorFocusNode = FocusNode();
  final FocusNode roomNumberFocusNode = FocusNode();
  final FocusNode remarksLocationFocusNode = FocusNode();

  @override
  void dispose() {
    // Dispose all focus nodes
    regionFocusNode.dispose();
    locationNameFocusNode.dispose();
    streetNameFocusNode.dispose();
    roadNameFocusNode.dispose();
    buildingNameFocusNode.dispose();
    routeFocusNode.dispose();
    buildingNumberFocusNode.dispose();
    floorFocusNode.dispose();
    roomNumberFocusNode.dispose();
    remarksLocationFocusNode.dispose();
    super.dispose();
  }

  // Add focus handling methods
  void nextFocus(BuildContext context) {
    FocusScope.of(context).nextFocus();
  }

  void previousFocus(BuildContext context) {
    FocusScope.of(context).previousFocus();
  }

  void clearShiftLocationControllers() {
    locationNameController.clear();
    streetNameController.clear();
    roadNameController.clear();
    buildingNameController.clear();
    routeController.clear();
    buildingNumberController.clear();
    floorController.clear();
    roomNumberController.clear();
    shiftLocationRemarksController.clear();
    selectedRegion = '';
    // Reset focus
    FocusManager.instance.primaryFocus?.unfocus();
    notifyListeners();
  }

  Future<bool> submitShiftLocationRequest(CustomerDetailsModel customer) async {
    try {
      String requestId = 'SHIFT${DateTime.now().millisecondsSinceEpoch}';

      await db.collection('SHIFT_LOCATION_REQUESTS').doc(requestId).set({
        'REQUEST_ID': requestId,
        'CUSTOMER_ID': customer.customerId,
        'CUSTOMER_NAME': customer.name,
        'CUSTOMER_PHONE': customer.phone,
        'OLD_LOCATION': {
          'REGION': customer.region,
          'ROUTE': customer.route,
          'BUILDING_NAME': customer.buildingName,
          'BUILDING_NUMBER': customer.buildingNumber,
          'FLOOR': customer.floor,
          'ROOM_NUMBER': customer.roomNumber,
        },
        'NEW_LOCATION': {
          'REGION': selectedRegion,
          'LOCATION_NAME': locationNameController.text,
          'STREET_NAME': streetNameController.text,
          'ROAD_NAME': roadNameController.text,
          'BUILDING_NAME': buildingNameController.text,
          'ROUTE': routeController.text,
          'BUILDING_NUMBER': buildingNumberController.text,
          'FLOOR': floorController.text,
          'ROOM_NUMBER': roomNumberController.text,
        },
        'REMARKS': shiftLocationRemarksController.text,
        'STATUS': 'PENDING',
        'REQUESTED_AT': FieldValue.serverTimestamp(),
      });

      clearShiftLocationControllers();
      return true;
    } catch (e) {
      debugPrint('Error submitting shift location request: $e');
      return false;
    }
  }
}
