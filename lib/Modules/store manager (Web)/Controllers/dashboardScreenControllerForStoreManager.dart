import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashboardScreenProviderForStoreManager with ChangeNotifier {
  DashboardScreenProviderForStoreManager(){
    fetchTransferData();
  }

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  bool? showRouteBottleStoreWeb;
  bool? showDailyClosing;
  bool? showDailyClosingForRoute;
  bool? showTransferStatus;
  bool? showTransferStatusForRoute;
  bool? showTransferStatusCopyyyyy;
  bool? showTransferPreview;
  bool? showTransferPreviewForRoute;
  bool? showPendingTransferStatus;
  bool? showApprovedTransferStatus;
  bool? showMinimumOrder;
  bool? showMOQ;
  bool? showEditMOQ;

  bool? showSalesByCardHC;
  bool? showSalesByCashHC;
  bool? showPenaltyDetailScreenHC;
  bool? showSalesByOfflineCouponDetailScreenHC;
  bool? showSalesByOnlineCouponDetailScreenHC;
  bool? showCompanyAdjustmentDetailScreenHC;
  bool? showSalesByCreditDetailScreenHC;
  bool? showCorporateCustomersDetailScreenHC;
  bool? showMaintenanceChargeDetailScreenHC;
  bool? showCouponBookSaleDetailScreenHC;

  bool? showCorporateCustomersDetailScreen;

  bool? showCouponBookSaleDetailScreen;
  bool? showTotalSalesAmountDetailScreen;
  bool? showTotalReceivedDetailScreen;
  bool? showCorporateCustomer2DetailScreen;
  bool? showStockTransfer;
  bool? showStoreOperator;
  bool? showInventoryTransfer;
  bool? showHeadCashierTotalReceivedScreen;
  bool isExecutive = false;
  bool isExecutiveClosing = false;
  bool routeVisible = false;
  bool isExecutivePassCoppyy = false;

  void showRouteBottleStoreWebScreen({bool executive = false}) {
    showRouteBottleStoreWeb = true;
    isExecutive = executive;
    notifyListeners();
  }

  void showDailyClosingPage({bool executive = false}) {
    showDailyClosing = true;
    isExecutiveClosing = executive;
    notifyListeners();
  }

  void showDailyClosingPageForRoute({bool executive = false}) {
    showDailyClosingForRoute = true;
    isExecutiveClosing = executive;
    notifyListeners();
  }

  void showTransferStatusScreenForRoute({bool executive = false}) {
    showTransferStatusForRoute = true;
    routeVisible = executive;
    notifyListeners();
  }

  void showTransferStatusScreen({bool executive = false}) {
    showTransferStatus = true;
    routeVisible = executive;
    notifyListeners();
  }

  // void showTransferStatusScreenCoppy({bool executive = false}) {
  //   showTransferStatusCopyyyyy = true;
  //   isExecutivePassCoppyy = executive;
  //   notifyListeners();
  // }

  void showTransferPreviewScreen() {
    showTransferPreview = true;
    notifyListeners();
  }

  void showTransferPreviewScreenForRoute() {
    showTransferPreviewForRoute = true;
    notifyListeners();
  }

  void backToTransferStatusScreen() {
    showTransferPreview = false;
    notifyListeners();
  }

  void backToTransferStatusScreenForRoute() {
    showTransferPreviewForRoute = false;
    notifyListeners();
  }

  void showPendingTransferStatusScreen() {
    showPendingTransferStatus = true;
    notifyListeners();
  }

  void showApprovedTransferStatusScreen() {
    showApprovedTransferStatus = true;
    notifyListeners();
  }

  void showMinimumOrderScreen() {
    showMinimumOrder = true;
    notifyListeners();
  }

  void showEditMOQScreen() {
    showEditMOQ = true;
    notifyListeners();
  }

  void backToMinimumOrderScreen() {
    showEditMOQ = false;
    notifyListeners();
  }

  void showInventoryTransferScreen() {
    showInventoryTransfer = true;
    notifyListeners();
  }

  void showStoreOperatorScreen() {
    showStoreOperator = true;
    notifyListeners();
  }

  void showStockTransferScreen() {
    showStockTransfer = true;
    notifyListeners();
  }

  void backToStoreOperator() {
    showStockTransfer = false;
    notifyListeners();
  }

  void showSalesByCardScreenHC() {
    showSalesByCardHC = true;
    notifyListeners();
  }

  void showSalesByCashScreenHC() {
    showSalesByCashHC = true;
    notifyListeners();
  }

  void backToPreviusDailyClosing() {
    showDailyClosing = false;
    notifyListeners();
  }

  void backToPreviusDailyClosingForRoute() {
    showDailyClosingForRoute = false;
    notifyListeners();
  }

  void showPenaltyScreenHC() {
    showPenaltyDetailScreenHC = true;
    notifyListeners();
  }

  void showOfflineCouponScreenHC() {
    showSalesByOfflineCouponDetailScreenHC = true;
    notifyListeners();
  }

  void showOnlineCouponScreenHC() {
    showSalesByOnlineCouponDetailScreenHC = true;
    notifyListeners();
  }

  void showSalesByCreditScreenHC() {
    showSalesByCreditDetailScreenHC = true;
    notifyListeners();
  }

  void showCorporateCustomersScreenHC() {
    showCorporateCustomersDetailScreenHC = true;
    notifyListeners();
  }

  void showMaintenanceChargeScreenHC() {
    showMaintenanceChargeDetailScreenHC = true;
    notifyListeners();
  }

  void showCouponBookSaleScreenHC() {
    showCouponBookSaleDetailScreenHC = true;
    notifyListeners();
  }

  void showCouponBookSaleScreen() {
    showCouponBookSaleDetailScreen = true;
    notifyListeners();
  }

  void showTotalSalesAmountScreen() {
    showTotalSalesAmountDetailScreen = true;
    notifyListeners();
  }

  void showTotalReceivedScreen() {
    showTotalReceivedDetailScreen = true;
    notifyListeners();
  }

  void backToPreviousHeadCashierTabSubScreen() {
    notifyListeners();
  }

  void backToPreviousHeadCashierInfoScreen() {
    showHeadCashierTotalReceivedScreen = false;

    showCouponBookSaleDetailScreenHC = false;
    showMaintenanceChargeDetailScreenHC = false;
    showSalesByCreditDetailScreenHC = false;
    showCorporateCustomersDetailScreenHC = false;
    showCompanyAdjustmentDetailScreenHC = false;
    showSalesByOnlineCouponDetailScreenHC = false;
    showSalesByOfflineCouponDetailScreenHC = false;
    showSalesByCashHC = false;
    showSalesByCardHC = false;
    showPenaltyDetailScreenHC = false;

    notifyListeners();
  }

  void backToPreviousrouteBottleStoreWebScreen() {
    showTransferStatusForRoute = false;
    notifyListeners();
  }

  void backToPreviousScreen() {
    showInventoryTransfer = false;
    showPendingTransferStatus = false;
    showTransferStatus = false;
    showRouteBottleStoreWeb = false;
    showApprovedTransferStatus = false;
    showMinimumOrder = false;

    showTotalReceivedDetailScreen = false;
    showTotalSalesAmountDetailScreen = false;
    showCouponBookSaleDetailScreen = false;

    showCorporateCustomersDetailScreen = false;

    showStoreOperator = false;

    showCorporateCustomer2DetailScreen = false;

    notifyListeners();
  }

  bool _isLoading = false;

  List<List<String>> tableRows = [];

// Fixed number of columns (6) - keeping your original structure
  final List<String> tableColumns = [
    'SL',
    'Date',
    'Time',
    'Route',
    'Loaded',
    'Unloaded'
  ];

  bool get isLoading => _isLoading;

// Initialize and fetch data
  void init() {
    fetchTransferData();
  }

// Fetch all data without filtering
  Future<void> fetchTransferData() async {
    try {
      _isLoading = true;
      notifyListeners();

      final FirebaseFirestore firestore = FirebaseFirestore.instance;

      // Clear old data
      tableRows.clear();

      // Query Firestore collection - no date or other filters
      QuerySnapshot querySnapshot = await firestore
          .collection('STOCK_TRANSFER')
          .get();

      // Process data
      if (querySnapshot.docs.isNotEmpty) {
        int slNo = 1;

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          // Format date and time
          String date = '';
          String time = '';
          if (data['ADDED_DATE'] != null) {
            DateTime dateTime = (data['ADDED_DATE'] as Timestamp).toDate();
            date = DateFormat('dd/MM/yyyy').format(dateTime);
            time = DateFormat('h:mm a').format(dateTime);
          }

          // Get route or name info
          String routeInfo = '';
          String transferTo = data['TRANSFER_TO'] ?? '';

          if (transferTo == 'Route') {
            if (data['ROUTE_NUMBER'] is String) {
              routeInfo = data['ROUTE_NUMBER'];
            } else if (data['ROUTE_NUMBER'] is List) {
              routeInfo = (data['ROUTE_NUMBER'] as List).join(', ');
            }
          } else if (transferTo == 'Sales Executive') {
            routeInfo = data['SALES_EXECUTIVE_NAME'] ?? '';
          } else {
            routeInfo = '-'; // Empty placeholder for warehouse
          }

          String transferType = data['TRANSFER_TYPE'] ?? '';

          // Main row for 5 gallon bottles
          String loaded5Gal = '0';
          String unloaded5Gal = '0';

          if (transferType == 'LOADED') {
            loaded5Gal = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toString();
          } else if (transferType == 'UNLOADED') {
            unloaded5Gal = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toString();
          }

          // Add main row for 5 gallon bottles
          List<String> mainRow = [
            slNo.toString(),
            date,
            time,
            routeInfo,
            loaded5Gal,
            unloaded5Gal
          ];

          tableRows.add(mainRow);
          slNo++;

          // Process OTHER_PRODUCTS array
          if (data['OTHER_PRODUCTS'] != null && data['OTHER_PRODUCTS'] is List) {
            List<dynamic> otherProducts = data['OTHER_PRODUCTS'];

            for (var product in otherProducts) {
              if (product is Map<String, dynamic>) {
                String productName = product['productName'] ?? '';
                String productCategory = product['productCategory'] ?? '';
                String quantity = (product['quantity'] ?? 0).toString();
                String productTransferType = product['transferType'] ?? '';

                // Create product-specific row
                String loadedValue = '0';
                String unloadedValue = '0';

                if (productTransferType == 'LOADED') {
                  loadedValue = quantity;
                } else if (productTransferType == 'UNLOADED') {
                  unloadedValue = quantity;
                }

                // Product rows with the same date/time/route but specific product details
                List<String> productRow = [
                  slNo.toString(),
                  date,
                  time,
                  routeInfo,
                  loadedValue,
                  unloadedValue
                ];

                tableRows.add(productRow);
                slNo++;
              }
            }
          }

          // Add empty row for separation
          List<String> emptyRow = ['', '', '', '', '', ''];
          tableRows.add(emptyRow);
          slNo++;
        }
      }

      // No test data added - we'll show actual data only

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('ERROR FETCHING DATA: $e');
      _isLoading = false;
      notifyListeners();
    }
  }
}

