import 'dart:collection';
import 'dart:typed_data'; // Add this correct import

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/databaseFuctionsController.dart';

import '../models/adminModels.dart';

class AdminController with ChangeNotifier {
  AdminController() {
    getBuildingDetails();
    getRegionsForAdmin();
    getCustomerType();
    getStaffDetails();
  }
  final FirebaseFirestore db = FirebaseFirestore.instance;
  int _selectedIndex = 0;
  String _selectedCity = 'All';

  int get selectedIndex => _selectedIndex;
  String get selectedCity => _selectedCity;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  // String _selectedRegion = 'Dubai';
  //
  // String get selectedRegion => _selectedRegion;
  //
  // void updateRegion(String newRegion) {
  //   _selectedRegion = newRegion;
  //   notifyListeners();
  // }

  String _selectedMineralCompanies = 'Current Supplier';

  String get selectedMineralCompanies => _selectedMineralCompanies;

  void updateCurrentSupplier(String newCategory) {
    _selectedMineralCompanies = newCategory;
    notifyListeners();
  }

  String _selectedEmployeeType = 'Select Job Role';

  String get selectedEmployeeType => _selectedEmployeeType;

  void updateEmployeeType(String newCategory) {
    _selectedEmployeeType = newCategory;
    notifyListeners();
  }

  void setSelectedJobRole(String jobRole) {
    _selectedEmployeeType = jobRole;
    notifyListeners();
  }

  String _selectedCategory = 'Pet Bottles';

  String get selectedCategory => _selectedCategory;

