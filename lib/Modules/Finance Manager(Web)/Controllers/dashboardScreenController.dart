import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Admin(web)/models/adminModels.dart';
import '../../Head Cashier/model/CorpurateCustomerListModel.dart';
import 'financeManagerMainProvider.dart';

class DashboardScreenProvider with ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index,BuildContext context) {
    final financeProvider = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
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

  DateTime? _startCreditHeadDate;
  DateTime? _endCreditHeadDate;
  DateTime? _filterStartDate;
  DateTime? _filterEndDate;
  DateTime? _selectedMonthDate;

  DateTime? get startCreditHeadDate => _startCreditHeadDate;
  DateTime? get endCreditHeadDate => _endCreditHeadDate;
  DateTime? get filterStartDate => _filterStartDate;
  DateTime? get filterEndDate => _filterEndDate;
  DateTime? get selectedMonthDate => _selectedMonthDate;

  set startCreditHeadDate(DateTime? val) {
    _startCreditHeadDate = val;
    notifyListeners();
  }

  set endCreditHeadDate(DateTime? val) {
    _endCreditHeadDate = val;
    notifyListeners();
  }

  set filterStartDate(DateTime? val) {
    _filterStartDate = val;
    notifyListeners();
  }

  set filterEndDate(DateTime? val) {
    _filterEndDate = val;
    notifyListeners();
  }

  set selectedMonthDate(DateTime? val) {
    _selectedMonthDate = val;
    notifyListeners();
  }

  void setCreditHeadDateRange({
    required DateTime start,
    required DateTime end,
  }) {
    _startCreditHeadDate = start;
    _endCreditHeadDate = end;
    _filterStartDate = start;
    _filterEndDate = end;
    notifyListeners();
  }

