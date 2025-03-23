import 'dart:async';
import 'dart:collection';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/AgreementOtpVerification_Salesman.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Models/productModel.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Sales Executive/models/EnquiryModel.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../models/SalesManPhoneOrderModel.dart';
import '../models/buildingDataModel.dart';
import '../models/salesDetailsModel.dart';
import '../views/homeScreen/widgets/sale Cancel Page.dart';
import '../widgets/completedSalesDetails.dart';

class SalesManProvider extends ChangeNotifier{
   SalesExecutiveProvider salesExecutiveProvider;
  SalesManProvider(this.salesExecutiveProvider);

  void update(SalesExecutiveProvider newProvider) {
    salesExecutiveProvider = newProvider;
    notifyListeners();
  }

   Future<Map<String, String?>> getUserData() async {
     final prefs = await SharedPreferences.getInstance();

     String? userId = prefs.getString('userId');
     String? userName = prefs.getString('userName');
     String? phoneNumber = prefs.getString('phoneNumber');
     String? route =  prefs.getString('route');
     String? region =   prefs.getString('region');
     String? regionId = prefs.getString('regionId');

     return {
       'userId': userId,
       'userName': userName,
       'phoneNumber': phoneNumber,
       'route': route,
       'region': region,
       'regionId': regionId,
     };
   }


   final FirebaseFirestore db = FirebaseFirestore.instance;

  BuildingsData? buildingsData;

  String selectedCategory = "Customers";
  categorySelection(String category){
    selectedCategory=category;
    notifyListeners();
  }
  bool isBuildingExpanded(String buildingName) {
    return buildingsData?.buildings[buildingName]?.isExpanded ?? false;
  }  // Method to toggle building expansion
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

    return buildingsData?.buildings[buildingName]?.floors[floorName]?.floorExpanded ?? false;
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
    final updatedBuildings = Map<String, Building>.from(buildingsData!.buildings);
    updatedBuildings[buildingName] = updatedBuilding;
    buildingsData = buildingsData!.copyWith(buildings: updatedBuildings);
    notifyListeners();
  }
  bool isExpanding=false;
  notifyIsExpandingList(bool value){
    isExpanding=value;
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

      return MapEntry(key, building.copyWith(
          isExpanded: true,
          floors: updatedFloors
      ));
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

      return MapEntry(key, building.copyWith(
          isExpanded: false,
          floors: updatedFloors
      ));
    });

    buildingsData = buildingsData!.copyWith(buildings: updatedBuildings);
    notifyIsExpandingList(false);
    notifyListeners();
  }

   String cancellationTye="";
   void selectedCancellationTye(String value) {
     cancellationTye = value;
     notifyListeners();
   }

   String selectedCancelReason="";
   String unAvailableReason="";
   void selectedUnavailableReason(String value) {
     unAvailableReason = value;
     notifyListeners();
   }
   void setSelectedReason(String reason) {
     selectedCancelReason = reason;
     notifyListeners();
   }
  cancelCustomerOrder(CustomerDetailsModel customerData,) async {
    final userData = await getUserData();
    HashMap<String, Object> cancelMap = HashMap();
    String key = DateTime.now().microsecondsSinceEpoch.toString();
    cancelMap["BILL_ID"]="${customerData.route}_$key";
    cancelMap["ADDED_BY_ID"]=userData["userId"]??"";
    cancelMap["ADDED_BY_NAME"]=userData["userName"]??"";
    cancelMap["ADDED_BY_PHONE"]=userData["phoneNumber"]??"";
    cancelMap["ADDED_BY_DESIGNATION"]="SALESMAN";
    cancelMap["STATUS"]="CANCELLED";
    cancelMap["CANCELLATION_TYPE"]=cancellationTye;
    if(cancellationTye=="Cancelled"){
      cancelMap["REASON"]=selectedCancelReason;
    }
    else{
      cancelMap["REASON"]=unAvailableReason;
    }
    cancelMap["DSR_BOTTLES"]=customerData.dsrBottles;
    cancelMap["REQUIRED_BOTTLES"]=customerData.dsrBottles;
    cancelMap["CUSTOMER_PRICE"]=customerData.customerPrice;
    cancelMap["LAST_SERVICE_QUANTITY"]=0;
    cancelMap["RETURN_BOTTLES"]=0;
    cancelMap["TOTAL_FIVE_GALLON_BOTTLE_PRICE"]=customerData.customerPrice*dsrSaleCount;
    cancelMap["PAYMENT_TYPE"]=selectedSalePaymentType;
    cancelMap["CUSTOMER_ID"]=customerData.customerId;
    cancelMap["CUSTOMER_PHONE"]=customerData.phone;
    cancelMap["CUSTOMER_NAME"]=customerData.name;
    cancelMap["ROUTE_NUMBER"]=customerData.route;
    cancelMap["BUILDING_NAME"]=customerData.buildingName;
    cancelMap["BUILDING_NUMBER"]=customerData.buildingNumber;
    cancelMap["BUILDING_LOCATION"]=customerData.buildingLocation;
    cancelMap["REGION"]=customerData.region;
    cancelMap["FLOOR"]=customerData.floor;
    cancelMap["ADDED_DATE"]=FieldValue.serverTimestamp();
    cancelMap["ADDED_DATE_MILLIS"]=DateTime.now().microsecondsSinceEpoch;
    db.collection("BILLS").doc("${customerData.route}_$key").set(cancelMap);
notifyListeners();
  }

  bool isBuildingLoad = false;
  int buildingCustomersCount=0;
  Future<void> fetchRequiredBottlesForPendingBuilding (var startDate,var endDate) async {
    buildingCustomersCount=0;
    buildingsData = await fetchBuildingFloorEnquiry(startDate,endDate);
     buildingCustomersCount=buildingsData?.buildings.values.fold<int>(0, (total, building) {
      return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
        return floorTotal + floor.enquiries.length;});})?? 0;
     notifyListeners();
    debugPrint("buildingCustomersCount : $buildingCustomersCount");

  }
   Future<BuildingsData> fetchBuildingFloorEnquiry(var startDate, var endDate) async {
     isBuildingLoad = true;
     notifyListeners();

     String today = DateFormat('EEEE').format(startDate);
     final querySnapshot = await db.collection('customers_test')
         .where("DELIVERY_DAY", isEqualTo: today).get();

     List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
       Map<String, dynamic> data = doc.data();
       data['id'] = doc.id;
       return data;
     }).toList();

     final billQuerySnapshot = await db.collection("BILLS")
         .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
         .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
         .get();

     List<String> billCustomerIds = billQuerySnapshot.docs
         .map((doc) => ((doc.data())["CUSTOMER_ID"] ?? "").toString())
         .where((id) => id.isNotEmpty)
         .toList();
     for(var eee in billCustomerIds){
       print("dshjdbhbsbfuddb : $eee");
     }

     List<Map<String, dynamic>> filteredCustomers = rawData
         .where((customerData) => !billCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
         .toList();

     isBuildingLoad = false;
     notifyListeners();

     // Return only customers that don't have bill records
     return BuildingsData.fromEnquiries(filteredCustomers);
   }

   Future<void> fetchRequiredBottlesForCompleteBuilding (var startDate,var endDate) async {
     buildingCustomersCount=0;
     buildingsData = await fetchCompletedBuildingFloorEnquiry(startDate,endDate);
     buildingCustomersCount=buildingsData?.buildings.values.fold<int>(0, (total, building) {
       return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
         return floorTotal + floor.enquiries.length;});})?? 0;
     notifyListeners();
     debugPrint("buildingCustomersCount : $buildingCustomersCount");
   }
   Future<BuildingsData> fetchCompletedBuildingFloorEnquiry(var startDate, var endDate) async {
     isBuildingLoad = true;
     notifyListeners();

     String today = DateFormat('EEEE').format(startDate);

     final querySnapshot = await db.collection('customers_test')
         .where("DELIVERY_DAY", isEqualTo: today)
         .get();

     List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
       Map<String, dynamic> data = doc.data();
       data['id'] = doc.id;
       return data;
     }).toList();

     final billQuerySnapshot = await db.collection("BILLS")
         .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
         .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
         .get();

     List<String> billCustomerIds = billQuerySnapshot.docs
         .map((doc) => ((doc.data())["CUSTOMER_ID"] ?? "").toString())
         .where((id) => id.isNotEmpty)
         .toList();
     List<Map<String, dynamic>> filteredCustomers = rawData
         .where((customerData) => billCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
         .toList();

     isBuildingLoad = false;
     notifyListeners();

     // Return only customers that don't have bill records
     return BuildingsData.fromEnquiries(filteredCustomers);
   }
   Future<void> fetchCancelledForBuilding (var startDate,var endDate) async {
    print("dscudsbdyuby ");
     buildingCustomersCount=0;
     buildingsData = await fetchCancelledBuildingFloorEnquiry(startDate,endDate);
     buildingCustomersCount=buildingsData?.buildings.values.fold<int>(0, (total, building) {
       return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
         return floorTotal + floor.enquiries.length;});})?? 0;
     print("fetchCancelledBuildingFloorEnquiry ${buildingsData!.buildings.length}");
     notifyListeners();
   }
   Future<BuildingsData> fetchCancelledBuildingFloorEnquiry(var startDate,var endDate) async {
     isBuildingLoad = true;
     notifyListeners();
     print("entered to billls");
     final querySnapshot = await db.collection('BILLS').where("STATUS",isEqualTo:"CANCELLED")
         .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
         .where("ADDED_DATE", isLessThanOrEqualTo: endDate).get();
     List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
       Map<String, dynamic> data = doc.data();
       data['id'] = doc.id; // Add the document ID
       return data;
     }).toList();
     isBuildingLoad = false;
     notifyListeners();
     return BuildingsData.fromEnquiries(rawData);

   }
   TextEditingController dateController = TextEditingController(text: DateFormat('E,dd MMM').format(DateTime.now()),);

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
      lastDate:lastDate,
      firstDate:firstDate,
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
      updateHomeDate(formattedDate,pickedDate);
      if (onDateSelected != null) {
        onDateSelected(pickedDate);
      }
    }
    return;
  }

  DateTime salesManHomeDateTime=DateTime.now();