  void updateCategory(String newCategory) {
    _selectedCategory = newCategory;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  String? _selectedValue;

  String? get selectedValue => _selectedValue;

  set selectedValue(String? value) {
    _selectedValue = value;
    notifyListeners();
  }

  ///view less or view more
  bool _isExpanded = true;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  ///from date to date

  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;
  DateTime? get toDate => _toDate;

  Future<void> selectFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDate) {
      _fromDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDate) {
      _toDate = picked;
      notifyListeners();
    }
  }

  ///route

  String _selectedRouteCategoryForMissingOrExcessAdjust = "Missing";
  String get selectedRouteCategoryForMissingOrExcessAdjust =>
      _selectedRouteCategoryForMissingOrExcessAdjust;

  final int _selectedRoutePageIndexForMissingOrExcessAdjust = 0;
  int get selectedRoutePageIndexForMissingOrExcessAdjust =>
      _selectedRoutePageIndexForMissingOrExcessAdjust;

  void setRouteCategoryForMissingOrExcessAdjust(String category) {
    _selectedRouteCategoryForMissingOrExcessAdjust = category;
    notifyListeners();
  }

  int _selectedPageIndex = 0;
  int get selectedPageIndex => _selectedPageIndex;

  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  DateTime? selectedFromDateMA;
  DateTime? selectedToDateMA;

  Future<void> selectFromDateMA(BuildContext context) async {
    final dateProvider = Provider.of<AdminController>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedFromDateMA,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedFromDateMA) {
      dateProvider.adminFromDateMA(picked);
    }
  }

  Future<void> selectToDateMA(BuildContext context) async {
    final dateProvider = Provider.of<AdminController>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDateMA,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedToDateMA) {
      dateProvider.adminToDateMA(picked);
    }
  }

  void adminFromDateMA(DateTime? date) {
    selectedFromDateMA = date;
    notifyListeners();
  }

  void adminToDateMA(DateTime? date) {
    selectedToDateMA = date;
    notifyListeners();
  }

  ///increment / decrement count
  final List<int> _counts = List.generate(4, (index) => 1);

  List<int> get counts => _counts;

  void incrementCount(int index) {
    _counts[index]++;
    notifyListeners();
  }

  void decrementCount(int index) {
    if (_counts[index] > 0) {
      _counts[index]--;
      notifyListeners();
    }
  }

  DateTime? _selectedProductWiseFromDate;
  DateTime? _selectedCProductWiseToDate;

  DateTime? get selectedProductWiseFromDate => _selectedProductWiseFromDate;
  DateTime? get selectedProductWiseToDate => _selectedCProductWiseToDate;

  Future<void> selectProductWiseFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedProductWiseFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedProductWiseFromDate) {
      _selectedProductWiseFromDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectProductWiseToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCProductWiseToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCProductWiseToDate) {
      _selectedCProductWiseToDate = picked;
      notifyListeners();
    }
  }

  /// for add region-------------------------------------------------------------------

  TextEditingController regionNameController = TextEditingController();


  void addRegionsForAdmin(BuildContext context,String from, String oldId) {
    String id = oldId;
    HashMap<String, Object> addRegion = HashMap();

    if (from == "NEW") {
      id = DateTime.now().microsecondsSinceEpoch.toString();
      addRegion["REGION_ID"] = "R"+id;
      addRegion["ADDED_DATE"] = DateTime.now();

    }
    addRegion["REGION_NAME"] = regionNameController.text;
    addRegion["ADDED_BY"] = "";


    db.collection("REGIONS").doc(id).set(addRegion, SetOptions(merge: true)).then((value) {

      if(from=="NEW"){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Successfully Added New Region"),backgroundColor: Colors.grey,));
      }
      else{
        HashMap<String, Object> logmap = HashMap();
        logmap["EDITED_BY"] = "";
        logmap["EDITED_TIME"] =DateTime.now();
        db.collection("REGIONS").doc(oldId).collection("LOGS").doc(id).set(logmap,SetOptions(merge: true));
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Region Edited successfully"),backgroundColor: Colors.grey,));

      }
    },);

    getRegionsForAdmin();
    notifyListeners();
  }


  //get region

  List<RegionModel> regionModelList = [];
  void getRegionsForAdmin() {
    db.collection("REGIONS").get().then((value) {
        if (value.docs.isNotEmpty) {
          regionModelList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> reg = element.data();
            regionModelList.add(RegionModel(
                element.id,
                reg["REGION_NAME"].toString() ?? ""
            )
            );
          }
        }
        notifyListeners();
      },
    );

  }

  //clear region
  void clearRegionForAdmin() {
    regionNameController.clear();
  }

  //delete region
  // void deleteRegionForAdmin(BuildContext context,String regionId) {
  //   db.collection("REGIONS").doc(regionId).delete();
  //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Region deleted successfully"),backgroundColor: Colors.grey,));
  //
  //   getRegionsForAdmin();
  //   notifyListeners();
  // }

 /// Delete region
  void deleteRegionForAdmin(BuildContext context, String regionId) async {
      DocumentSnapshot value = await db.collection("REGIONS").doc(regionId).get();

      if (value.exists) {
        Map<String, dynamic> delRegions = Map<String, dynamic>.from(value.data() as Map);
        delRegions["DELETED_BY"] = "";
        delRegions["DELETED_TIME"] = DateTime.now();
        await db.collection("DELETED_REGIONS").doc(regionId).set(delRegions);
        await db.collection("REGIONS").doc(regionId).delete();
        getRegionsForAdmin();
        notifyListeners();
      }
      notifyListeners();
  }
  ///
  String? editingRegionId;//editing an existing region or adding a new one.
  String? selectedRegionId;
  void editRegionForAdmin(BuildContext context,String regionId) {
    db.collection("REGIONS").doc(regionId).get().then(
      (value) {
        Map<dynamic, dynamic> region = value.data() as Map;
        if (value.exists) {
          regionNameController.text = region["REGION_NAME"].toString();
          editingRegionId = regionId;
        }
      },

    );

  }

  void toggleRegionSelection(String regionId) {
    if (selectedRegionId == regionId) {
      selectedRegionId = null;
    } else {
      selectedRegionId = regionId;
    }
    notifyListeners();
  }
  ///Add customer type-------------

  TextEditingController customerNameController=TextEditingController();
  void addCustomerType(BuildContext context,String from,String oldId){

    String id=oldId;
    HashMap<String,Object> custType=HashMap();
    if(from=="NEW"){
      id=DateTime.now().microsecondsSinceEpoch.toString();
      custType["CUSTOMER_ID"]="C"+id;
      custType["ADDED_DATE"]=DateTime.now();
    }

    custType["CUSTOMER_NAME"]=customerNameController.text;
    custType["ADDED_BY"]="";
    db.collection("CUSTOMERS").doc(id).set(custType,SetOptions(merge:  true));
    // if(from=="NEW"){
    //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("successfully added"),backgroundColor: Colors.grey,));
    //
    // }
    // else{
    //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Edited successfully"),backgroundColor: Colors.grey,));
    //
    // }
    if(from=="NEW"){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Successfully Added"),backgroundColor: Colors.grey,));
    }
    else{
      HashMap<String, Object> logmap = HashMap();
      logmap["EDITED_BY"] = "";
      logmap["EDITED_TIME"] =DateTime.now();
      db.collection("CUSTOMERS").doc(oldId).collection("LOGS").doc(id).set(logmap,SetOptions(merge: true));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Edited successfully"),backgroundColor: Colors.grey,));

    }
    getCustomerType();
    notifyListeners();
  }

  List<CustomerTypeModel>customerTypeList=[];
  void getCustomerType(){
    db.collection("CUSTOMERS").get().then((value) {
      if(value.docs.isNotEmpty){
        customerTypeList.clear();
        for(var element in value.docs){
          Map<String,dynamic> custType=element.data();
          customerTypeList.add(CustomerTypeModel(
              element.id,
              custType["CUSTOMER_NAME"].toString()??""
          )

          );
        }
        notifyListeners();
      }
    },);
  }

  void clearCustomerType(){
    customerNameController.clear();
  }

  void deleteCustomerType(BuildContext context,String custId) {
    db.collection("CUSTOMERS").doc(custId).delete();
    getCustomerType();
    notifyListeners();
  }

  String? selectedCustId;
  void toggleCustTypeSelection(String custId) {
    if (selectedCustId == custId) {
      selectedCustId = null;
    } else {
      selectedCustId = custId;
    }
    notifyListeners();
  }
  //edit customer
  String? editingCustomerId;//editing an existing region or adding a new one.
  void editCustomerType(BuildContext context,String custId){
    db.collection("CUSTOMERS").doc(custId).get().then((value) {
      Map<dynamic,dynamic> cust=value.data() as Map;
      if(value.exists){
        customerNameController.text=cust["CUSTOMER_NAME"].toString();
        editingCustomerId=custId;
      }
    },);
  }

  ///Supplier------------------------------------------------------------

  TextEditingController supplierNameController=TextEditingController();
  void addSupplier(BuildContext context,String from,String oldId){

    String id=oldId;
    HashMap<String,Object> custType=HashMap();
    if(from=="NEW"){
      id=DateTime.now().microsecondsSinceEpoch.toString();
      custType["SUPPLIER_ID"]="S"+id;
      custType["ADDED_DATE"]=DateTime.now();
    }

    custType["SUPPLIER_NAME"]=supplierNameController.text;
    custType["ADDED_BY"]="";
    db.collection("SUPPLIER").doc(id).set(custType,SetOptions(merge:  true));

    if(from=="NEW"){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Successfully Added"),backgroundColor: Colors.grey,));
    }
    else{
      HashMap<String, Object> logmap = HashMap();
      logmap["EDITED_BY"] = "";
      logmap["EDITED_TIME"] =DateTime.now();
      db.collection("SUPPLIER").doc(oldId).collection("LOGS").doc(id).set(logmap,SetOptions(merge: true));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Edited successfully"),backgroundColor: Colors.grey,));

    }
    getCustomerType();
    notifyListeners();
  }

  List<SupplierModel>supplierModelList=[];
  void getSupplier(){
    db.collection("CUSTOMERS").get().then((value) {
      if(value.docs.isNotEmpty){
        customerTypeList.clear();
        for(var element in value.docs){
          Map<String,dynamic> custType=element.data();
          customerTypeList.add(CustomerTypeModel(
              element.id,
              custType["CUSTOMER_NAME"].toString()??""
          )

          );
        }
        notifyListeners();
      }
    },);
  }
  //
  // void clearCustomerType(){
  //   customerNameController.clear();
  // }
  //
  // void deleteCustomerType(BuildContext context,String custId) {
  //   db.collection("CUSTOMERS").doc(custId).delete();
  //   getCustomerType();
  //   notifyListeners();
  // }
  //
  // String? selectedCustId;
  // void toggleCustTypeSelection(String custId) {
  //   if (selectedCustId == custId) {
  //     selectedCustId = null;
  //   } else {
  //     selectedCustId = custId;
  //   }
  //   notifyListeners();
  // }
  // //edit customer
  // String? editingCustomerId;//editing an existing region or adding a new one.
  // void editCustomerType(BuildContext context,String custId){
  //   db.collection("CUSTOMERS").doc(custId).get().then((value) {
  //     Map<dynamic,dynamic> cust=value.data() as Map;
  //     if(value.exists){
  //       customerNameController.text=cust["CUSTOMER_NAME"].toString();
  //       editingCustomerId=custId;
  //     }
  //   },);
  // }

  // region selection Function...........
  String _selectedRegion = '';
  bool _regionEditable = true; // Default: Editable

  String get selectedRegion => _selectedRegion;
  bool get regionEditable => _regionEditable;

  void updateRegion(String newRegion) {
    if (_regionEditable) {
      _selectedRegion = newRegion;
      print("Updated Region: $_selectedRegion");
      notifyListeners();
    }
  }

  // Set Initial Region
  void setSelectedRegion(String region) {
    _selectedRegion = region;
    notifyListeners();
  }

  // Enable/Disable Region Editing
  void setRegionEditable(bool isEditable) {
    _regionEditable = isEditable;
    notifyListeners();
  }

  // Add Buildings---------------------------------

  TextEditingController buildingNameController = TextEditingController();
  TextEditingController buildingNumberController = TextEditingController();
  TextEditingController buildingLatitudeController = TextEditingController();
  TextEditingController buildingLongitudeController = TextEditingController();
  TextEditingController buildingAddressController = TextEditingController();

  void addBuildings() {
    // get RegionId............
    String regionId = '';
    for (RegionModel region in regionModelList) {
      // region id matches the selected region name
      if (region.regionName == _selectedRegion) {
        regionId = region.regionId;
        break;
      }
    }
    String buildingId = DateTime.now().millisecondsSinceEpoch.toString();
    Map<String, dynamic> addBuildings = {
      "BUILDING_ID": buildingId,
      "REGION": _selectedRegion,
      "REGION_ID": regionId,
      "BUILDING_NAME": buildingNameController.text,
      "BUILDING_NUMBER": buildingNumberController.text,
      "LATITUDE": buildingLatitudeController.text,
      "LONGITUDE": buildingLongitudeController.text,
      "ADDRESS": buildingAddressController.text,
      "ADDED_BY": "",
      "ADDED_DATE": DateTime.now(),
    };
    db
        .collection("BUILDINGS")
        .doc(buildingId)
        .set(addBuildings, SetOptions(merge: true));
    notifyListeners();
  }

  // clear AddBuilding values.......
  void clearBuildingValues() {
    _selectedRegion = '';
    buildingNameController.clear();
    buildingNumberController.clear();
    buildingLatitudeController.clear();
    buildingLongitudeController.clear();
    buildingAddressController.clear();
    notifyListeners();
  }

  // Get Building Details........

  String? buildingId;
  List<BuildingsDetails> buldingDetailsList = [];

  Future<void> getBuildingDetails() async {
    var datas = await db.collection("BUILDINGS").get();

    if (datas.docs.isNotEmpty) {
      buldingDetailsList.clear();

      for (var element in datas.docs) {
        Map<String, dynamic> map = element.data();

        buildingId = map["BUILDING_ID"];

        // print("------ Building Details ------");
        //
        // map.forEach((key,value){
        //  print("$key: $value");
        // });

        print("BuildingId:  $buildingId");
        buldingDetailsList.add(BuildingsDetails(
          map["BUILDING_ID"] ?? '',
          map["REGION"] ?? '',
          map["REGION_ID"] ?? '',
          map["BUILDING_NAME"] ?? '',
          map["BUILDING_NUMBER"] ?? '',
          map["LATITUDE"] ?? '',
          map["LONGITUDE"] ?? '',
          map["ADDRESS"] ?? '',
        ));
      }
      notifyListeners();
    }
  }

