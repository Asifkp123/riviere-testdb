import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/addRegionScreen/addRegionScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addRoutesScreen/addRoutesScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/companyAdjustmentDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/corporateCustomerDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/couponBookDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/dashboardSection.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/maintananceChargeDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/penaltyDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCardDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCashDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCreditScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByOfflineCuponDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByOnlineDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/totalReceivedAmountScreenForFM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/totalSalesAmountDetailScreenForFM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/corporateCustomer/corporateCustomerScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/corporateCustomer/corporate_customer_detail_screen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/corporateCustomer/payment_history.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/creditsettlement_branch.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/headCashierScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/head_cashiers_info.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/total_recieved_amount_all.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/total_sales_amount_for_head_cashiers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/companyAdjustmentDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/corporateCustomerDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/couponBookDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/maintananceChargeDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/penaltyDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/salesByCardDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/salesByCashDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/salesByCreditScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/salesByOfflineCuponDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/head_cashiers/widgets/salesByOnlineDetailScreenHC.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/settlementreport_branch.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/ExistingCustomerBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/customerOnVacationScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/locationShiftedScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/newCustomerScreenCRM_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/otherCallBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/pendingTaskScreen/pendingTaskScreenCRM_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/splitAccountScreenCRM_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/view/serviceReportScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Phone_Orders.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Service_Status/Service_Status_Tabbar.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Total_Raised_Tickets.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/agentScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/dashboardScreen/dashboardScreenForCMR.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/widgets/sideBarForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/Product_wise_sales_Report.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/ReportScreen/ReportScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/Route.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/homeScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Missing%20Adjustment/Missing%20Excess%20Tab.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/RouteScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/Store%20Operators/Store%20Operators.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/branchRouteScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/currentStatusScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/inventoryReport/inventoryScreen_tabBar.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/newCustomer.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Create%20Routes/createRoutesScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driver%20Toggle.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driverView_Active.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driverView_Leave.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driverView_Vacation.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/New%20Customers/newCustomerScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/addDriverScreenGM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/addSalesExecutiveScreenBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/addSalesmanScreenBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/buildSettingsScreenBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/normalAndStaticToggle.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/routeDetailScreenForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20Executive%20Toggle.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20ExecutiveView_Active.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20ExecutiveView_Leave.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20ExecutiveView_Vacation.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/sales%20Men%20Toggle.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/sales%20MenView_Active.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/sales%20MenView_Leave.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/sales%20MenView_Vacation.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/customers/customersScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAgreement_tabBar.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';

// class DashboardScreenForBM extends StatelessWidget {
//   final List<Widget> sections = [
//     HomeScreen(),
//     ReportScreen_BM(),
//     NormalAndStatic(),
//     SalesExecutiveToggle(),
//     SalesMenToggle(),
//     DriverToggle(),
//     CustomersScreenBm(),
//     NewCustomerScreen(),
//     CreateRoutesScreen(),
//     DashboardScreenForCMR(),
//     TotalRaisedTickets(),
//     PhoneOrders(),
//     ServiceStatusTabbar(),
//     SplitAccountscreencrmBm(),
//     NewCustomerScreencrmBm(),
//     CustomerOnVacationScreenBm(),
//     LocationShiftedScreenBm(),
//     Center(
//       child: Text('other call'),
//     ),
//     Center(
//       child: Text('Existing customer'),
//     ),
//     PendingTaskScreenCRMBM(),
//     AgentScreen(),
//     DashboardScreenForAccInBM(),
//     HeadCashierScreenBM(),
//     SettlementreportBranch(),
//     CreditsettlementBranch(),
//     CorporateCustomersScreen(),
//     BranchRouteScreenBm(),
//     CurrentStatusScreenBm(),
//     InventoryscreenTabbar(),
//     StoreOperatorsScreenBranch(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final sidebarProvider =
//         Provider.of<DashboardScreenControllerForBM>(context);

