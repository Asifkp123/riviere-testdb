import 'package:flutter/material.dart';

class DashboardScreenController with ChangeNotifier {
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
    showPenaltyDetailScreen = false;
    notifyListeners();
  }
}