// Update Buildign Details..................

  Future<void> editedBuildingDetails(String buildingId) async {
    try {
      String regionId = '';
      for (RegionModel region in regionModelList) {
        if (region.regionName == _selectedRegion) {
          regionId = region.regionId;
          break;
        }
      }
      print("Building ID: $buildingId");
      print("Selected Region: $_selectedRegion");
      print("Building Name: ${buildingNameController.text}");

      Map<String, dynamic> updateData = {
        "BUILDING_ID": buildingId,
        "REGION_ID": regionId,
        "REGION": _selectedRegion,
        "BUILDING_NAME": buildingNameController.text,
        "BUILDING_NUMBER": buildingNumberController.text,
        "LATITUDE": buildingLatitudeController.text,
        "LONGITUDE": buildingLongitudeController.text,
        "ADDRESS": buildingAddressController.text,
      };

      await db
          .collection("BUILDINGS")
          .doc(buildingId)
          .set(updateData, SetOptions(merge: true));

      // sub collection LOGS
      String logId = DateTime.now().millisecondsSinceEpoch.toString();
      await db
          .collection("BUILDINGS")
          .doc(buildingId)
          .collection("LOGS")
          .doc(logId)
          .set({
        "EDITED_BY": "",
        "EDITED_TIME": DateTime.now(),
      });

      await getBuildingDetails();
      notifyListeners();
    } catch (erorrrrrrrrrrrrr) {
      print("Error updating building: $erorrrrrrrrrrrrr");
    }
  }