updateHomeDate(String formattedDate,DateTime dateTime){
  salesManHomeDateTime=dateTime;
  dateController.text = formattedDate;
  notifyListeners();
}

  TextEditingController searchController = TextEditingController();
  Future<CustomerDetailsModel?> searchPhoneOrCustomerIdForDetails(String route,String regionId,String query) async {
    try {
      final phoneSnapshot = await db
          .collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: route)
          .where('PHONE', isEqualTo: query.trim())
          // .where('PHONE', isGreaterThanOrEqualTo: query.trim())
          // .where('PHONE', isLessThanOrEqualTo: '$query\uf8ff'.trim())
          .get();
      if (phoneSnapshot.docs.first.exists) {
        debugPrint('Customer with phone  exist');
        try{
          return CustomerDetailsModel.fromMap(phoneSnapshot.docs.first.data(), phoneSnapshot.docs.first.id);
        }
        catch(e){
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

  int showDSRSaleCount=0;
  int dsrSaleCount=0;
  void incrementSale() {
    if(showDSRSaleCount>dsrSaleCount){
      dsrSaleCount++;
    }
    notifyListeners();
  }

  void decrementSale() {
    if (dsrSaleCount > 0) {
      dsrSaleCount--;
      notifyListeners();
    }
  }

  deliveryTimeSelection(String time){
    selectedDeliveryTime=time;
    notifyListeners();
  }

  String selectedDeliveryTime='';
  final List<String> timeOptions = [
    '9:00 AM - 11:00 AM',
    '11:00 AM - 1:00 PM',
    '2:00 PM - 4:00 PM',
    '4:00 PM - 6:00 PM'
  ];
  String phoneOrderSelectDate="";
  DateTime? phoneOrderSelectDatetime;
  TextEditingController phoneOrderRemarkCt = TextEditingController();
  bool isExpandedCustomerDetails = false;
  void toggle() {
    isExpandedCustomerDetails = true;
    notifyListeners();
  }
  void toggleDismiss() {
    isExpandedCustomerDetails =false;
    notifyListeners();
  }
  clearPhoneOrderControllers(){
    phoneOrderSelectDate="";
    phoneOrderSelectDatetime=null;
    phoneOrderRemarkCt.clear();
    searchController.clear();
    isExpandedCustomerDetails =false;
    dsrSaleCount=0;
    notifyListeners();
  }
  phoneDateSelected(String pickedDate){
    phoneOrderSelectDate=pickedDate;
    notifyListeners();
  }
bool customerDetailsLoading=false;
  customerDetailsLoader(bool value){
    customerDetailsLoading=value;
    notifyListeners();
  }

   Future<CustomerDetailsModel?> getCustomerDetails(String customerId) async {
     try {
       debugPrint('Customer id $customerId');
       final docSnapshot = await db.collection('customers_test').doc(customerId).get();

       if (docSnapshot.exists) {
         debugPrint('Customer with phone $customerId exist');
         try {
           return CustomerDetailsModel.fromMap(docSnapshot.data()!, docSnapshot.id);
         } catch(e) {
           print("Error parsing customer data: ${e.toString()}");
           return null;
         }
       } else {
         debugPrint('Customer with phone $customerId does not exist');
         return null;
       }
     } catch (e) {
       debugPrint('Error getting customer profile: $e');
       return null;
     }
   }
   Future<SummaryDetailsModel?> getCompletedSalesSummaryDetails(String customerId,var startDate,var endDate) async {
     try {
       debugPrint('Fetching details for Customer ID: $customerId');
       final querySnapshot = await FirebaseFirestore.instance
           .collection("BILLS")
           .where('CUSTOMER_ID', isEqualTo: customerId)
           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
           .get();
       if (querySnapshot.docs.isNotEmpty) {
         debugPrint('Customer with ID $customerId exists');
         // Get the first document (or loop through all if needed)
         final doc = querySnapshot.docs.first;
         return SummaryDetailsModel.fromMap(doc.data(), doc.id);
       } else {
         debugPrint('Customer with ID $customerId does not exist');
         return null;
       }
     } catch (e) {
       debugPrint('Error fetching customer details: $e');
       return null;
     }
   }
   Future<void> fetchSalesCompletedDetails(BuildContext context, String customerId, String addedByPhone, String addedById, String addedByName) async {
     try {
       DateTime firstDate = DateTime(salesManHomeDateTime.year, salesManHomeDateTime.month,salesManHomeDateTime.day);
       DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
       final customerDetailsModel = await getCustomerDetails(customerId);
       if (customerDetailsModel == null) {
         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Customer details not found')));
         return;
       }
       final completedDetails = await getCompletedSalesSummaryDetails(customerId, firstDate, endDate);
       if (completedDetails != null) {
         callNext(
           CompletedSalesDetailsScreen(
             addedByPhone: addedByPhone,
             addedById: addedById,
             addedByName: addedByName,
             customerData: customerDetailsModel, summaryData: completedDetails,
           ),
           context,
         );
       } else {
         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Completed details not found')));
       }
     } catch (error) {
       customerDetailsLoader(false); // Ensure loading state is updated
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${error.toString()}')));
     }
   }


   Future<CancelledModel?> getCancelledDetails(String customerId,var startDate,var endDate) async {
     try {
       debugPrint('Fetching details for Customer ID: $customerId');
       final querySnapshot = await FirebaseFirestore.instance
           .collection("BILLS")
           .where('CUSTOMER_ID', isEqualTo: customerId)
           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
           .get();
       if (querySnapshot.docs.isNotEmpty) {
         debugPrint('Customer with ID $customerId exists');
         // Get the first document (or loop through all if needed)
         final doc = querySnapshot.docs.first;
         return CancelledModel.fromMap(doc.data(), doc.id);
       } else {
         debugPrint('Customer with ID $customerId does not exist');
         return null;
       }
     } catch (e) {
       debugPrint('Error fetching customer details: $e');
       return null;
     }
   }
   Future<void> fetchCustomerAndCancelledDetails(BuildContext context, String customerId, String addedByPhone, String addedById, String addedByName) async {
     try {
       DateTime firstDate = DateTime(salesManHomeDateTime.year, salesManHomeDateTime.month,salesManHomeDateTime.day);
       DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
       final customerDetailsModel = await getCustomerDetails(customerId);
       if (customerDetailsModel == null) {
         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Customer details not found')));
         return;
       }
       final cancelledDetails = await getCancelledDetails(customerId, firstDate, endDate);
       if (cancelledDetails != null) {
         callNext(
           CancelSalesDetailsScreenForBuilding(
             addedByPhone: addedByPhone,
             addedById: addedById,
             addedByName: addedByName,
             customerData: customerDetailsModel, cancelledData: cancelledDetails,
           ),
           context,
         );
       } else {
         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cancelled details not found')));
       }
     } catch (error) {
       customerDetailsLoader(false); // Ensure loading state is updated
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${error.toString()}')));
     }
   }
   createPhoneOrderBySalesMan(CustomerDetailsModel customerData,String addedById,String addedByName,String addedByPhone){

  HashMap<String, Object> phoneMap = HashMap();
  String key = "PHORD${DateTime.now().millisecondsSinceEpoch}";
  phoneMap["PHONE_ORDER_ID"]=key;
  phoneMap["ADDED_DATE"]=DateTime.now();
  phoneMap["ADDED_DATE_MILLI"]=DateTime.now().millisecondsSinceEpoch;
  phoneMap["CUSTOMER_NAME"]=customerData.name;
  phoneMap["CUSTOMER_PHONE"]=customerData.phone;
  phoneMap["CUSTOMER_ID"]=customerData.customerId;
  phoneMap["CUSTOMER_CATEGORY"]=customerData.classification;
  phoneMap["DSR_BOTTLE"]=customerData.requiredBottles;
  phoneMap["BUILDING_NAME"]=customerData.buildingName;
  phoneMap["BUILDING_NUMBER"]=customerData.buildingNumber;
  phoneMap["FLOOR_NUMBER"]=customerData.floor;
  phoneMap["ROOM_NUMBER"]=customerData.roomNumber;
  phoneMap["REGION"]=customerData.region;
  phoneMap["ROUTE"]=customerData.route;
  phoneMap["DELIVERY_TIME"]=selectedDeliveryTime;
  phoneMap["ORDER_BY_DATE"]=phoneOrderSelectDatetime!;
  phoneMap["ORDER_BY_DATE_MILLI"]=phoneOrderSelectDatetime!.millisecondsSinceEpoch;
  phoneMap["ORDER_BY_NAME"]=addedByName;
  phoneMap["ORDER_BY_ID"]=addedById;
  phoneMap["ORDER_BY_PHONE"]=addedByPhone;
  phoneMap["ORDER_BY_DESIGNATION"]='SALES_MAN';
  phoneMap["FIVE_GALLON_BOTTLE"]=dsrSaleCount;
  phoneMap["CUSTOMER_LATITUDE"]=customerData.latitude;
  phoneMap["CUSTOMER_LONGITUDE"]=customerData.longitude;
  phoneMap["PHONE_ORDER_STATUS"]="PENDING";

db.collection("PHONE_ORDERS").doc(key).set(phoneMap);
notifyListeners();
}

List<SalesManPhoneOrderModel>saleManPhoneOrdersList=[];
fetchPhoneOrders(String addedById){
  saleManPhoneOrdersList.clear();
    db.collection("PHONE_ORDERS").where("ORDER_BY_ID",isEqualTo:addedById).get().then((value){
      if(value.docs.isNotEmpty){
        saleManPhoneOrdersList.clear();
        for(var element in value.docs){
          Map<dynamic,dynamic>map=element.data();
          DateTime orderDate = DateTime.now();
          if (map['ORDER_BY_DATE'] != null) {
            Timestamp timestamp = map['ORDER_BY_DATE'];
            orderDate = timestamp.toDate();
          }
          saleManPhoneOrdersList.add(SalesManPhoneOrderModel(
              map["PHONE_ORDER_ID"]??"",
              map["CUSTOMER_ID"]??"",
              map["CUSTOMER_NAME"]??"",
              map["CUSTOMER_PHONE"]??"",
              map["PHONE_ORDER_STATUS"]??"",
              map["REGION"]??"",
              map["ROOM_NUMBER"]??"",
              map["ROUTE_NUMBER"]??"",
              map["FLOOR_NUMBER"]??"",
              map["DELIVERY_TIME"]??"",
            orderDate,
              map["FIVE_GALLON_BOTTLE"]??0,
          ));
          notifyListeners();

        }

      }

    });
    
}
/// fetch service agreements
   
   fetchServiceAgreements(String customerId){
  db.collection("SERVICE_AGREEMENTS").where("CUSTOMER_ID",isEqualTo:customerId).get().then((value){
    if(value.docs.isNotEmpty){
      for(var element in value.docs){
        Map<dynamic,dynamic>map=element.data();


      }

    }

  });
  
   }


  String selectedSalePaymentType = '';
  void setSelectedValue(String? value) {
    selectedSalePaymentType = value ?? '';
    notifyListeners();
  }
   selectPetBottlesAndTissue(String product){
     int index = petBottlesWithTissueList.indexWhere((element) => element.productName == product);
     petBottlesWithTissueList[index].isSelected=true;
     petBottlesWithTissueList[index].salesCount=1;
     notifyListeners();
   }
   unselectPetBottlesAndTissue(String product){
     int index = petBottlesWithTissueList.indexWhere((element) => element.productName == product);
     petBottlesWithTissueList[index].isSelected=false;
     petBottlesWithTissueList[index].plans='';
     petBottlesWithTissueList[index].salesCount=0;
     notifyListeners();
   }

   List<ProductModel>petBottlesWithTissueList=[];
   fetchPetBottlesAndTissue(){
     petBottlesWithTissueList.clear();
     petBottlesWithTissueList= salesExecutiveProvider.productsList
         .where((item) => item.productCategory == "Pet Bottles" ||
         item.productName == "Riviere Tissue")
         .toList();
  }
   List<ProductModel> getSelectedProductsItems() {
     return petBottlesWithTissueList.where((e)=>e.isSelected&&e.salesCount!=0).toList();
   }
  bool isLoadingSale=false;
   loadingSales(bool value){
     isLoadingSale=value;
     notifyListeners();
   }

   double salesDetailsGrandTotal=0;
clearSaleDetailsControllers(){
  selectedSalePaymentType = '';
  isCancelAgreement="";
  salesDetailsGrandTotal=0;
  extraAgreementGrandTotal=0;
  returnAgreementGrandTotal=0;
  lostAgreementGrandTotal=0;
  cancelAgreementGrandTotal=0;
  dsrSaleCount=0;
  isAgreementGenerated=false;
  for(var element in petBottlesWithTissueList){
    element.isSelected=false;
    element.salesCount=0;
  }
     notifyListeners();
}
notifySalesShowCount(CustomerDetailsModel customerData){
  showDSRSaleCount=customerData.dsrBottles;
  notifyListeners();
}

salesDetailsGrandTotalSum(CustomerDetailsModel customerData){
  salesDetailsGrandTotal=0;
  double productTotal=petBottlesWithTissueList.where((e)=>e.isSelected).fold(0.0, (total, product) => total + product.price*product.salesCount);
  salesDetailsGrandTotal=(customerData.customerPrice*dsrSaleCount+productTotal+extraAgreementGrandTotal+returnAgreementGrandTotal+cancelAgreementGrandTotal+lostAgreementGrandTotal);

  notifyListeners();

}
   showOtherProducts(CustomerDetailsModel customerData) {
     var productsList = customerData.products.values.toList();
     DateTime now = DateTime.now();
     for (var product in productsList) {
       int index = petBottlesWithTissueList.indexWhere((e) => e.productId == product.productId);
       if (index != -1) {
         switch (product.plans) {
           case "One Time":
             petBottlesWithTissueList[index].isSelected = false;
             break;
           case "Weekly":
             Duration timeSinceLastService = now.difference(customerData.lastServiceDate!);
             double daysSinceLastService = timeSinceLastService.inHours / 24.0;
             debugPrint("Days since last service: ${daysSinceLastService.toStringAsFixed(2)}");
             debugPrint("Hours since last service: ${timeSinceLastService.inHours}");
             if (daysSinceLastService >= 6.0) {
               petBottlesWithTissueList[index].isSelected = true;
               petBottlesWithTissueList[index].plans = product.plans;
               petBottlesWithTissueList[index].salesCount = product.quantity;
               debugPrint("Weekly service is due - ${daysSinceLastService.toStringAsFixed(2)} days passed");
             }
             break;
           case "Monthly":
             Duration timeSinceLastService = now.difference(customerData.lastServiceDate!);
             double daysSinceLastService = timeSinceLastService.inHours / 24.0;
             debugPrint("Days since last service: ${daysSinceLastService.toStringAsFixed(2)}");

             if (daysSinceLastService >= 27) {
               petBottlesWithTissueList[index].isSelected = true;
               petBottlesWithTissueList[index].plans = product.plans;
               petBottlesWithTissueList[index].salesCount = product.quantity;
             }
             break;
           default:
             break;
         }
       }
     }

     notifyListeners();
   }
   void decrementProduct(ProductModel item) {
     if (item.salesCount > 0) {
       item.salesCount--;
     }
     notifyListeners();
   }
   void incrementProduct(ProductModel item) {
     item.salesCount++;
     notifyListeners();
   }
   selectedPlanType(String value,ProductModel item){
     item.plans=value;
     notifyListeners();
   }
   removeProductFromList(ProductModel item){
     item.isSelected=false;
     notifyListeners();
   }

   bool isAgreementGenerated=false;
notifyAgreementPdf(bool value){
  isAgreementGenerated=value;
  notifyListeners();
}
/// important part of salesman

addDailySales(CustomerDetailsModel customerData,String key) async {
  final userData = await getUserData();

  HashMap<String, Object> salesMap = HashMap();
  HashMap<String, Object> extraAgreementMap = HashMap();
  HashMap<String, Object> returnAgreementMap = HashMap();
  HashMap<String, Object> lostAgreementMap = HashMap();
  HashMap<String, Object> cancelAgreementMap = HashMap();

  salesMap["ADDED_BY_ID"]=userData["userId"]??"";
  salesMap["ADDED_BY_NAME"]=userData["userName"]??"";
  salesMap["ADDED_BY_PHONE"]=userData["phoneNumber"]??"";
  salesMap["ADDED_BY_DESIGNATION"]="SALESMAN";
  salesMap["STATUS"]="ACTIVE";
  salesMap["DSR_BOTTLES"]=showDSRSaleCount;
  salesMap["LAST_SERVICE_QUANTITY"]=dsrSaleCount;
  salesMap["RETURN_BOTTLES"]=dsrSaleCount;
  salesMap["TOTAL_FIVE_GALLON_BOTTLE_PRICE"]=customerData.customerPrice*dsrSaleCount;
  salesMap["PAYMENT_TYPE"]=selectedSalePaymentType;
  salesMap["CUSTOMER_ID"]=customerData.customerId;
  salesMap["CUSTOMER_PHONE"]=customerData.phone;
  salesMap["CUSTOMER_NAME"]=customerData.name;
  salesMap["ROUTE_NUMBER"]=customerData.route;
  salesMap["BUILDING_NAME"]=customerData.buildingName;
  salesMap["BUILDING_NUMBER"]=customerData.buildingNumber;
  salesMap["BUILDING_LOCATION"]=customerData.buildingLocation;
  salesMap["CUSTOMER_PRICE"]=customerData.customerPrice;
  salesMap["REGION"]=customerData.region;
  salesMap["FLOOR"]=customerData.floor;
  salesMap["ADDED_DATE"]=FieldValue.serverTimestamp();
  salesMap["ADDED_DATE_MILLIS"]=DateTime.now().microsecondsSinceEpoch;
  salesMap["GRAND_TOTAL"]=salesDetailsGrandTotal;
  /// extra agreements

  Map<String, dynamic> updateExtraFiveGallonBottleMap = {};
  Map<String, dynamic> extraProductsMap = {};
  for (var accessories in getSelectedExtraAgreementItems()) {
    extraProductsMap[accessories.productName] = {
      'BILL_ID': "${customerData.route}_$key",
      'PRODUCT_ID': accessories.productId,
      'NAME': accessories.productName,
      'PRICE': accessories.price,
      'QUANTITY': accessories.salesCount,
      'PLAN': accessories.plans,
      'CATEGORY': accessories.productCategory,
    };
  }
  if (customerData.fiveGallonBottle!.depositPrice != 0) {
    updateExtraFiveGallonBottleMap['FIVE_GALLON_BOTTLE.DEPOSIT_PRICE'] =customerData.fiveGallonBottle!.depositPrice;
  }
  if (customerData.fiveGallonBottle!.facilityPrice != 0) {
    updateExtraFiveGallonBottleMap['FIVE_GALLON_BOTTLE.FACILITY_PRICE'] =customerData.fiveGallonBottle!.facilityPrice;
  }
  if (extraFiveGallonDepositQty != 0) {
    updateExtraFiveGallonBottleMap['FIVE_GALLON_BOTTLE.DEPOSIT'] = FieldValue.increment(extraFiveGallonDepositQty);
  }
  if (extraFiveGallonFacilityQty != 0) {
    updateExtraFiveGallonBottleMap['FIVE_GALLON_BOTTLE.FACILITY'] = FieldValue.increment(extraFiveGallonFacilityQty);
  }
  if (extraFiveGallonTotalPrice != 0) {
    updateExtraFiveGallonBottleMap['FIVE_GALLON_BOTTLE.TOTAL_PRICE'] = FieldValue.increment(extraFiveGallonTotalPrice);
  }
  if ((extraFiveGallonDepositQty != 0 || extraFiveGallonFacilityQty != 0)) {
    updateExtraFiveGallonBottleMap['FIVE_GALLON_BOTTLE.TOTAL_COUNT'] =
        FieldValue.increment(extraFiveGallonDepositQty + extraFiveGallonFacilityQty);
  }

  if (updateExtraFiveGallonBottleMap.isNotEmpty && customerData.customerId.isNotEmpty||getSelectedExtraAgreementItems().any((product) => product.isSelected)) {
    salesMap["PRODUCTS"]=extraProductsMap;
    extraAgreementMap["PRODUCTS"]=extraProductsMap;
    salesMap["FIVE_GALLON_BOTTLE"]={
      "DEPOSIT":extraFiveGallonDepositQty,
      "FACILITY":extraFiveGallonFacilityQty,
      "TOTAL_PRICE":extraFiveGallonTotalPrice,
      "TOTAL_COUNT":extraFiveGallonDepositQty + extraFiveGallonFacilityQty,
    };
    if (salesMap["FIVE_GALLON_BOTTLE"] case Map<dynamic, dynamic> existingMap) {
      extraAgreementMap["FIVE_GALLON_BOTTLE"] = Map.from(existingMap);
    } else {
      extraAgreementMap["FIVE_GALLON_BOTTLE"] = {};
    }
    await  db.collection("customers_test").doc(customerData.customerId).update({...updateExtraFiveGallonBottleMap,"ACTIVE_ACCESSORIES":extraProductsMap},);
    salesMap["BILL_ID"]="${customerData.route}_$key";
    salesMap["TOTAL_PRICE"]=extraAgreementGrandTotal;

    String agreementId="Ex$key";
    salesMap["AGREEMENT_TYPE"]="EXTRA";
    extraAgreementMap["AGREEMENT_TYPE"]="EXTRA";
    extraAgreementMap["DSR_BOTTLES"]=showDSRSaleCount;
    extraAgreementMap["REQUIRED_BOTTLES"]=customerData.dsrBottles;
    extraAgreementMap["CUSTOMER_TYPE"]=customerData.classification;
    extraAgreementMap["CUSTOMER_ID"]=customerData.customerId;
    extraAgreementMap["CUSTOMER_NAME"]=customerData.name;
    extraAgreementMap["CUSTOMER_PHONE"]=customerData.phone;
    extraAgreementMap["STREET"]=customerData.streetName;
    extraAgreementMap["BUILDING_NAME"]=customerData.buildingName;
    extraAgreementMap["BUILDING_NUMBER"]=customerData.buildingNumber;
    extraAgreementMap["LANDMARK"]=customerData.landMark;
    extraAgreementMap["REGION"]=customerData.region;
    extraAgreementMap["ROUTE_NUMBER"]=customerData.route;
    extraAgreementMap["AGREEMENT_ID"]=agreementId;
    extraAgreementMap["ADDED_BY_ID"]=userData["userId"]??"";
    extraAgreementMap["ADDED_BY_NAME"]=userData["userName"]??"";
    extraAgreementMap["ADDED_BY_PHONE"]=userData["phoneNumber"]??"";
    extraAgreementMap["ADDED_BY_DATE"]=FieldValue.serverTimestamp();
    extraAgreementMap["ADDED_ADMIN_TYPE"]="SALESMAN";
    extraAgreementMap["ADDED_BY_DATE_MILLIS"]=DateTime.now().microsecondsSinceEpoch;
    extraAgreementMap["PAYMENT_TYPE"]=selectedSalePaymentType;
    extraAgreementMap["TOTAL_PRICE"]=extraAgreementGrandTotal;
    db.collection("SERVICE_AGREEMENTS").doc(agreementId).set(extraAgreementMap);
  }

  /// Return agreement
  Map<String, dynamic> updateReturnFiveGallonBottleMap = {};
  Map<String, dynamic> returnProductsMap = {};
  for (var accessories in getSelectedReturnAgreementItems()) {
    returnProductsMap[accessories.productName] = {
      'BILL_ID': "${customerData.route}_$key",
      'PRODUCT_ID': accessories.productId,
      'NAME': accessories.productName,
      'PRICE': accessories.price,
      'QUANTITY': accessories.saleCount,
      'PLAN': accessories.plans,
      'CATEGORY': accessories.category,
    };
  }
  if (customerData.fiveGallonBottle!.depositPrice != 0) {
    updateReturnFiveGallonBottleMap['FIVE_GALLON_BOTTLE.DEPOSIT_PRICE'] =customerData.fiveGallonBottle!.depositPrice;
  }
  if (customerData.fiveGallonBottle!.facilityPrice != 0) {
    updateReturnFiveGallonBottleMap['FIVE_GALLON_BOTTLE.FACILITY_PRICE'] =customerData.fiveGallonBottle!.facilityPrice;
  }
  if (fiveGallonReturnDeposit != 0) {
    updateReturnFiveGallonBottleMap['FIVE_GALLON_BOTTLE.DEPOSIT'] = FieldValue.increment(-fiveGallonReturnDeposit);
  }
  if (fiveGallonReturnFacility != 0) {
    updateReturnFiveGallonBottleMap['FIVE_GALLON_BOTTLE.FACILITY'] = FieldValue.increment(-fiveGallonReturnFacility);
  }
  if (returnFiveGallonTotalPrice != 0) {
    updateReturnFiveGallonBottleMap['FIVE_GALLON_BOTTLE.TOTAL_PRICE'] = FieldValue.increment(-returnFiveGallonTotalPrice);
  }
  if (fiveGallonReturnDeposit != 0 || fiveGallonReturnFacility != 0) {
    updateReturnFiveGallonBottleMap['FIVE_GALLON_BOTTLE.TOTAL_COUNT'] = FieldValue.increment(-(fiveGallonReturnDeposit+fiveGallonReturnFacility));
  }
  if (updateReturnFiveGallonBottleMap.isNotEmpty && customerData.customerId.isNotEmpty||returnAccessoriesList.any((product) => product.saleCount!=0)) {
    salesMap["PRODUCTS"]=returnProductsMap;
    returnAgreementMap["PRODUCTS"]=returnProductsMap;
    salesMap["FIVE_GALLON_BOTTLE"]={
      "DEPOSIT":fiveGallonReturnDeposit,
      "FACILITY":fiveGallonReturnFacility,
      "TOTAL_PRICE":returnFiveGallonTotalPrice,
      "TOTAL_COUNT":fiveGallonReturnDeposit+fiveGallonReturnFacility,
    };
    if (salesMap["FIVE_GALLON_BOTTLE"] case Map<dynamic, dynamic> existingMap) {
      returnAgreementMap["FIVE_GALLON_BOTTLE"] = Map.from(existingMap);
    }
    else {
      returnAgreementMap["FIVE_GALLON_BOTTLE"] = {};
    }
    await db.collection("customers_test").doc(customerData.customerId).update({...updateReturnFiveGallonBottleMap,"ACTIVE_ACCESSORIES":returnProductsMap},);
    salesMap["BILL_ID"]="${customerData.route}_$key";
    salesMap["TOTAL_PRICE"]=returnAgreementGrandTotal;

    String agreementId="Rt$key";
    salesMap["AGREEMENT_TYPE"]="RETURN";
    returnAgreementMap["AGREEMENT_TYPE"]="RETURN";
    returnAgreementMap["DSR_BOTTLES"]=showDSRSaleCount;
    returnAgreementMap["REQUIRED_BOTTLES"]=customerData.dsrBottles;
    returnAgreementMap["CUSTOMER_TYPE"]=customerData.classification;
    returnAgreementMap["CUSTOMER_ID"]=customerData.customerId;
    returnAgreementMap["CUSTOMER_NAME"]=customerData.name;
    returnAgreementMap["CUSTOMER_PHONE"]=customerData.phone;
    returnAgreementMap["STREET"]=customerData.streetName;
    returnAgreementMap["BUILDING_NAME"]=customerData.buildingName;
    returnAgreementMap["BUILDING_NUMBER"]=customerData.buildingNumber;
    returnAgreementMap["LANDMARK"]=customerData.landMark;
    returnAgreementMap["REGION"]=customerData.region;
    returnAgreementMap["ROUTE_NUMBER"]=customerData.route;
    returnAgreementMap["AGREEMENT_ID"]=agreementId;
    returnAgreementMap["ADDED_BY_ID"]=userData["userId"]??"";
    returnAgreementMap["ADDED_BY_NAME"]=userData["userName"]??"";
    returnAgreementMap["ADDED_BY_PHONE"]=userData["phoneNumber"]??"";
    returnAgreementMap["ADDED_BY_DATE"]=FieldValue.serverTimestamp();
    returnAgreementMap["ADDED_ADMIN_TYPE"]="SALESMAN";
    returnAgreementMap["ADDED_BY_DATE_MILLIS"]=DateTime.now().microsecondsSinceEpoch;
    returnAgreementMap["PAYMENT_TYPE"]=selectedSalePaymentType;
    returnAgreementMap["TOTAL_PRICE"]=returnAgreementGrandTotal;
    db.collection("SERVICE_AGREEMENTS").doc(agreementId).set(returnAgreementMap);

  }

  /// pet bottles

  if(petBottlesWithTissueList.any((e)=>e.isSelected&&e.salesCount!=0)){
    Map<String, dynamic> productsMap = {};
    for(var products in petBottlesWithTissueList.where((e)=>e.isSelected&&e.salesCount!=0).toSet().toList()){
      productsMap[products.productName] = {
        'BILL_ID': "${customerData.route}_$key",
        'PRODUCT_ID': products.productId,
        'NAME': products.productName,
        'PRICE': products.price,
        'QUANTITY': products.salesCount,
        'PLAN': products.plans,
        'CATEGORY': products.productCategory,
      };
    }
    salesMap["PRODUCTS"]=productsMap;
    await db.collection("customers_test").doc(customerData.customerId).update(salesMap);
  }
  if(isCancelAgreement=="YES"){
    // First process the lost agreement
    Map<String, dynamic> updateLostFiveGallonBottleMap = {};
    Map<String, dynamic> lostProductsMap = {};
    for (var accessories in getSelectedLostAgreementItems()) {
      lostProductsMap[accessories.productName] = {
        'BILL_ID': "${customerData.route}_$key",
        'PRODUCT_ID': accessories.productId,
        'NAME': accessories.productName,
        'PRICE': accessories.price,
        'QUANTITY': accessories.saleCount,
        'PLAN': accessories.plans,
        'CATEGORY': accessories.category,
      };
    }
    if (customerData.fiveGallonBottle!.depositPrice != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.DEPOSIT_PRICE'] =customerData.fiveGallonBottle!.depositPrice;
    }
    if (customerData.fiveGallonBottle!.facilityPrice != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.FACILITY_PRICE'] =customerData.fiveGallonBottle!.facilityPrice;
    }
    if (fiveGallonLostDeposit != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.DEPOSIT'] = FieldValue.increment(-fiveGallonLostDeposit);
    }
    if (fiveGallonLostFacility != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.FACILITY'] = FieldValue.increment(-fiveGallonLostFacility);
    }
    if (lostFiveGallonTotalPrice != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.TOTAL_PRICE'] = FieldValue.increment(-lostFiveGallonTotalPrice);
    }
    if (fiveGallonLostDeposit != 0 || fiveGallonLostFacility != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.TOTAL_COUNT'] = FieldValue.increment(-(fiveGallonLostDeposit+fiveGallonLostFacility));
    }

    // Record lost agreement if there's something to record
    if (updateLostFiveGallonBottleMap.isNotEmpty && customerData.customerId.isNotEmpty||lostAccessoriesList.any((product) => product.saleCount!=0)) {
      salesMap["PRODUCTS"]=lostProductsMap;
      lostAgreementMap["PRODUCTS"]=lostProductsMap;
      salesMap["FIVE_GALLON_BOTTLE"]={
        "DEPOSIT":fiveGallonLostDeposit,
        "FACILITY":fiveGallonLostFacility,
        "TOTAL_PRICE":lostFiveGallonTotalPrice,
        "TOTAL_COUNT":fiveGallonLostDeposit+fiveGallonLostFacility,
      };
      if (salesMap["FIVE_GALLON_BOTTLE"] case Map<dynamic, dynamic> existingMap) {
        lostAgreementMap["FIVE_GALLON_BOTTLE"] = Map.from(existingMap);
      } else {
        lostAgreementMap["FIVE_GALLON_BOTTLE"] = {};
      }

      // Apply the lost agreement updates to the customer
      db.collection("customers_test").doc(customerData.customerId).update({...updateLostFiveGallonBottleMap,"ACTIVE_ACCESSORIES":lostProductsMap},);

      salesMap["BILL_ID"]="${customerData.route}_$key";
      salesMap["TOTAL_PRICE"]=lostAgreementGrandTotal;

      String agreementId="Lt$key";
      salesMap["AGREEMENT_TYPE"]="LOST";
      lostAgreementMap["AGREEMENT_TYPE"]="LOST";
      lostAgreementMap["DSR_BOTTLES"]=showDSRSaleCount;
      lostAgreementMap["REQUIRED_BOTTLES"]=customerData.dsrBottles;
      lostAgreementMap["CUSTOMER_TYPE"]=customerData.classification;
      lostAgreementMap["CUSTOMER_ID"]=customerData.customerId;
      lostAgreementMap["CUSTOMER_NAME"]=customerData.name;
      lostAgreementMap["CUSTOMER_PHONE"]=customerData.phone;
      lostAgreementMap["STREET"]=customerData.streetName;
      lostAgreementMap["BUILDING_NAME"]=customerData.buildingName;
      lostAgreementMap["BUILDING_NUMBER"]=customerData.buildingNumber;
      lostAgreementMap["LANDMARK"]=customerData.landMark;
      lostAgreementMap["REGION"]=customerData.region;
      lostAgreementMap["ROUTE_NUMBER"]=customerData.route;
      lostAgreementMap["AGREEMENT_ID"]=agreementId;
      lostAgreementMap["ADDED_BY_ID"]=userData["userId"]??"";
      lostAgreementMap["ADDED_BY_NAME"]=userData["userName"]??"";
      lostAgreementMap["ADDED_BY_PHONE"]=userData["phoneNumber"]??"";
      lostAgreementMap["ADDED_BY_DATE"]=FieldValue.serverTimestamp();
      lostAgreementMap["ADDED_ADMIN_TYPE"]="SALESMAN";
      lostAgreementMap["ADDED_BY_DATE_MILLIS"]=DateTime.now().microsecondsSinceEpoch;
      lostAgreementMap["PAYMENT_TYPE"]=selectedSalePaymentType;
      lostAgreementMap["TOTAL_PRICE"]=lostAgreementGrandTotal;
      db.collection("SERVICE_AGREEMENTS").doc(agreementId).set(lostAgreementMap);
    }

    // Now process the cancel agreement using the same lost values
    Map<String, dynamic> cancelProductsMap = {};
    for(var product in getSelectedCancelAgreementItems(customerData)){
      cancelProductsMap[product.productName] = {
        'BILL_ID': "${customerData.route}_$key",
        'PRODUCT_ID': product.productId,
        'NAME': product.productName,
        'PRICE': product.price,
        'QUANTITY': product.saleCount,
        'PLAN': product.plans,
        'CATEGORY': product.category,
      };
    }

    // Process cancel agreement if there's something to cancel
    if ((updateLostFiveGallonBottleMap.isNotEmpty || getSelectedCancelAgreementItems(customerData).any((product) => product.saleCount!=0)) && customerData.customerId.isNotEmpty) {
      salesMap["PRODUCTS"] = cancelProductsMap;
      cancelAgreementMap["PRODUCTS"] = cancelProductsMap;

      // Use lost agreement values for the cancel agreement
      salesMap["FIVE_GALLON_BOTTLE"] = {
        "DEPOSIT_PRICE": customerData.fiveGallonBottle!.depositPrice,
        "FACILITY_PRICE": customerData.fiveGallonBottle!.facilityPrice,
        "DEPOSIT": fiveGallonLostDeposit,
        "FACILITY": fiveGallonLostFacility,
        "TOTAL_PRICE": lostFiveGallonTotalPrice,
        "TOTAL_COUNT": fiveGallonLostDeposit + fiveGallonLostFacility,
      };

      if (salesMap["FIVE_GALLON_BOTTLE"] case Map<dynamic, dynamic> existingMap) {
        cancelAgreementMap["FIVE_GALLON_BOTTLE"] = Map.from(existingMap);
      }
      else {
        cancelAgreementMap["FIVE_GALLON_BOTTLE"] = {};
      }

      // We already updated the customer with the lost values, so no need to update again
      // Just creating the cancel agreement record

      salesMap["BILL_ID"] = "${customerData.route}_$key";
      salesMap["TOTAL_PRICE"] = cancelAgreementGrandTotal;

      String agreementId = "Cl$key";
      salesMap["AGREEMENT_TYPE"] = "CANCEL";
      cancelAgreementMap["AGREEMENT_TYPE"] = "CANCEL";
      cancelAgreementMap["DSR_BOTTLES"] = showDSRSaleCount;
      cancelAgreementMap["REQUIRED_BOTTLES"] = customerData.dsrBottles;
      cancelAgreementMap["CUSTOMER_TYPE"] = customerData.classification;
      cancelAgreementMap["CUSTOMER_ID"] = customerData.customerId;
      cancelAgreementMap["CUSTOMER_NAME"] = customerData.name;
      cancelAgreementMap["CUSTOMER_PHONE"] = customerData.phone;
      cancelAgreementMap["STREET"] = customerData.streetName;
      cancelAgreementMap["BUILDING_NAME"] = customerData.buildingName;
      cancelAgreementMap["BUILDING_NUMBER"] = customerData.buildingNumber;
      cancelAgreementMap["LANDMARK"] = customerData.landMark;
      cancelAgreementMap["REGION"] = customerData.region;
      cancelAgreementMap["ROUTE_NUMBER"] = customerData.route;
      cancelAgreementMap["AGREEMENT_ID"] = agreementId;
      cancelAgreementMap["ADDED_BY_ID"] = userData["userId"]??"";
      cancelAgreementMap["ADDED_BY_NAME"] = userData["userName"]??"";
      cancelAgreementMap["ADDED_BY_PHONE"] = userData["phoneNumber"]??"";
      cancelAgreementMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
      cancelAgreementMap["ADDED_ADMIN_TYPE"] = "SALESMAN";
      cancelAgreementMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().microsecondsSinceEpoch;
      cancelAgreementMap["PAYMENT_TYPE"] = selectedSalePaymentType;
      cancelAgreementMap["TOTAL_PRICE"] = cancelAgreementGrandTotal;
      db.collection("SERVICE_AGREEMENTS").doc(agreementId).set(cancelAgreementMap);
    }
  }
  else{
    Map<String, dynamic> updateLostFiveGallonBottleMap = {};
    Map<String, dynamic> lostProductsMap = {};
    for (var accessories in getSelectedLostAgreementItems()) {
      lostProductsMap[accessories.productName] = {
        'BILL_ID': "${customerData.route}_$key",
        'PRODUCT_ID': accessories.productId,
        'NAME': accessories.productName,
        'PRICE': accessories.price,
        'QUANTITY': accessories.saleCount,
        'PLAN': accessories.plans,
        'CATEGORY': accessories.category,
      };
    }
    if (customerData.fiveGallonBottle!.depositPrice != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.DEPOSIT_PRICE'] =customerData.fiveGallonBottle!.depositPrice;
    }
    if (customerData.fiveGallonBottle!.facilityPrice != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.FACILITY_PRICE'] =customerData.fiveGallonBottle!.facilityPrice;
    }
    if (fiveGallonLostDeposit != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.DEPOSIT'] = FieldValue.increment(-fiveGallonLostDeposit);
    }
    if (fiveGallonLostFacility != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.FACILITY'] = FieldValue.increment(-fiveGallonLostFacility);
    }
    if (lostFiveGallonTotalPrice != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.TOTAL_PRICE'] = FieldValue.increment(-lostFiveGallonTotalPrice);
    }
    if (fiveGallonLostDeposit != 0 || fiveGallonLostFacility != 0) {
      updateLostFiveGallonBottleMap['FIVE_GALLON_BOTTLE.TOTAL_COUNT'] = FieldValue.increment(-(fiveGallonLostDeposit+fiveGallonLostFacility));
    }
    if (updateLostFiveGallonBottleMap.isNotEmpty && customerData.customerId.isNotEmpty||lostAccessoriesList.any((product) => product.saleCount!=0)) {
      salesMap["PRODUCTS"]=lostProductsMap;
      lostAgreementMap["PRODUCTS"]=lostProductsMap;
      salesMap["FIVE_GALLON_BOTTLE"]={
        "DEPOSIT_PRICE":customerData.fiveGallonBottle!.depositPrice,
        "FACILITY_PRICE":customerData.fiveGallonBottle!.facilityPrice,
        "DEPOSIT":fiveGallonLostDeposit,
        "FACILITY":fiveGallonLostFacility,
        "TOTAL_PRICE":lostFiveGallonTotalPrice,
        "TOTAL_COUNT":fiveGallonLostDeposit+fiveGallonLostFacility,
      };
      if (salesMap["FIVE_GALLON_BOTTLE"] case Map<dynamic, dynamic> existingMap) {
        lostAgreementMap["FIVE_GALLON_BOTTLE"] = Map.from(existingMap);
      } else {
        lostAgreementMap["FIVE_GALLON_BOTTLE"] = {};
      }
      db.collection("customers_test").doc(customerData.customerId).update({...updateLostFiveGallonBottleMap,"ACTIVE_ACCESSORIES":lostProductsMap},);
      salesMap["BILL_ID"]="${customerData.route}_$key";
      salesMap["TOTAL_PRICE"]=lostAgreementGrandTotal;

      String agreementId="Lt$key";
      salesMap["AGREEMENT_TYPE"]="LOST";
      lostAgreementMap["AGREEMENT_TYPE"]="LOST";
      lostAgreementMap["DSR_BOTTLES"]=showDSRSaleCount;
      lostAgreementMap["REQUIRED_BOTTLES"]=customerData.dsrBottles;
      lostAgreementMap["CUSTOMER_TYPE"]=customerData.classification;
      lostAgreementMap["CUSTOMER_ID"]=customerData.customerId;
      lostAgreementMap["CUSTOMER_NAME"]=customerData.name;
      lostAgreementMap["CUSTOMER_PHONE"]=customerData.phone;
      lostAgreementMap["STREET"]=customerData.streetName;
      lostAgreementMap["BUILDING_NAME"]=customerData.buildingName;
      lostAgreementMap["BUILDING_NUMBER"]=customerData.buildingNumber;
      lostAgreementMap["LANDMARK"]=customerData.landMark;
      lostAgreementMap["REGION"]=customerData.region;
      lostAgreementMap["ROUTE_NUMBER"]=customerData.route;
      lostAgreementMap["AGREEMENT_ID"]=agreementId;
      lostAgreementMap["ADDED_BY_ID"]=userData["userId"]??"";
      lostAgreementMap["ADDED_BY_NAME"]=userData["userName"]??"";
      lostAgreementMap["ADDED_BY_PHONE"]=userData["phoneNumber"]??"";
      lostAgreementMap["ADDED_BY_DATE"]=FieldValue.serverTimestamp();
      lostAgreementMap["ADDED_ADMIN_TYPE"]="SALESMAN";
      lostAgreementMap["ADDED_BY_DATE_MILLIS"]=DateTime.now().microsecondsSinceEpoch;
      lostAgreementMap["PAYMENT_TYPE"]=selectedSalePaymentType;
      lostAgreementMap["TOTAL_PRICE"]=lostAgreementGrandTotal;
      db.collection("SERVICE_AGREEMENTS").doc(agreementId).set(lostAgreementMap);
    }
  }

  db.collection("BILLS").doc("${customerData.route}_$key").set(salesMap);
debugPrint("skkkkkkkkkkkkkkkkk : ${customerData.customerId}");
db.collection("customers_test").doc(customerData.customerId).update({'DSR_BOTTLES':showDSRSaleCount,
  'LAST_SERVICE_DATE':DateTime.now(),"LAST_SERVICE_QUANTITY":dsrSaleCount},);
  loadingSales(false);
notifyListeners();
}

/// lost service agreements
   int lostDepositQuantity = 0;
   int fiveGallonLostFacility = 0;
   int fiveGallonLostDeposit = 0;
   double lostAgreementGrandTotal=0;
   double lostFiveGallonTotalPrice=0;
   List<ProductsModel>lostAccessoriesList=[];
   void incrementLostQuantity(int deposit, int facility,double depositPrice) {
     int totalQuantity = deposit + facility;
     if (lostDepositQuantity < totalQuantity) {
       lostDepositQuantity++;
       showDSRSaleCount--;
       if (facility > fiveGallonLostFacility) {
         fiveGallonLostFacility++;
         lostFiveGallonTotalPrice=fiveGallonLostFacility*depositPrice;
         lostGrandTotal();
       } else {
         fiveGallonLostDeposit++;
       }
     }
     notifyListeners();
   }
   void decrementLostQuantity(double depositPrice) {
     if (lostDepositQuantity > 0) {
       lostDepositQuantity--;
       showDSRSaleCount++;
       if (fiveGallonLostDeposit > 0) {
         fiveGallonLostDeposit--;
       } else if (fiveGallonLostFacility > 0) {
         fiveGallonLostFacility--;
         lostFiveGallonTotalPrice=fiveGallonLostFacility*depositPrice;
         lostGrandTotal();
       }
     }
     notifyListeners();
   }
   void lostIncrementAccessoriesSale(String productId) {
     int index = lostAccessoriesList.indexWhere((item) => item.productId == productId);
     if (index != -1 && lostAccessoriesList[index].quantity > lostAccessoriesList[index].saleCount) {
       lostAccessoriesList[index] = lostAccessoriesList[index].copyWith(
         saleCount: lostAccessoriesList[index].saleCount + 1,
       );
       notifyListeners();
     }
   }
   void lostDecrementAccessoriesSale(String productId) {
     int index = lostAccessoriesList.indexWhere((item) => item.productId == productId);
     if (index != -1 && lostAccessoriesList[index].saleCount > 0) {
       lostAccessoriesList[index] = lostAccessoriesList[index].copyWith(
         saleCount: lostAccessoriesList[index].saleCount - 1,
       );
       notifyListeners();
     }
   }
   clearLostControllers(){
     lostDepositQuantity = 0;
     fiveGallonLostFacility = 0;
     fiveGallonLostDeposit = 0;
     lostAgreementGrandTotal=0;
     lostFiveGallonTotalPrice=0;
     for(var element in lostAccessoriesList){
       element.saleCount=0;
     }
     notifyListeners();

   }
   setLostAccessoriesList(CustomerDetailsModel customerData,){
     lostAccessoriesList.clear();
     lostAccessoriesList = customerData.products.values
         .where((e) => e.category == "Accessories"&&e.plans!="Sale")
         .map((e) => e as ProductsModel).toList();
     for(var element in lostAccessoriesList){
       element.saleCount=0;
     }
     notifyListeners();
   }
   List<ProductsModel> getSelectedLostAgreementItems() {
     return lostAccessoriesList.where((e) => e.saleCount!=0).toList();
   }
   lostGrandTotal(){
     lostAgreementGrandTotal=0;
     double totalAccessoriesAmount = lostAccessoriesList.where((product) => product.saleCount != 0).fold(0.0, (total, product) => total + product.price*product.saleCount);
     lostAgreementGrandTotal = totalAccessoriesAmount +lostFiveGallonTotalPrice;
     notifyListeners();
   }
/// return service agreements
List<ProductsModel>returnAccessoriesList=[];
   int fiveGallonReturnQuantity=0;
   int fiveGallonReturnDeposit=0;
   int fiveGallonReturnFacility=0;
   double returnAgreementGrandTotal=0;
   double returnFiveGallonTotalPrice=0;
   void incrementReturnQuantity(int deposit, int facility,double depositPrice) {
     int totalQuantity = deposit + facility;
     if (fiveGallonReturnQuantity < totalQuantity) {
       fiveGallonReturnQuantity++;
       showDSRSaleCount--;
       if (facility > fiveGallonReturnFacility) {
         fiveGallonReturnFacility++;
       } else {
         fiveGallonReturnDeposit++;
         returnFiveGallonTotalPrice=fiveGallonReturnDeposit*depositPrice;
         returnGrandTotal();
       }
     }
     notifyListeners();
   }
   void decrementReturnQuantity(double depositPrice) {
     if (fiveGallonReturnQuantity > 0) {
       fiveGallonReturnQuantity--;
       showDSRSaleCount++;
       if (fiveGallonReturnDeposit > 0) {
         fiveGallonReturnDeposit--;
         returnFiveGallonTotalPrice=fiveGallonReturnDeposit*depositPrice;
         returnGrandTotal();
       } else if (fiveGallonReturnFacility > 0) {
         fiveGallonReturnFacility--;
       }
     }
     notifyListeners();
   }
   void setReturnAccessoriesList(CustomerDetailsModel customerData) {
     returnAccessoriesList.clear();

     // Create a clone of the customer data first to avoid modifying the original
     CustomerDetailsModel clonedCustomerData = customerData.copyWith();

     returnAccessoriesList = clonedCustomerData.products.values
         .where((e) => e is ProductsModel &&
         e.category == "Accessories" &&
         e.plans == "Facility" &&
         e.quantity != 0)
         .map((e) => e as ProductsModel)
         .toList();

     for (var element in returnAccessoriesList) {
       element.saleCount = 0;
     }

     notifyListeners();
   }

   void returnIncrementAccessoriesSale(String productId) {
     int index = returnAccessoriesList.indexWhere((item) => item.productId == productId);
     if (index != -1 && returnAccessoriesList[index].quantity > returnAccessoriesList[index].saleCount) {
       returnAccessoriesList[index] = returnAccessoriesList[index].copyWith(
         saleCount: returnAccessoriesList[index].saleCount + 1,
       );
       notifyListeners();
     }
   }

   void returnDecrementAccessoriesSale(String productId) {
     int index = returnAccessoriesList.indexWhere((item) => item.productId == productId);
     if (index != -1 && returnAccessoriesList[index].saleCount > 0) {
       returnAccessoriesList[index] = returnAccessoriesList[index].copyWith(
         saleCount: returnAccessoriesList[index].saleCount - 1,
       );
       notifyListeners();
     }
   }


   returnGrandTotal(){
     returnAgreementGrandTotal=0;
     // double totalAccessoriesAmount = lostAccessoriesList.where((product) => product.saleCount != 0).fold(0.0, (total, product) => total + product.price*product.saleCount);
     // returnAgreementGrandTotal = totalAccessoriesAmount +returnFiveGallonTotalPrice;
     returnAgreementGrandTotal = returnFiveGallonTotalPrice;
     notifyListeners();
   }
   clearReturnControllers(){
      fiveGallonReturnQuantity=0;
      fiveGallonReturnDeposit=0;
      fiveGallonReturnFacility=0;
       returnAgreementGrandTotal=0;
       returnFiveGallonTotalPrice=0;
      for(var element in returnAccessoriesList){
        element.saleCount=0;
      }
      notifyListeners();

   }
   List<ProductsModel> getSelectedReturnAgreementItems() {
     return returnAccessoriesList.where((e) => e.saleCount!=0).toList();
   }

/// Extra service agreements
int extraFiveGallonDepositQty=0;
int extraFiveGallonFacilityQty=0;
double extraFiveGallonTotalPrice=0;
   double extraAgreementGrandTotal=0;
   List<ProductModel> getSelectedExtraAgreementItems() {
     return salesExecutiveProvider.extraAgreementAccessoriesList
         .where((e) => e.isSelected && e.salesCount != 0)
         .toList();
   }
  void incrementFiveGallonDeposit(CustomerDetailsModel customerData) {
    extraFiveGallonDepositQty++;
    // dsrSaleCount++;
    calculateFiveGallonTotalPrice(customerData);
    notifyListeners();
  }
  void decrementFiveGallonDeposit(CustomerDetailsModel customerData) {
    if (extraFiveGallonDepositQty > 0) {
      extraFiveGallonDepositQty--;
      // dsrSaleCount--;
      calculateFiveGallonTotalPrice(customerData);
    }
    notifyListeners();
  }
  void incrementFiveGallonFacility() {
    extraFiveGallonFacilityQty++;
    // dsrSaleCount++;
    notifyListeners();
  }
  void decrementFiveGallonFacility() {
    if (extraFiveGallonFacilityQty > 0) {
      extraFiveGallonFacilityQty--;
      // dsrSaleCount--;
      notifyListeners();
    }
  }
  void calculateFiveGallonTotalPrice(CustomerDetailsModel customerData) {
    extraFiveGallonTotalPrice = extraFiveGallonDepositQty * customerData.fiveGallonBottle!.depositPrice;
    notifyListeners();
  }
clearExtraAgreementControllers(){
  for(var element in salesExecutiveProvider.extraAgreementAccessoriesList){
    element.isSelected=false;
    element.plans='Sale';
    element.salesCount=0;
  }
   extraFiveGallonDepositQty=0;
   extraFiveGallonFacilityQty=0;
   extraFiveGallonTotalPrice=0;
  extraAgreementGrandTotal=0;
   notifyListeners();
}
   void incrementExtraAccessoriesSale(ProductModel item) {
     item.salesCount++;
     if(item.plans=="Sale"){
       extraGrandTotal();
     }
     notifyListeners();
   }
   void decrementExtraAccessoriesSale(ProductModel item) {
     if (item.salesCount > 0) {
       item.salesCount--;
       if (item.salesCount == 0) {
         item.isSelected = false;
       }
       if (item.plans == "Sale") {
         extraGrandTotal();
       }
       notifyListeners();
     }
   }

   extraGrandTotal(){
     extraAgreementGrandTotal=0;
     double totalAccessoriesAmount = salesExecutiveProvider.extraAgreementAccessoriesList
         .where((product) => product.isSelected)
         .map((item) => item.price * item.salesCount)
         .fold(0.0, (total, price) => total + price);
     extraAgreementGrandTotal = totalAccessoriesAmount +extraFiveGallonTotalPrice;
     notifyListeners();
   }
   setExtraAccessoriesPaymentPlans(String productName,String value){
     int index = salesExecutiveProvider.extraAgreementAccessoriesList.indexWhere((element) => element.productName == productName);
     salesExecutiveProvider.extraAgreementAccessoriesList[index].plans=value;
     if(value=="Sale"){
       double totalAccessoriesAmount = salesExecutiveProvider.extraAgreementAccessoriesList
           .where((product) => product.isSelected)
           .map((item) => item.price * item.salesCount)
           .fold(0.0, (total, price) => total + price);
       extraAgreementGrandTotal = totalAccessoriesAmount +extraFiveGallonTotalPrice;
     }else{
       extraAgreementGrandTotal = extraFiveGallonTotalPrice;
     }
     notifyListeners();
   }
/// cancel agreement
   double cancelAgreementGrandTotal=0;
   TextEditingController cancelRemarkController = TextEditingController();

   clearCancelAgreement(){
     lostFiveGallonTotalPrice=0;
    lostDepositQuantity=0;
    cancelRemarkController.clear();
    cancelAgreementGrandTotal=0;
    for(var element in lostAccessoriesList){
      element.saleCount=0;
    }
    notifyListeners();
  }
   cancelReturnGrandTotal(CustomerDetailsModel customerData){
     cancelAgreementGrandTotal=0;
     double totalLostAccessoriesAmount = lostAccessoriesList.where((product) => product.saleCount != 0).fold(0.0, (total, product) => total + product.price*product.saleCount);
     print("totalLostAccessoriesAmount : $totalLostAccessoriesAmount");
     print("lostAgreementGrandTotal : $lostAgreementGrandTotal");
     cancelAgreementGrandTotal=(customerData.fiveGallonBottle!.deposit*customerData.fiveGallonBottle!.depositPrice)-(lostFiveGallonTotalPrice+totalLostAccessoriesAmount);
     notifyListeners();
   }
   List getSelectedCancelAgreementItems(CustomerDetailsModel customerData) {
     return customerData.products.values.where((e)=>e.category == "Accessories"&&e.plans!="Sale").toList();
   }

   String isCancelAgreement="";
   notifyCancelAgreement(){
     isCancelAgreement="YES";
     notifyListeners();
   }

   String generateOTP() {
     final Random random = Random();
     return (100000 + random.nextInt(900000)).toString();
   }
   String otpNumber = '';
  bool isOtpLoading=false;
   bool canResendOtp = false;
  otpLoader(bool value){
    isOtpLoading=value;
    notifyListeners();
  }
  isResendOtpLoader(bool value){
    canResendOtp=value;
    notifyListeners();
  }
   int otpValidity = 60;
   Timer? timer;
   void startTimer() {
     print("Starting timer..."); // Debug print
     otpValidity = 60;
     isResendOtpLoader(true);
     timer?.cancel(); // Cancel any existing timer
     timer = Timer.periodic(const Duration(seconds: 1), (timer) {
       if (otpValidity > 0) {
         otpValidity--;
         notifyListeners();
       } else {
         isResendOtpLoader(false);
         timer.cancel();
         notifyListeners();
       }
     });
   }
   Future<void> sendOTPForAgreement(BuildContext context, String phoneNumber,String fromWhere, CustomerDetailsModel customerData) async {
     otpLoader(true);
     if (canResendOtp) {
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
           content: Text(
               "Please wait $otpValidity seconds before requesting new OTP"),
           backgroundColor: Colors.orange,
         ),
       );
       otpLoader(false);
       return;
     }
     try {
       String generatedOTP = generateOTP();
       otpNumber = generatedOTP;
       String template = "OTP+for+your+mobile+number+verification+is+$otpNumber.Spinecodes";
       final uri = Uri.parse(
           'https://m1.sarv.com/api/v2.0/sms_campaign.php'
               '?token=140634824266559c35cb5aa4.81948085'
               '&user_id=76595417'
               '&route=TR'
               '&template_id=13908'
               '&sender_id=SPINEO'
               '&language=EN'
               '&template=$template'
               '&contact_numbers=$phoneNumber'
       );

       // Send the OTP via API
       final response = await http.get(uri);

       if (response.statusCode == 200) {
         startTimer();
         ScaffoldMessenger.of(context).showSnackBar(
           const SnackBar(
             content: Text("OTP sent successfully!"),
             backgroundColor: Colors.green,
           ),
         );
         if(fromWhere!="ResendOtp"){
           callNext(AgreementOtpVerificationSalesManScreen(category: selectedCategory, phoneNumber:phoneNumber, customerDetailsModel: customerData,), context);
         }else{
           callNextReplacement(AgreementOtpVerificationSalesManScreen(category: selectedCategory, phoneNumber:phoneNumber, customerDetailsModel: customerData,), context);
         }
       } else {
         throw Exception('HTTP Error: ${response.statusCode}');
       }
     } catch (e) {
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
           content: Text("Error sending OTP: $e"),
           backgroundColor: Colors.red,
         ),
       );
     } finally {
       otpLoader(false);
     }
   }

   verifyAgreementOtp(BuildContext context,String enteredOtp,String agreementType,CustomerDetailsModel customerData ){
    if(otpNumber==enteredOtp){
      notifyAgreementPdf(true);
      salesDetailsGrandTotalSum(customerData);
      dsrSaleCount=0;
      switch(agreementType){
        case "Cancel":
          cancelReturnGrandTotal(customerData);
          notifyCancelAgreement();
          break;
        case "Extra":
          extraGrandTotal();
          break;
          case "Return":
            returnGrandTotal();
          break;
          case "Lost":
            lostGrandTotal();
          break;
        default:
          break;
      }

      Future.delayed(const Duration(seconds: 2), () {
        back(context);
        back(context);
        // back(context);

        // Navigator.of(context).pushReplacement(
        //   MaterialPageRoute(
        //     builder: (_) => category == 'Cancel'
        //         ? OrderCancelCompletedSalesDetailsScreen()
        //         : SalesDetailsScreen(),
        //   ),
        // );
      });

   }
     notifyListeners();
   }
   verifyAgreementFixedOtp(BuildContext context,String agreementType,CustomerDetailsModel customerData){
     dsrSaleCount=0;
     notifyAgreementPdf(true);
     salesDetailsGrandTotalSum(customerData);
     switch(agreementType){
       case "Cancel":
         notifyCancelAgreement();
         cancelReturnGrandTotal(customerData);
         break;
       case "Extra":
        extraGrandTotal();
         break;
       case "Return":
         returnGrandTotal();
         break;
       case "Lost":
         lostGrandTotal();
         break;
       default:
         break;
     }

      Future.delayed(const Duration(seconds: 2), () {
        back(context);
        back(context);
        // back(context);

      });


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
}

