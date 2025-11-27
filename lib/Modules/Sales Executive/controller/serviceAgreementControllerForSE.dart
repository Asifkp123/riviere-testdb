import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../../Models/productModel.dart';
import '../models/ServiceAgreementforSE.dart';
import '../models/customerDetailsModel.dart';

class ServiceAgreementProviderForSE with ChangeNotifier {
  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // Bill details for invoice
  Map<String, dynamic>? _billData;
  bool _isBillDataLoading = false;

  Map<String, dynamic>? get billData => _billData;
  bool get isBillDataLoading => _isBillDataLoading;

  // Fetch bill details by billId
  Future<void> fetchBillDetails(String billId) async {
    if (billId.isEmpty) return;

    _isBillDataLoading = true;
    notifyListeners();

    try {
      DocumentSnapshot billDoc = await db
          .collection('BILLS')
          .doc(billId)
          .get();

      if (billDoc.exists) {
        _billData = billDoc.data() as Map<String, dynamic>?;
      } else {
        _billData = null;
      }
    } catch (e) {
      print('Error fetching bill details: $e');
      _billData = null;
    }

    _isBillDataLoading = false;
    notifyListeners();
  }

  // Get credit customer status from bill data
  String? getBillCreditCustomerStatus() {
    // If bill data exists and has CREDIT_CUSTOMER_STATUS field, return it
    if (_billData != null && _billData!.containsKey('CREDIT_CUSTOMER_STATUS')) {
      String? status = _billData!['CREDIT_CUSTOMER_STATUS'];
      return status?.isNotEmpty == true ? status : "PENDING";
    }
    // If bill document doesn't have CREDIT_CUSTOMER_STATUS field, default to PENDING
    return "PENDING";
  }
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

// extra
  DateTime _selectDateExtra = DateTime.now(); // Default to current date

// Getter
  DateTime get selectDateExtra => _selectDateExtra;

// Method to update the date
  void updateSelectDateExtra(DateTime date) {
    _selectDateExtra = date;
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
    _isExpandedList[index] = !_isExpandedList[index];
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

  String _selectedCategoryy = "Extra";

  String get selectedCategoryy => _selectedCategoryy;

  void onCategorySelected(String category) {
    _selectedCategoryy = category;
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
  bool _isExpanded = false;
  bool get isExpandedd => _isExpanded;

  void toggleCancelContainerVisibility() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  int _selectedIndex = 1; // Initialize with -1 to indicate no selection

  int get selectedIndex => _selectedIndex;

  void updateIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
  bool isAccessoryGenerated = false;

  void notifyAgreementPdf(bool value) {
    isAccessoryGenerated = value;
    notifyListeners();
  }

  // Add this new method to check accessories and update flag
  void updateAgreementGeneratedStatus(List<ProductModel> accessoriesList) {
    bool hasSelectedAccessory = accessoriesList.any((product) => product.isSelected);
    notifyAgreementPdf(hasSelectedAccessory);
  }
  int _selectedIndexforinvoice =
      1; // Initialize with -1 to indicate no selection

  int get selectedIndexforinvoice => _selectedIndexforinvoice;

  void updateIndexforinvoice(int index) {
    _selectedIndexforinvoice = index;
    notifyListeners();
  }
  bool isGeneratePdf = false;
  void isLoadingPdf(bool val) {
    isGeneratePdf = val;
    notifyListeners();
  }
  void toggleForCustomer(int index) {
    serviceAgreementsForCustomerList[index].isExpanded = !serviceAgreementsForCustomerList[index].isExpanded;
    notifyListeners();
  }

  List<ServiceAgreementModelForSE>serviceAgreementsForCustomerList=[];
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
        Map<dynamic,dynamic>map=element.data();
        Map<String, ProductsModel> products = {};
        if (map['PRODUCTS'] != null) {
          try {
            final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
            productsMap.forEach((key, value) {
              products[key] = ProductsModel.fromMap(value as Map<String, dynamic>);
            });
          } catch (e) {
            print('Error parsing PRODUCTS: $e');
          }
        }
        FiveGallonBottleModel fiveGallonBottle=FiveGallonBottleModel(
          deposit: 0,
          facility: 0,
          totalPrice: 0,
          totalCount: 0,
          depositPrice: 0,
          facilityPrice: 0,
        );
        if (map['FIVE_GALLON_BOTTLE'] != null) {
          try {
            fiveGallonBottle = FiveGallonBottleModel.fromMap(
                map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>);
          } catch (e) {
            print('Error parsing FIVE_GALLON_BOTTLE: $e');
          }
        }
        serviceAgreementsForCustomerList.add(ServiceAgreementModelForSE(
          billId: map["BILL_ID"]??'',
          customerId: map["CUSTOMER_ID"]??'',
          customerName: map["CUSTOMER_NAME"]??'',
          customerPhone:map["CUSTOMER_PHONE"]??'',
          agreementType:map["AGREEMENT_TYPE"]??'',
          agreementID:map["AGREEMENT_ID"]??'${DateTime.now().millisecondsSinceEpoch.toString()}',
          buildingName: map["BUILDING_NAME"]??'',
          buildingNumber:map["BUILDING_NUMBER"]??'',
          buildingId:map["BUILDING_ID"]??'',
          region:map["REGION"]??'',
          landMark: map["LANDMARK"]??"",
          roomNumber: map["ROOM_NUMBER"]??'',
          route: map["ROUTE_NUMBER"]??'',
          floor: map["FLOOR"]??'',
          addedDate: map["ADDED_BY_DATE"].toDate(),
          fiveGallonBottle:fiveGallonBottle,
          products: products,
          isExpanded: false,
          totalPrice: map["TOTAL_PRICE"]??0,
          serviceDay: map["DELIVERY_DAY"]??'',
          email: map["EMAIL_ID"]??'',
          trnNumber: map["TRN_NUMBER"]??'',
        ));
      }
      notifyListeners();
    }else{
    }
  }



  bool isLoadingShareAgreement = false;
  void loadingShareAgreement(bool val) {
    isLoadingShareAgreement = val;
    notifyListeners();
  }
}