// Delete Buildings.................

  Future<void> deleteBuilding(String buildingId) async {
    await db.collection("BUILDINGS").doc(buildingId).delete();
    await getBuildingDetails();
    notifyListeners();
  }

// DeletedBuildings Collection.........

  Future<void> deletedBuildings(String buildingId, BuildContext context) async {
    var buildingDoc = await db.collection("BUILDINGS").doc(buildingId).get();

    if (buildingDoc.exists) {
      Map<String, dynamic> buildingData = buildingDoc.data()!;

      db.collection("DELETED_BUILDINGS").doc(buildingId).set({
        ...buildingData, // ... 3 dot using copy Map into the new Map

        "DELETED_BY": "",
        "DELETED_TIME": DateTime.now(),
      });
      await deleteBuilding(
        buildingId,
      );
      await getBuildingDetails();
      notifyListeners();
    }
  }

// Add Staf Details ..................

  TextEditingController staffEmployeeIdController = TextEditingController();
  TextEditingController staffRoteController = TextEditingController();
  TextEditingController staffNameController = TextEditingController();
  TextEditingController staffPhoneNumberController = TextEditingController();
  TextEditingController staffWhatsappController = TextEditingController();
  TextEditingController staffEmiratesIdController = TextEditingController();

  void addStaffDetails(BuildContext context) {
    String staffId = DateTime.now().millisecondsSinceEpoch.toString();

    String regionId = '';
    for (RegionModel region in regionModelList) {
      if (region.regionName == _selectedRegion) {
        regionId = region.regionId;
        break;
      }
    }

    final routeValue =
        Provider.of<DatabaseFunctionProvider>(context, listen: false);

    String routeId = '';
    for (RouteDetails route in routeValue.routeDetailsList) {
      if (route.routeNo == _selectedRouteNo) {
        routeId = route.routeId;
        break;
      }
    }

    Map<String, dynamic> staffDetails = {
      "STAFF_JOB_ROLE": selectedEmployeeType,
      "STAFF_ID": staffId,
      "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text,
      "STAFF_EMIRATES_ID": staffEmiratesIdController.text,
      "STAFF_REGION_ID": regionId,
      "STAFF_REGION": _selectedRegion,
      "STAFF_NAME": staffNameController.text,
      "STAFF_IMAGE": "",
      "STAFF_PHONE_NUMBER": staffPhoneNumberController.text,
      "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text,
      "STAFF_ROUTE": selectedRouteNo,
      "STAFF_ROUTE_ID": routeId,
      "ACTIVE_CUSTOMER": "YES",
      "ADDED_BY": '',
      "ADDED_TIME": DateTime.now(),
    };
    db
        .collection("STAFF_DETAILS")
        .doc(staffId)
        .set(staffDetails, SetOptions(merge: true));
    notifyListeners();
  }

  // Get Staff Details.............

  List<StaffDetailsClass> addStaffDetailsList = [];

  Future<void> getStaffDetails() async {
    var datas = await db.collection("STAFF_DETAILS").get();

    if (datas.docs.isNotEmpty) {
      addStaffDetailsList.clear();
      for (var element in datas.docs) {
        Map<String, dynamic> map = element.data();
        addStaffDetailsList.add(StaffDetailsClass(
          map["STAFF_JOB_ROLE"] ?? '',
          map["STAFF_ID"] ?? '',
          map["STAFF_REGION"] ?? '',
          map["STAFF_REGION_ID"] ?? '',
          map["STAFF_EMPLOYEE_ID"] ?? '',
          map["STAFF_EMIRATES_ID"] ?? '',
          map["STAFF_NAME"] ?? '',
          map["STAFF_IMAGE"] ?? '',
          map["STAFF_PHONE_NUMBER"] ?? '',
          map["STAFF_WHATSAPP_NUMBER"] ?? '',
          map["STAFF_ROUTE"] ?? '',
          map["STAFF_ROUTE_ID"] ?? '',
          map["ACTIVE_CUSTOMER"] ?? '',
          isDeactivated: map["ACTIVE_CUSTOMER"] == "NO",
        ));
      }
      notifyListeners();
    } else {
      print("No staff details found.");
    }
  }

  // Edit StaffDetails...........

  void editStaffDetails(BuildContext context, staffId) {
    String regionId = '';
    for (RegionModel region in regionModelList) {
      if (region.regionName == _selectedRegion) {
        regionId = region.regionId;
        break;
      }
    }

    final routeValue =
        Provider.of<DatabaseFunctionProvider>(context, listen: false);

    String routeId = '';
    for (RouteDetails route in routeValue.routeDetailsList) {
      if (route.routeNo == _selectedRouteNo) {
        routeId = route.routeId;
        break;
      }
    }

    Map<String, dynamic> editStaff = {
      "STAFF_JOB_ROLE": selectedEmployeeType,
      "STAFF_ID": staffId,
      "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text,
      "STAFF_EMIRATES_ID": staffEmiratesIdController.text,
      "STAFF_REGION_ID": regionId,
      "STAFF_REGION": _selectedRegion,
      "STAFF_NAME": staffNameController.text,
      "STAFF_IMAGE": "",
      "STAFF_PHONE_NUMBER": staffPhoneNumberController.text,
      "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text,
      "STAFF_ROUTE": selectedRouteNo,
      "STAFF_ROUTE_ID": routeId,
      "ACTIVE_CUSTOMER": _tempDeactivationStatus ? "NO" : "YES",
      "ADDED_BY": '',
      "ADDED_TIME": DateTime.now(),
    };
    db
        .collection("STAFF_DETAILS")
        .doc(staffId)
        .set(editStaff, SetOptions(merge: true));

    // Log Collection,
    String logId = DateTime.now().millisecondsSinceEpoch.toString();
    db
        .collection("STAFF_DETAILS")
        .doc(staffId)
        .collection("LOGS")
        .doc(logId)
        .set({
      "EDITED_BY": '',
      "EDITED_TIME": DateTime.now(),
    });
    getStaffDetails();
    notifyListeners();
  }

  // Customer Deactive RadioButton........
  bool _isDeactivated = false;
  bool _tempDeactivationStatus = false;

  bool get tempDeactivationStatus => _tempDeactivationStatus;
  bool get isDeactivated => _isDeactivated;

  void toggleDeactivation(bool value) {
    _isDeactivated = value;
    notifyListeners();
  }

