import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../utils/api_urls.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../SalesManager/modalClass/serviceAgreementModelForSalesManager.dart';
import '../models/serviceAgreement_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class ServiceAgreementProviderForSalesMan with ChangeNotifier {

  String _selectedCategory = "New";
  String get selectedServiceCategory => _selectedCategory;
  final FirebaseFirestore db = FirebaseFirestore.instance;
  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  DateTime _selectedDate = DateTime.now(); // Default to current date

  // Getter
  DateTime get selectedDate => _selectedDate;

  // Method to update the date
  void updateDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void clearDate() {
    _selectedDate = DateTime.now();
    notifyListeners();
  }

  DateTime serviceAgreementDate= DateTime.now();
  DateTime? serviceAgreementStartDate;
  DateTime? serviceAgreementEndDate;
  String serviceAgreementDateTime='';
  initializeServiceAgreementDate(DateTime selectedDate){
    serviceAgreementDate=selectedDate;
    serviceAgreementStartDate = selectedDate;
    serviceAgreementEndDate = selectedDate;
    serviceAgreementDateTime= DateFormat('dd/MM/yyyy').format(selectedDate);
    notifyListeners();
  }

  initializeServiceAgreementDateRange(DateTime start, DateTime end) {
    serviceAgreementDate = start;
    serviceAgreementStartDate = start;
    serviceAgreementEndDate = end;
    serviceAgreementDateTime = "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";
    notifyListeners();
  }

// extra
  String _selectDateExtra = ''; // Default to current date

// Getter
  String get selectDateExtra => _selectDateExtra;

// Method to update the date
  void updateSelectDateExtra(DateTime date) {
    _selectDateExtra = DateFormat('dd/MM/yyyy').format(date);
    notifyListeners();
  }

// Return
  DateTime _selectedDateReturn = DateTime.now();

  // Getter for selected date
  DateTime get selectedDateReturn => _selectedDateReturn;

  // Method to update the selected date
  void updateSelectedDateReturn(DateTime date) {
    _selectedDateReturn = date;
    notifyListeners();
  }

// Lost
  DateTime _selectedDateLost = DateTime.now();

  // Getter for selected date
  DateTime get selectedDateLost => _selectedDateLost;

  // Method to update the selected date
  void updateSelectedDateLost(DateTime date) {
    _selectedDateLost = date;
    notifyListeners();
  }