//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SidebarForBM(),
//             sizedBoxWT10,
//             // Main Content
//             Expanded(
//               child: sidebarProvider.showPhoneOrder == true &&
//                       sidebarProvider.selectedIndex == 0
//                   ? PhoneOrders()
//                   : sidebarProvider.showTotalRaisedTickets == true &&
//                           sidebarProvider.selectedIndex == 0
//                       ? TotalRaisedTickets()
//                       : sidebarProvider.showPhoneOrder == true &&
//                               sidebarProvider.selectedIndex == 0
//                           ? TotalSalesAmountDetailScreenForBM()
//                           : sidebarProvider.showTotalSalesAmountDetailScreen == true &&
//                                   sidebarProvider.selectedIndex == 0
//                               ? TotalSalesAmountDetailScreenForBM()
//                               : sidebarProvider.showTotalReceivedDetailScreen == true &&
//                                       sidebarProvider.selectedIndex == 0
//                                   ? TotalRecievedAmountDetailScreenForBM()
//                                   : sidebarProvider.showProductWiseSalesReport == true &&
//                                           sidebarProvider.selectedIndex == 0
//                                       ? ProductWiseSalesReport()
//                                       : sidebarProvider.showNewCustomer == true &&
//                                               sidebarProvider.selectedIndex == 0
//                                           ? NewCustomer()
//                                           : sidebarProvider.showServiceAgreement ==
//                                                       true &&
//                                                   sidebarProvider.selectedIndex ==
//                                                       0
//                                               ? ServiceAgreementTabBar()
//                                               : sidebarProvider.showMissingAdjustment ==
//                                                           true &&
//                                                       sidebarProvider.selectedIndex ==
//                                                           0
//                                                   ? MissingAdjustmentAndExcessTabBar()
//                                                   : sidebarProvider.showSalesExecutiveActive ==
//                                                               true &&
//                                                           sidebarProvider.selectedIndex ==
//                                                               3
//                                                       ? SalesExecutiveviewActive()
//                                                       : sidebarProvider.showSalesExecutiveVacation ==
//                                                                   true &&
//                                                               sidebarProvider.selectedIndex ==
//                                                                   3
//                                                           ? SalesExecutiveviewVacation()
//                                                           : sidebarProvider.showSalesExecutiveLeave ==
//                                                                       true &&
//                                                                   sidebarProvider.selectedIndex == 3
//                                                               ? SalesExecutiveViewLeave()
//                                                               : sidebarProvider.showSalesmanActive == true && sidebarProvider.selectedIndex == 4
//                                                                   ? SalesMenviewActive()
//                                                                   : sidebarProvider.showSalesmanVacation == true && sidebarProvider.selectedIndex == 4
//                                                                       ? SalesMenViewVacation()
//                                                                       : sidebarProvider.showSalesmanLeave == true && sidebarProvider.selectedIndex == 4
//                                                                           ? SalesMenViewLeave()
//                                                                           : sidebarProvider.showDriverActive == true && sidebarProvider.selectedIndex == 5
//                                                                               ? DriverViewActive()
//                                                                               : sidebarProvider.showDriverVacation == true && sidebarProvider.selectedIndex == 5
//                                                                                   ? DriverViewLeave()
//                                                                                   : sidebarProvider.showDriverLeave == true && sidebarProvider.selectedIndex == 5
//                                                                                       ? DriverViewVacation()
//                                                                                       : sidebarProvider.showReportScreen == true && sidebarProvider.selectedIndex == 12
//                                                                                           ? ServiceReportScreenBm()
//                                                                                           : sidebarProvider.showSalesByCard == true && sidebarProvider.selectedIndex == 21
//                                                                                               ? SalesByCardDetailScreen()
//                                                                                               : sidebarProvider.showSalesByCash == true && sidebarProvider.selectedIndex == 21
//                                                                                                   ? SalesByCashDetailScreen()
//                                                                                                   : sidebarProvider.showSalesByCreditDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                       ? SalesByCreditDetailScreen()
//                                                                                                       : sidebarProvider.showSalesByOnlineCouponDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                           ? SalesByOnlineDetailScreen()
//                                                                                                           : sidebarProvider.showCompanyAdjustmentDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                               ? CompanyAdjustmentDetailScreen()
//                                                                                                               : sidebarProvider.showPenaltyDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                                   ? PenaltyDetailScreen()
//                                                                                                                   : sidebarProvider.showSalesByOfflineCouponDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                                       ? SalesByOfflineDetailScreen()
//                                                                                                                       : sidebarProvider.showCorporateCustomersDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                                           ? CorporateCustomerDetailScreen()
//                                                                                                                           : sidebarProvider.showMaintenanceChargeDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                                               ? MaintenanceChargeDetailScreen()
//                                                                                                                               : sidebarProvider.showCouponBookSaleDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                                                   ? CouponBookSaleDetailScreen()
//                                                                                                                                   : sidebarProvider.showTotalSalesAmountDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                                                       ? TotalSalesAmountDetailScreenForBM()
//                                                                                                                                       : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 21
//                                                                                                                                           ? TotalRecievedAmountDetailScreenForBM()
//                                                                                                                                           : sidebarProvider.showHeadCashierTotalSalesScreen == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                               ? TotalSalesAmountForHeadCashiers()
//                                                                                                                                               : sidebarProvider.showHeadCashierTotalReceivedScreen == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                   ? TotalRecievedAmountAll()
//                                                                                                                                                   : sidebarProvider.showSalesByCardHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                       ? SalesByCardDetailScreenHC()
//                                                                                                                                                       : sidebarProvider.showSalesByCashHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                           ? SalesByCashDetailScreenHC()
//                                                                                                                                                           : sidebarProvider.showSalesByCreditDetailScreenHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                               ? SalesByCreditDetailScreenHC()
//                                                                                                                                                               : sidebarProvider.showSalesByOnlineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                                   ? SalesByOnlineDetailScreenHC()
//                                                                                                                                                                   : sidebarProvider.showCompanyAdjustmentDetailScreenHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                                       ? CompanyAdjustmentDetailScreenHC()
//                                                                                                                                                                       : sidebarProvider.showPenaltyDetailScreenHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                                           ? PenaltyDetailScreenHC()
//                                                                                                                                                                           : sidebarProvider.showSalesByOfflineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                                               ? SalesByOfflineDetailScreenHC()
//                                                                                                                                                                               : sidebarProvider.showCorporateCustomersDetailScreenHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                                                   ? CorporateCustomerDetailScreenHC()
//                                                                                                                                                                                   : sidebarProvider.showMaintenanceChargeDetailScreenHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                                                       ? MaintenanceChargeDetailScreenHC()
//                                                                                                                                                                                       : sidebarProvider.showCouponBookSaleDetailScreenHC == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                                                           ? CouponBookSaleDetailScreenHC()
//                                                                                                                                                                                           : sidebarProvider.showHeadCashierInfoScreen == true && sidebarProvider.selectedIndex == 22
//                                                                                                                                                                                               ? HeadCashiersInfo()
//                                                                                                                                                                                               : sidebarProvider.showPaymentHistoryScreen == true && sidebarProvider.selectedIndex == 25
//                                                                                                                                                                                                   ? PaymentHistory()
//                                                                                                                                                                                                   : sidebarProvider.showCorporateCustomer2DetailScreen == true && sidebarProvider.selectedIndex == 25
//                                                                                                                                                                                                       ? CorporateCustomer2DetailScreen()
//                                                                                                                                                                                                       : sections[sidebarProvider.selectedIndex],
//               //     Center(
//               //   child: Text('Main Content'),
//               // ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class DashboardScreenForBM extends StatelessWidget {
  final List<Widget> sections = [
    HomeScreenForBranchManager(),
    ReportScreen_BM(),
    NormalAndStatic(),
    SalesExecutiveToggle(),
    SalesMenToggle(),
    DriverToggle(),
    CustomersScreenBm(),
    NewCustomerScreen(), //pending

    DashboardScreenForCMR(),
    TotalRaisedTickets(),
    PhoneOrders(),
    ServiceStatusTabbar(),
    SplitAccountscreencrmBm(),
    NewCustomerScreencrmBm(),
    CustomerOnVacationScreenBm(),
    LocationShiftedScreenBm(),
    othercallBM(), //pending
    existingcustomersBM(), //pending
    PendingTaskScreenCRMBM(),
    AgentScreen(),
    DashboardScreenForAccInBM(),
    HeadCashierScreenBM(),
    SettlementreportBranch(),
    CreditsettlementBranch(),
    CorporateCustomersScreen(),
    BranchRouteScreenBm(),
    CurrentStatusScreenBm(),
    InventoryscreenTabbar(),
    StoreOperatorsScreenBranch(),

    // AddBuildingScreen(),
    // AddRoutesScreen(),
    // AddRegionScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForBM>(context);

    Widget getMainContent() {
      switch (sidebarProvider.selectedIndex) {
        case 0:
          if (sidebarProvider.showPhoneOrder == true) return PhoneOrders();
          if (sidebarProvider.showTotalRaisedTickets == true)
            return TotalRaisedTickets();
          if (sidebarProvider.showProductWiseSalesReport == true)
            return const ProductWiseSalesReport();
          if (sidebarProvider.showNewCustomer == true) return NewCustomer();
          if (sidebarProvider.showRouteDetail == true) return RoutePage();
          if (sidebarProvider.showServiceAgreement == true)
            return ServiceAgreementTabBar();
          if (sidebarProvider.showMissingAdjustment == true)
            return MissingAdjustmentAndExcessTabBar();
          return sections[0];
        case 2:
          if (sidebarProvider.showProductWiseSalesReport == true)
            return const ProductWiseSalesReport();
          if (sidebarProvider.showNewCustomer == true) return NewCustomer();

          if (sidebarProvider.showServiceAgreement == true)
            return ServiceAgreementTabBar();
          if (sidebarProvider.showMissingAdjustment == true)
            return MissingAdjustmentAndExcessTabBar();
          if (sidebarProvider.showBuildSettingsScreen == true)
            return BuildSettingsScreenGM();
          if (sidebarProvider.showAddSalesExecutiveScreen == true)
            return AddSalesExecutiveScreen();
          if (sidebarProvider.showAddDriverScreen == true)
            return AddDriverScreen();
          if (sidebarProvider.showAddSalesManScreen == true)
            return AddSalesmanScreenGM();

          if (sidebarProvider.showRouteDetailForSales == true)
            return RouteDetailScreenForBM();
          return sections[2];
        case 3:
          if (sidebarProvider.showSalesExecutiveActive == true)
            return SalesExecutiveviewActive();
          if (sidebarProvider.showSalesExecutiveVacation == true)
            return SalesExecutiveviewVacation();
          if (sidebarProvider.showSalesExecutiveLeave == true)
            return SalesExecutiveViewLeave();
          return sections[3];
        case 4:
          if (sidebarProvider.showSalesmanActive == true)
            return SalesMenviewActive();
          if (sidebarProvider.showSalesmanVacation == true)
            return SalesMenViewVacation();
          if (sidebarProvider.showSalesmanLeave == true)
            return SalesMenViewLeave();
          return sections[4];
        case 5:
          if (sidebarProvider.showDriverActive == true)
            return DriverViewActive();
          if (sidebarProvider.showDriverVacation == true)
            return DriverViewVacation();
          if (sidebarProvider.showDriverLeave == true) return DriverViewLeave();
          return sections[5];
        case 8:
          if (sidebarProvider.showTotalRaisedTickets == true)
            return TotalRaisedTickets();
          if (sidebarProvider.showAgentScreen == true) return AgentScreen();
          if (sidebarProvider.showPhoneOrderCMR == true) return PhoneOrders();
          if (sidebarProvider.showLocationShifted == true)
            return LocationShiftedScreenBm();
          if (sidebarProvider.showPendingTask == true)
            return PendingTaskScreenCRMBM();
          if (sidebarProvider.showNewCustomerCMR == true)
            return NewCustomerScreencrmBm();
          if (sidebarProvider.showOtherCall == true) return othercallBM();
          if (sidebarProvider.showCustomerOnvacation == true)
            return CustomerOnVacationScreenBm();
          if (sidebarProvider.showExistingCustomer == true)
            return existingcustomersBM();
          if (sidebarProvider.showSplitAccount == true)
            return SplitAccountscreencrmBm();
          return sections[8];
        case 11:
          if (sidebarProvider.showReportScreen == true)
            return ServiceReportScreenBm();
          return sections[11];
        case 20:
          if (sidebarProvider.showSalesByCard == true)
            return SalesByCardDetailScreen();
          if (sidebarProvider.showSalesByCash == true)
            return SalesByCashDetailScreen();
          if (sidebarProvider.showSalesByCreditDetailScreen == true)
            return SalesByCreditDetailScreen();
          if (sidebarProvider.showSalesByOnlineCouponDetailScreen == true)
            return SalesByOnlineDetailScreen();
          if (sidebarProvider.showCompanyAdjustmentDetailScreen == true)
            return CompanyAdjustmentDetailScreen();
          if (sidebarProvider.showPenaltyDetailScreen == true)
            return PenaltyDetailScreen();
          if (sidebarProvider.showSalesByOfflineCouponDetailScreen == true)
            return SalesByOfflineDetailScreen();
          if (sidebarProvider.showCorporateCustomersDetailScreen == true)
            return CorporateCustomerDetailScreen();
          if (sidebarProvider.showMaintenanceChargeDetailScreen == true)
            return MaintenanceChargeDetailScreen();
          if (sidebarProvider.showCouponBookSaleDetailScreen == true)
            return CouponBookSaleDetailScreen();
          if (sidebarProvider.showTotalSalesAmountDetailScreen == true)
            return TotalSalesAmountDetailScreenForBM();
          if (sidebarProvider.showTotalReceivedDetailScreen == true)
            return TotalRecievedAmountDetailScreenForBM();
          return sections[20];
        case 21:
          if (sidebarProvider.showHeadCashierTotalSalesScreen == true)
            return TotalSalesAmountForHeadCashiers();
          if (sidebarProvider.showHeadCashierTotalReceivedScreen == true)
            return TotalRecievedAmountAll();
          if (sidebarProvider.showSalesByCardHC == true)
            return SalesByCardDetailScreenHC();
          if (sidebarProvider.showSalesByCashHC == true)
            return SalesByCashDetailScreenHC();
          if (sidebarProvider.showSalesByCreditDetailScreenHC == true)
            return SalesByCreditDetailScreenHC();
          if (sidebarProvider.showSalesByOnlineCouponDetailScreenHC == true)
            return SalesByOnlineDetailScreenHC();
          if (sidebarProvider.showCompanyAdjustmentDetailScreenHC == true)
            return CompanyAdjustmentDetailScreenHC();
          if (sidebarProvider.showPenaltyDetailScreenHC == true)
            return PenaltyDetailScreenHC();
          if (sidebarProvider.showSalesByOfflineCouponDetailScreenHC == true)
            return SalesByOfflineDetailScreenHC();
          if (sidebarProvider.showCorporateCustomersDetailScreenHC == true)
            return CorporateCustomerDetailScreenHC();
          if (sidebarProvider.showMaintenanceChargeDetailScreenHC == true)
            return MaintenanceChargeDetailScreenHC();
          if (sidebarProvider.showCouponBookSaleDetailScreenHC == true)
            return CouponBookSaleDetailScreenHC();
          if (sidebarProvider.showHeadCashierInfoScreen == true)
            return HeadCashiersInfo();
          return sections[21];
        case 24:
          if (sidebarProvider.showPaymentHistoryScreen == true)
            return const PaymentHistory();
          if (sidebarProvider.showCorporateCustomer2DetailScreen == true)
            return CorporateCustomer2DetailScreen();
          return sections[24];
        case 26:
          if (sidebarProvider.showRouteWiseStorageStatus == true)
            return RouteScreenBm();
          return sections[26];
        default:
          return sections[sidebarProvider.selectedIndex];
      }
    }

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SidebarForBM(),
            sizedBoxWT10,
            Expanded(
              child: getMainContent(),
            ),
          ],
        ),
      ),
    );
  }
}
