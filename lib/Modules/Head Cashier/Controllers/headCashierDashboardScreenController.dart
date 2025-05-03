import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../model/routeModelHeadCashier.dart';

class HeadCashierDashboardScreenProvider with ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;
  final FirebaseFirestore db = FirebaseFirestore.instance;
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
  bool? showSalesByCard;
  bool? showSalesByCash;
  bool? showPenaltyDetailScreen;
  bool? showSalesByOfflineCouponDetailScreen;
  bool? showSalesByOnlineCouponDetailScreen;
  bool? showCompanyAdjustmentDetailScreen;
  bool? showSalesByCreditDetailScreen;
  bool? showCorporateCustomersDetailScreen;
  bool? showMaintenanceChargeDetailScreen;
  bool? showCouponBookSaleDetailScreen;
  bool? showTotalSalesAmountDetailScreen;
  bool? showTotalReceivedDetailScreen;
  bool? showCorporateCustomer2DetailScreen;
  bool? showPaymentHistoryScreen;
  bool? showHeadCashierInfoScreen;
  bool? showHeadCashierTotalSalesScreen;
  bool? showHeadCashierTotalReceivedScreen;
  bool? showCorporateRequestsScreen;
  bool? showCorporateRequestsDetailScreen;

  void showCorporateRequestsDetail() {
    showCorporateRequestsDetailScreen = true;
    notifyListeners();
  }

  void showCorporateRequests() {
    showCorporateRequestsScreen = true;
    notifyListeners();
  }

  void showSalesByCardScreen() {
    showSalesByCard = true;
    notifyListeners();
  }

  void showSalesByCashScreen() {
    showSalesByCash = true;
    notifyListeners();
  }

  void showPenaltyScreen() {
    showPenaltyDetailScreen = true;
    notifyListeners();
  }

  void showOfflineCouponScreen() {
    showSalesByOfflineCouponDetailScreen = true;
    notifyListeners();
  }

  void showOnlineCouponScreen() {
    showSalesByOnlineCouponDetailScreen = true;
    notifyListeners();
  }

  void showCompanyAdjustmentScreen() {
    showCompanyAdjustmentDetailScreen = true;
    notifyListeners();
  }

  void showSalesByCreditScreen() {
    showSalesByCreditDetailScreen = true;
    notifyListeners();
  }

  void showCorporateCustomersScreen() {
    showCorporateCustomersDetailScreen = true;
    notifyListeners();
  }

  void showMaintenanceChargeScreen() {
    showMaintenanceChargeDetailScreen = true;
    notifyListeners();
  }

  void showHeadCashierTotalReceived() {
    showHeadCashierTotalReceivedScreen = true;
    notifyListeners();
  }

  void showHeadCashierTotalSales() {
    showHeadCashierTotalSalesScreen = true;
    notifyListeners();
  }

  void showHeadCashierInfo() {
    showHeadCashierInfoScreen = true;
    notifyListeners();
  }

  void showPaymentHistory() {
    showPaymentHistoryScreen = true;
    notifyListeners();
  }

  void showCorporateCustomer2Screen() {
    showCorporateCustomer2DetailScreen = true;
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

  void showCompanyAdjustmentScreenHC() {
    showCompanyAdjustmentDetailScreen = true;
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

  void backToPreviousCustomerScreen() {
    showCorporateRequestsScreen = false;
    showPaymentHistoryScreen = false;
    notifyListeners();
  }

  void backToPreviousCorporateRequestScreen() {
    showCorporateRequestsDetailScreen = false;
    notifyListeners();
  }

  void backToPreviousHeadCashierTabSubScreen() {
    showHeadCashierInfoScreen = false;
    notifyListeners();
  }

  void backToPreviousHeadCashierInfoScreen() {
    showHeadCashierTotalSalesScreen = false;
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

  void backToPreviousScreen() {
    showTotalReceivedDetailScreen = false;
    showTotalSalesAmountDetailScreen = false;
    showCouponBookSaleDetailScreen = false;
    showMaintenanceChargeDetailScreen = false;
    showSalesByCreditDetailScreen = false;
    showCorporateCustomersDetailScreen = false;
    showCompanyAdjustmentDetailScreen = false;
    showSalesByOnlineCouponDetailScreen = false;
    showSalesByOfflineCouponDetailScreen = false;
    showSalesByCash = false;
    showSalesByCard = false;

    showHeadCashierInfoScreen = false;
    showPenaltyDetailScreen = false;
    showPaymentHistoryScreen = false;
    showCorporateCustomer2DetailScreen = false;

    notifyListeners();
  }
  List<String> routeList = [];
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);
  List<RouteSettlement> routeSettlementList = [];
  Future<void> fetchHeadCashierRoutesByRegion(String regionName) async {
    if (regionName.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }

    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();

      routeList.clear();
      routeSettlementList.clear(); // clear the previous data

      for (var doc in querySnapshot.docs) {
        final data = doc.data();

        String routeNo = data["ROUTE_NO"] ?? "";
        String region = data["REGION_NAME"] ?? "";

        String salesmanName = '';
        double creditAmount = 0;
        final creditSnap = await db
            .collection("CREDIT_SETTLEMENT")
            .where("ROUTE_NO", isEqualTo: routeNo)
            .get();
        if (creditSnap.docs.isNotEmpty) {
          creditAmount = (creditSnap.docs.first.data()["CREDIT_AMOUNT"] ?? 0).toDouble();

        }
        String cashierName = '';
        double cashReceived = 0;
        final cashSnap = await db
            .collection("CASHIER_SETTLEMENT")
            .where("ROUTE_NO", isEqualTo: routeNo)
            .get();
        if (cashSnap.docs.isNotEmpty) {
          cashReceived = (cashSnap.docs.first.data()["CASH_RECEIVED"] ?? 0).toDouble();
          cashierName=cashSnap.docs.first.data()['']??"";
        }

        // Add to model list
        routeSettlementList.add(RouteSettlement(
          routeNo: routeNo,
          salesmanName: salesmanName,
          regionName: region,
          creditAmount: creditAmount,
          cashReceived: cashReceived,
          cashierName: cashierName,
        ));

        // Optional: still keep routeNo if needed separately
        routeList.add(routeNo);
      }

      selectedActivityRoute.value = null;
      notifyListeners();
    } catch (e) {
      print("Error fetching route details for region $regionName: $e");
    }
  }









}