// data save tem.... Then update click value store...............
  void setTempDeactivation(bool value) {
    _tempDeactivationStatus = value;
    notifyListeners();
  }

  // get Deactivate Status for EditStaff Page...........

  Future<void> fetchDeactivationStatus(String staffId) async {
    var datas = await FirebaseFirestore.instance
        .collection("STAFF_DETAILS")
        .doc(staffId)
        .get();

    if (datas.exists) {
      String status = datas["ACTIVE_CUSTOMER"] ?? "YES";
      _isDeactivated = status == "NO";
      _tempDeactivationStatus = _isDeactivated;
      notifyListeners();
    }
  }

  Future<void> updateDeactivationStatus(String staffId) async {
    try {
      // Update Firebase
      await db
          .collection("STAFF_DETAILS")
          .doc(staffId)
          .update({"ACTIVE_CUSTOMER": _tempDeactivationStatus ? "NO" : "YES"});

      var staffIndex =
          addStaffDetailsList.indexWhere((staff) => staff.staffId == staffId);
      if (staffIndex != -1) {
        addStaffDetailsList[staffIndex].isDeactivated = _tempDeactivationStatus;
        addStaffDetailsList[staffIndex].activeCustomer =
            _tempDeactivationStatus ? "NO" : "YES";
      }

      _isDeactivated = _tempDeactivationStatus;
      notifyListeners();
    } catch (e) {
      print("Error updating deactivation status: $e");
    }
  }

  // select Route .............

  String _selectedRouteNo = '';
  bool _isEditable = false;

  String get selectedRouteNo => _selectedRouteNo;
  bool get isEditable => _isEditable;

  void updateRoute(String newRoute) {
    _selectedRouteNo = newRoute;
    notifyListeners();
  }

  void setSelectedRoute(String route) {
    _selectedRouteNo = route;
    notifyListeners();
  }

  void toggleEditMode(bool value) {
    _isEditable = value;
    notifyListeners();
  }

  // same whatsapp number function
  bool isSameAsMobileTwo = false;
  String whatsappNumber = '';
  String mobileNumber = '';

  void toggleSameAsMobileTwo(bool value) {
    isSameAsMobileTwo = value;
    whatsappNumber = isSameAsMobileTwo ? mobileNumber : '';
    notifyListeners();
  }

  // Clear Staff Details........
  void clearStaffField() {
    staffEmployeeIdController.clear();
    staffRoteController.clear();
    staffNameController.clear();
    staffPhoneNumberController.clear();
    staffWhatsappController.clear();
    staffEmiratesIdController.clear();
    _selectedEmployeeType = 'Select Job Role';
    _selectedRegion = '';
    _selectedRouteNo = '';
  }

