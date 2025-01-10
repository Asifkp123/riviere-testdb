import 'package:ant_design_flutter/ant_design_flutter.dart';

class DashboardScreenControllerForGM extends ChangeNotifier{
  bool? showPhoneOrder;
  bool? showServiceAgreement;
  bool? showMissingAdjustment;
  bool? showTotalRaisedTickets;
  bool? showNewCustomer;
  bool? showProductWiseSalesReport;
  bool? showTotalSalesAmountDetailScreen;
  bool? showTotalReceivedDetailScreen;

  void showPhoneOrderScreen() {
    showPhoneOrder = true;
    notifyListeners();
  }
  void showTotalRaisedTicketsScreen() {
    showTotalRaisedTickets = true;
    notifyListeners();
  }


  void showMissingAdjustmentScreen() {
    showMissingAdjustment = true;
    notifyListeners();
  }

  void showServiceAgreementScreen() {
    showServiceAgreement = true;
    notifyListeners();
  }

  void showNewCustomerScreen() {
    showNewCustomer = true;
    notifyListeners();
  }

  void showProductWiseSalesReportScreen() {
    showProductWiseSalesReport = true;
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

}