// cancel
  DateTime _selectedDateCancel = DateTime.now();

  // Getter for selected date
  DateTime get selectedDateCancel => _selectedDateCancel;

  // Method to update the selected date
  void updateSelectedDateCancel(DateTime date) {
    _selectedDateCancel = date;
    notifyListeners();
  }

  bool isExtraExpanded(int index) => _isExpandedList[index];
  bool isCancelExpanded(int index) => _isExpandedList[index];
  bool isLostExpanded(int index) => _isExpandedList[index];
  bool isReturnExpanded(int index) => _isExpandedList[index];
  List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];
  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  void toggleExtra(int index) {
    for (int i = 0; i < serviceAgreementsBySalesMan.length; i++) {
      serviceAgreementsBySalesMan[i].isExpanded = i == index
          ? !serviceAgreementsBySalesMan[i].isExpanded
          : false;
    }
    notifyListeners();
  }
  void toggleForCustomer(int index) {
    serviceAgreementsForCustomerList[index].isExpanded = !serviceAgreementsForCustomerList[index].isExpanded;
    notifyListeners();
  }

  void toggleLost(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  void toggleReturn(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  void toggleCancel(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  String serviceAgreementCategory = "Extra";


  void onCategorySelected(String category) {
    serviceAgreementCategory = category;
    notifyListeners();
  }

  int _visibleContainerCount = 0;
  bool _isDialogVisible = false;

  int get visibleContainerCount => _visibleContainerCount;
  bool get isDialogVisible => _isDialogVisible;

  void updateVisibleContainers() {
    if (_visibleContainerCount < 5) {
      _visibleContainerCount++;
      notifyListeners();
    }
  }

  void toggleDialogVisibility(bool value) {
    _isDialogVisible = value;
    notifyListeners();
  }

  int _saleCount = 0;
  int _depositQuantity = 3;
  int _facilityQuantity = 0;

  int get saleCount => _saleCount;
  int get depositQuantity => _depositQuantity;
  int get facilityQuantity => _facilityQuantity;

  void incrementSale() {
    _saleCount++;
    notifyListeners();
  }

  void decrementSale() {
    if (_saleCount > 0) {
      _saleCount--;
      notifyListeners();
    }
  }

  void incrementDeposit() {
    _depositQuantity++;
    notifyListeners();
  }

  void decrementDeposit() {
    if (_depositQuantity > 0) {
      _depositQuantity--;
      notifyListeners();
    }
  }

  void incrementFacility() {
    _facilityQuantity++;
    notifyListeners();
  }

  void decrementFacility() {
    if (_facilityQuantity > 0) {
      _facilityQuantity--;
      notifyListeners();
    }
  }

  int lostSaleCount = 0;
  int lostDepositQuantity = 0;
  int lostFacilityQuantity = 0;

  // Increment functions
  void incrementLostFacility() {
    lostFacilityQuantity++;
    notifyListeners();
  }

  void decrementLostFacility() {
    if (lostFacilityQuantity > 0) {
      lostFacilityQuantity--;
      notifyListeners();
    }
  }

  void incrementLostSale() {
    lostSaleCount++;
    notifyListeners();
  }

  void decrementLostSale() {
    if (lostSaleCount > 0) {
      lostSaleCount--;
      notifyListeners();
    }
  }

  void incrementLostDeposit() {
    lostDepositQuantity++;
    notifyListeners();
  }
  void decrementLostDeposit() {
    if (lostDepositQuantity > 0) {
      lostDepositQuantity--;
      notifyListeners();
    }
  }

  // Getter methods to access variables
  int getLostSaleCount() => lostSaleCount;
  int getLostDepositQuantity() => lostDepositQuantity;
  int getLostFacilityQuantity() => lostFacilityQuantity;

  int cancelSaleCount = 0;

  // Increment the cancel sale count
  void incrementCancelSale() {
    cancelSaleCount++;
    notifyListeners();
  }

  // Decrement the cancel sale count
  void decrementCancelSale() {
    if (cancelSaleCount > 0) {
      cancelSaleCount--;
      notifyListeners();
    }
  }

  // Toggle visibility state for the cancelation container
  bool lostIsExpanded = false;

  void toggleCancelContainerVisibility(bool value) {
    lostIsExpanded=value;
    notifyListeners();
  }

  bool _isChecked = false;

  bool get isChecked => _isChecked;

  void toggleCheckbox() {
    _isChecked = !_isChecked;
    notifyListeners();
  }

  int _selectedIndex = 0; // Initialize with -1 to indicate no selection

  int get selectedIndex => _selectedIndex;

  void updateIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  List<ServiceAgreementModelForSalesman>serviceAgreementsBySalesMan=[];
  // fetchServiceAgreementsForSalesMan(String userId,String agreementType,var startDate, var endDate) async {
  //   print("scsdjcsdjcsjdcbjsdbcj$userId");
  //   print("scsdjcsdjcsjdcbjsdbcj$agreementType");
  //   serviceAgreementsBySalesMan.clear();
  //   String start = startDate is DateTime
  //       ? "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00"
  //       : startDate.toString();
  //   String end = endDate is DateTime
  //       ? "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59"
  //       : endDate.toString();
  //   final billQuerySnapshot = await db.collection("SERVICE_AGREEMENTS")
  //       .where("ADDED_BY_ID",isEqualTo: userId)
  //       .where("AGREEMENT_TYPE",isEqualTo: agreementType)
  //       .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: start)
  //       .where('ADDED_BY_DATE', isLessThanOrEqualTo: end)
  //       .orderBy('ADDED_BY_DATE', descending: true)
  //       .get();
  //   if(billQuerySnapshot.docs.isNotEmpty){
  //     serviceAgreementsBySalesMan.clear();
  //    for(var element in billQuerySnapshot.docs){
  //      print(element.id);
  //      print("element.id");
  //      Map<String,dynamic>map=element.data();
  //      serviceAgreementsBySalesMan.add(ServiceAgreementModelForSalesman.fromMap(map));
  //
  //    }
  //    notifyListeners();
  //   }else{
  //     print(" else djjsnjvnsn : $userId");
  //     serviceAgreementsBySalesMan.clear();
  //   }
  // }
  Future<void> fetchServiceAgreementsForSalesMan(String userId, String agreementType, var startDate, var endDate) async {
    print("scsdjcsdjcsjdcbjsdbcj$userId");
    print("scsdjcsdjcsjdcbjsdbcj$agreementType");
    serviceAgreementsBySalesMan.clear();

    String start = startDate is DateTime
        ? "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00"
        : startDate.toString();
    String end = endDate is DateTime
        ? "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59"
        : endDate.toString();

    final response = await http.post(
      Uri.parse("$backendUrl/api/fetch-service-agreements-salesman"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "userId": userId,
        "agreementType": agreementType,
        "startDate": start,
        "endDate": end,
      }),
    );

    if (response.statusCode != 200) {
      print("Server error ${response.statusCode}: ${response.body}");
      serviceAgreementsBySalesMan.clear();
      notifyListeners();
      return;
    }

    final data = jsonDecode(response.body);
    final List agreements = data['serviceAgreementsBySalesMan'] ?? [];

    if (agreements.isNotEmpty) {
      serviceAgreementsBySalesMan.clear();
      for (var map in agreements) {
        serviceAgreementsBySalesMan.add(
          ServiceAgreementModelForSalesman.fromMap(map as Map<String, dynamic>),
        );
      }
      notifyListeners();
    } else {
      print(" else djjsnjvnsn : $userId");
      serviceAgreementsBySalesMan.clear();
    }
  }
  List<ServiceAgreementModelForSalesman>serviceAgreementsForCustomerList=[];
  fetchServiceAgreementsForCustomer(String customerId,String agreementType) async {
    serviceAgreementsForCustomerList.clear();
    print("djjsnjvnsn : $customerId");
    print("agreementType : $agreementType");
    final billQuerySnapshot = await db.collection("SERVICE_AGREEMENTS")
        .where("CUSTOMER_ID",isEqualTo: customerId)
        .where("AGREEMENT_TYPE",isEqualTo: agreementType)
        .get();
    if(billQuerySnapshot.docs.isNotEmpty){
      serviceAgreementsForCustomerList.clear();
      for(var element in billQuerySnapshot.docs){
        Map<String,dynamic>map=element.data();
        serviceAgreementsForCustomerList.add(ServiceAgreementModelForSalesman.fromMap(map));
      }
      notifyListeners();
    }else{
    }
  }


bool isGeneratePdf=false;
  isLoadingPdf(bool value){
    isGeneratePdf=value;
    notifyListeners();
  }

  bool isGeneratePdfView=false;
  isLoadingPdfVew(bool value){
    isGeneratePdfView=value;
    notifyListeners();
  }



  bool _isDNDEnabled = false;

  bool get isDNDEnabled => _isDNDEnabled;
  setDndStatusForCustomer(bool dndStatus){
    _isDNDEnabled=dndStatus;
    notifyListeners();
  }

  // Toggle method with DND_STATUS update
  Future<void> toggleDND(bool value, String customerId,CustomerDetailsModel customerModel,BuildContext context) async {
    _isDNDEnabled = value;
    // customerModel.enableDndStatus!=value;
    // customerModel.enableDndStatus! = value;
    // final provider = Provider.of<CustomerProvider>(context, listen: false);
    // final updatedCustomer = provider.customer.copyWith(enableDndStatus: value);
    // provider.updateCustomer(updatedCustomer);
    customerModel.enableDndStatus = value;
    customerModel.dndStatus=value ? 'YES' : 'NO';
    // now allowed
    notifyListeners();
    final dndStatus = value ? 'YES' : 'NO';
    print('Toggling DND for $customerId to: $dndStatus');

    await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .doc(customerId)
        .update({'DND_STATUS': dndStatus});

    // Optionally re-fetch to ensure consistency
    // await fetchDNDStatus(customerId);
    // finish(context);
  }

  Future<void> fetchDNDStatus(String customerId) async {
    final doc = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .doc(customerId)
        .get();

    if (doc.exists) {
      final data = doc.data();
      if (data != null && data.containsKey('DND_STATUS')) {
        final dndStatus = data['DND_STATUS'] as String;
        _isDNDEnabled = dndStatus.toUpperCase() == 'YES';
        print('Fetched DND status for $customerId: $dndStatus');
        notifyListeners();
      } else {
        print('DND_STATUS field not found for $customerId');
      }
    } else {
      print('Document not found for $customerId');
    }
  }

}