// Image picker to select an image
  Uint8List? selectedImage;
  String? staffImageUrl;
  Future<void> pickImage(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );

      if (result != null && result.files.first.bytes != null) {
        selectedImage = Uint8List.fromList(result.files.first.bytes!);
        notifyListeners();

        staffImageUrl = await uploadImageToFirebase();
        addStaffDetails(context);
      }
    } catch (e) {
      print("Error picking/uploading image: $e");
    } finally {}
  }

  // Upload image to Firebase Storage and get the URL
  Future<String> uploadImageToFirebase() async {
    if (selectedImage == null) {
      throw Exception("No image selected");
    }

    Reference ref = FirebaseStorage.instance
        .ref()
        .child("staff_images/${DateTime.now().millisecondsSinceEpoch}");
    UploadTask uploadTask = ref.putData(selectedImage!);

    TaskSnapshot taskSnapshot = await uploadTask;
    String imageUrl = await taskSnapshot.ref.getDownloadURL();

    return imageUrl;
  }

  List<String> _complaintTitles = [
    'Quality',
    'Service',
    'Leaking',
    'Dispenser',
    'Replacement'
  ];

  List<String> get complaintTitles => _complaintTitles;

  void addCategory(String category) {
    if (category.isNotEmpty && !_complaintTitles.contains(category)) {
      _complaintTitles.add(category);
      notifyListeners(); // Notify UI to update
    }
  }
}