  void resetCreditHeadDates() {
    _startCreditHeadDate = null;
    _endCreditHeadDate = null;
    _filterStartDate = null;
    _filterEndDate = null;
    _selectedMonthDate = null;
    _selectedDate = DateTime.now();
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
  bool? showCouponBookSaleDetailScreenFM;
  bool? showTotalSalesAmountDetailScreen;
  bool? showTotalReceivedDetailScreen;
  bool? showCorporateCustomer2DetailScreen;
  bool? showPaymentHistoryScreen;
  bool? showHeadCashierInfoScreen;
  bool? showHeadCashierTotalSalesScreen;
  bool? showHeadCashierTotalReceivedScreen;

  void showBottleLoseScreen() {
    showSalesByCard = true;
    notifyListeners();
  }

  void showSalesByCashScreen() {
    showSalesByCash = true;
    notifyListeners();
  }

  void showShortageScreen() {
    showPenaltyDetailScreen = true;
    notifyListeners();
  }

  void showCardScreen() {
    showSalesByOfflineCouponDetailScreen = true;
    notifyListeners();
  }

  void showCorporateCutomerScreen() {
    showSalesByOnlineCouponDetailScreen = true;
    notifyListeners();
  }

  void showCouponSale() {
    showCompanyAdjustmentDetailScreen = true;
    notifyListeners();
  }

  void showSalesByCreditScreen() {
    showSalesByCreditDetailScreen = true;
    notifyListeners();
  }

  void showDepositReturnScreen() {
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

  StaffDetailsClass? selectedStaff;
  void showHeadCashierInfo(StaffDetailsClass staff,) {
    selectedStaff = staff;
    showHeadCashierInfoScreen = true;
    notifyListeners();
  }
  CorporateCustomerModel? selectedStaffForPaymentHisto;

  void showPaymentHistory(CorporateCustomerModel staff,) {
    selectedStaffForPaymentHisto =staff;
    showPaymentHistoryScreen = true;
    notifyListeners();
  }
  String? selectedStaffId;
  String? selectedJobRole;
  CorporateCustomerModel? customer;
  void showCorporateCustomer2Screen(CorporateCustomerModel cop,String staffId, String jobRole) {
    customer = cop;
    selectedStaffId = staffId;
    selectedJobRole = jobRole;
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

  void showDepositReturn() {
    showSalesByOfflineCouponDetailScreenHC = true;
    notifyListeners();
  }

  void showOnlineCouponScreenHC() {
    showSalesByOnlineCouponDetailScreenHC = true;
    notifyListeners();
  }

  void showCorporateCutomer() {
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

  void showShortage() {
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
  void showCouponBookSaleScreenFm() {
    showCouponBookSaleDetailScreenFM = true;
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
    showPaymentHistoryScreen = false;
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


  void backSale(){
    showTotalSalesAmountDetailScreen = false;
    showTotalReceivedDetailScreen = false;
    showSalesByCashHC = false;
    showSalesByCard = false;
    showSalesByCash = false;
    showSalesByOfflineCouponDetailScreen = false;
    showSalesByOnlineCouponDetailScreen = false;
    showPenaltyDetailScreen = false;
    showCompanyAdjustmentDetailScreen = false;
    showCorporateCustomersDetailScreen = false;
    showSalesByCreditDetailScreen = false;
    showHeadCashierTotalSalesScreen = false;
    showHeadCashierTotalReceivedScreen = false;
    showSalesByCardHC = false;
    showPenaltyDetailScreenHC = false;
    showMaintenanceChargeDetailScreenHC = false;
    showSalesByOnlineCouponDetailScreenHC = false;
    showSalesByCreditDetailScreenHC = false;
    showSalesByOfflineCouponDetailScreenHC = false;
    showCouponBookSaleDetailScreen = false;
    showCouponBookSaleDetailScreenFM = false;
    notifyListeners();
  }


  /// Search Funciton ......
  TextEditingController? getSearchController(sidebarProvider, value) {
    switch (sidebarProvider.selectedIndex) {
      // case 1:
      //   return value.searchController;
      case 1:
        return value.settlementSearchController;
      case 2:
        return value.creditSearchController;
        case 3:
        return value.creditSearchControllerReport;
      case 4:
        return value.corporateSearchController;
      default:
        return null;
    }
  }

  bool isSearchEnabled(int selectedIndex) {
    return selectedIndex == 1 || selectedIndex == 2 || selectedIndex == 3 || selectedIndex == 4|| selectedIndex == 5;
  }

  String getHintText(int selectedIndex) {
    switch (selectedIndex) {
      // case 1:
      //   return 'Search Head Cashiers...';
      case 1:
        return 'Search Routes/Staff...';
      case 2:
        return 'Search Routes/Cashier...';
      case 3:
        return 'Search Credit Settlements...';
      case 4:
        return 'Search Corporate Customers...';
      default:
        return 'Search...';
    }
  }

  void handleSearch(int selectedIndex, String query, value) {
    switch (selectedIndex) {
      // case 1:
      //   value.searchHeadCashiers(query);
      //   break;
      case 1:
        value.searchSettlements(query);
      case 2:
        value.searchCreditSettlements(query);
      case 3:
        value.searchCreditSettlementsReport(query);
      case 4:
        value.searchCorporateCustomers(query);
        break;
    }
  }

  bool shouldShowClearButton(int selectedIndex, value) {
    switch (selectedIndex) {
      // case 1:
      //   return value.searchQuery.isNotEmpty;
      case 1:
        return value.settlementSearchQuery.isNotEmpty;
      case 2:
        return value.creditSearchQuery.isNotEmpty;
      case 3:
        return value.creditSearchQueryReport.isNotEmpty;
      case 4:
        return value.corporateSearchQuery.isNotEmpty;
      default:
        return false;
    }
  }

  void handleClearSearch(int selectedIndex, value) {
    switch (selectedIndex) {
      // case 1:
      //   value.clearSearch();
      //   break;
      case 1:
        value.clearSettlementSearch();
      case 2:
        value.clearCreditSettlementSearch();
      case 3:
        value.clearCreditSettlementReportSearch();
      case 4:
        value.clearCorporateCustomerSearch();
        break;
    }
  }
}

