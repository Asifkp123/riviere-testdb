import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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

import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/pendingTaskScreen/pendingTaskScreenCRM_BM.dart';

import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/view/serviceReportScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Phone_Orders.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Total_Raised_Tickets.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/agentScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/Product_wise_sales_Report.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/ReportScreen/ReportScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Missing%20Adjustment/Missing%20Excess%20Tab.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/Store%20Operators/Store%20Operators.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/branchRouteScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/currentStatusScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/inventoryReport/inventoryScreen_tabBar.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/newCustomer.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driverView_Active.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driverView_Leave.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driverView_Vacation.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/New%20Customers/newCustomerScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20ExecutiveView_Active.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20ExecutiveView_Leave.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20ExecutiveView_Vacation.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/sales%20MenView_Active.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/sales%20MenView_Leave.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/sales%20MenView_Vacation.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAgreement_tabBar.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/dashboardTabScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/corpcust_general.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/creditsettle_general.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/headCashiers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/settlementrep_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/AgentScreen%20GM/AgentMainScreen_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/DashBorardScreen_For_Crm_GM/View/DashBoard/dashboardScreen_CRMGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/Service_Status_Tabbar.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/customerOnVacationCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/locationShiftedScreenCRM_BM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/newCustomerScreenCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/phoneOrderScreenCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/splitAccountScreenCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/ticketsRaisedScreenCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/DashboardScreen/widgets/sideBarForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/HomeScreen/dashboardScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ExistingCustomersGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/PendingTask.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ReportScreen/ReportScreenGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/othercallGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Customer/CustomerToggle.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Driver%20GM/Driver%20Toggle%20GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/New%20Customer/NewCustomerScreen_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Route/routeDetailScreenForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Sales%20Exicutive%20GM/Sales%20Executive%20Toggle%20GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesMen%20GM/SalesMen%20Toggle%20GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/InventoryReport/inventoryrep_tabgen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/routestore_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/storeOperatorScreen_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storecurrentstatus_gen.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';

class DashboardScreenForGM extends StatelessWidget {
  final List<Widget> sections = [
    const DashboardScreen_GM(),
    const ReportScreen_GM(),
    RouteDetailScreenForGM(),
    const SalesExecutiveToggleGm(),
    const SalesMenToggleGm(),
    const DriverToggleGm(),
    const CustomersToggle_GM(),
    NewCustomerScreen_Gm(), //pending

    DashboardScreen_CRMGM(),
    TicketsRaisedScreenCRMGM(),
    PhoneOrderScreenCRMGM(),
    const ServiceStatusTabbarGM(),
    LocationShiftedScreenCRMGM(),
    NewCustomerScreenCRMGM(),
    CustomerOnVacationScreenCRMGM(),
    SplitAccountScreenCRMGM(),
    othercallGM(),
    existingcustomersGM(),

    pensingTaskGM(),
    const AgentMainScreen_GM(),
    const DashBoardTabScreenGM(),
    HeadCashiersHomeGM(),
    SettlementreportGen(),
    CreditsettlementGen(),

    CorpcustGeneral(),
    StorecurrentstatusGen(),
    const RoutestoreGen(),
    InventoryReportTabGen(),
    StoreOperatorScreenGM(),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenControllerForGM>(context);

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SidebarForGM(),

            sizedBoxWT10,
            // Main Content
            Expanded(
              child: sidebarProvider.showPhoneOrder == true &&
                      sidebarProvider.selectedIndex == 0
                  ? PhoneOrders()
                  : sidebarProvider.showTotalRaisedTickets == true &&
                          sidebarProvider.selectedIndex == 0
                      ? TotalRaisedTickets()
                      : sidebarProvider.showPhoneOrder == true &&
                              sidebarProvider.selectedIndex == 0
                          ? TotalSalesAmountDetailScreenForBM()
                          : sidebarProvider.showTotalSalesAmountDetailScreen == true &&
                                  sidebarProvider.selectedIndex == 0
                              ? TotalSalesAmountDetailScreenForBM()
                              : sidebarProvider.showTotalReceivedDetailScreen == true &&
                                      sidebarProvider.selectedIndex == 0
                                  ? TotalRecievedAmountDetailScreenForBM()
                                  : sidebarProvider.showProductWiseSalesReport == true &&
                                          sidebarProvider.selectedIndex == 0
                                      ? const ProductWiseSalesReport()
                                      : sidebarProvider.showNewCustomer == true &&
                                              sidebarProvider.selectedIndex == 0
                                          ? NewCustomer()
                                          : sidebarProvider.showServiceAgreement ==
                                                      true &&
                                                  sidebarProvider.selectedIndex ==
                                                      0
                                              ? ServiceAgreementTabBar()
                                              : sidebarProvider.showMissingAdjustment ==
                                                          true &&
                                                      sidebarProvider.selectedIndex ==
                                                          0
                                                  ? MissingAdjustmentAndExcessTabBar()
                                                  : sidebarProvider.showSalesExecutiveActive ==
                                                              true &&
                                                          sidebarProvider.selectedIndex ==
                                                              3
                                                      ? const SalesExecutiveviewActive()
                                                      : sidebarProvider.showSalesExecutiveVacation ==
                                                                  true &&
                                                              sidebarProvider.selectedIndex ==
                                                                  3
                                                          ? const SalesExecutiveviewVacation()
                                                          : sidebarProvider.showSalesExecutiveLeave ==
                                                                      true &&
                                                                  sidebarProvider.selectedIndex == 3
                                                              ? const SalesExecutiveViewLeave()
                                                              : sidebarProvider.showSalesmanActive == true && sidebarProvider.selectedIndex == 4
                                                                  ? const SalesMenviewActive()
                                                                  : sidebarProvider.showSalesmanVacation == true && sidebarProvider.selectedIndex == 4
                                                                      ? SalesMenViewVacation()
                                                                      : sidebarProvider.showSalesmanLeave == true && sidebarProvider.selectedIndex == 4
                                                                          ? SalesMenViewLeave()
                                                                          : sidebarProvider.showDriverActive == true && sidebarProvider.selectedIndex == 5
                                                                              ? DriverViewActive()
                                                                              : sidebarProvider.showDriverVacation == true && sidebarProvider.selectedIndex == 5
                                                                                  ? DriverViewLeave()
                                                                                  : sidebarProvider.showDriverLeave == true && sidebarProvider.selectedIndex == 5
                                                                                      ? const DriverViewVacation()
                                                                                      : sidebarProvider.showReportScreen == true && sidebarProvider.selectedIndex == 12
                                                                                          ? ServiceReportScreenBm()
                                                                                          : sidebarProvider.showSalesByCard == true && sidebarProvider.selectedIndex == 21
                                                                                              ? SalesByCardDetailScreen()
                                                                                              : sidebarProvider.showSalesByCash == true && sidebarProvider.selectedIndex == 21
                                                                                                  ? SalesByCashDetailScreen()
                                                                                                  : sidebarProvider.showSalesByCreditDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                      ? SalesByCreditDetailScreen()
                                                                                                      : sidebarProvider.showSalesByOnlineCouponDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                          ? SalesByOnlineDetailScreen()
                                                                                                          : sidebarProvider.showCompanyAdjustmentDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                              ? CompanyAdjustmentDetailScreen()
                                                                                                              : sidebarProvider.showPenaltyDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                  ? PenaltyDetailScreen()
                                                                                                                  : sidebarProvider.showSalesByOfflineCouponDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                      ? SalesByOfflineDetailScreen()
                                                                                                                      : sidebarProvider.showCorporateCustomersDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                          ? CorporateCustomerDetailScreen()
                                                                                                                          : sidebarProvider.showMaintenanceChargeDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                              ? MaintenanceChargeDetailScreen()
                                                                                                                              : sidebarProvider.showCouponBookSaleDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                                  ? CouponBookSaleDetailScreen()
                                                                                                                                  : sidebarProvider.showTotalSalesAmountDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                                      ? TotalSalesAmountDetailScreenForBM()
                                                                                                                                      : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                                          ? TotalRecievedAmountDetailScreenForBM()
                                                                                                                                          : sidebarProvider.showHeadCashierTotalSalesScreen == true && sidebarProvider.selectedIndex == 22
                                                                                                                                              ? TotalSalesAmountForHeadCashiers()
                                                                                                                                              : sidebarProvider.showHeadCashierTotalReceivedScreen == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                  ? TotalRecievedAmountAll()
                                                                                                                                                  : sidebarProvider.showSalesByCardHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                      ? SalesByCardDetailScreenHC()
                                                                                                                                                      : sidebarProvider.showSalesByCashHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                          ? SalesByCashDetailScreenHC()
                                                                                                                                                          : sidebarProvider.showSalesByCreditDetailScreenHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                              ? SalesByCreditDetailScreenHC()
                                                                                                                                                              : sidebarProvider.showSalesByOnlineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                                  ? SalesByOnlineDetailScreenHC()
                                                                                                                                                                  : sidebarProvider.showCompanyAdjustmentDetailScreenHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                                      ? CompanyAdjustmentDetailScreenHC()
                                                                                                                                                                      : sidebarProvider.showPenaltyDetailScreenHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                                          ? PenaltyDetailScreenHC()
                                                                                                                                                                          : sidebarProvider.showSalesByOfflineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                                              ? SalesByOfflineDetailScreenHC()
                                                                                                                                                                              : sidebarProvider.showCorporateCustomersDetailScreenHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                                                  ? CorporateCustomerDetailScreenHC()
                                                                                                                                                                                  : sidebarProvider.showMaintenanceChargeDetailScreenHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                                                      ? MaintenanceChargeDetailScreenHC()
                                                                                                                                                                                      : sidebarProvider.showCouponBookSaleDetailScreenHC == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                                                          ? CouponBookSaleDetailScreenHC()
                                                                                                                                                                                          : sidebarProvider.showHeadCashierInfoScreen == true && sidebarProvider.selectedIndex == 22
                                                                                                                                                                                              ? HeadCashiersInfo()
                                                                                                                                                                                              : sidebarProvider.showPaymentHistoryScreen == true && sidebarProvider.selectedIndex == 25
                                                                                                                                                                                                  ? const PaymentHistory()
                                                                                                                                                                                                  : sidebarProvider.showCorporateCustomer2DetailScreen == true && sidebarProvider.selectedIndex == 25
                                                                                                                                                                                                      ? CorporateCustomer2DetailScreen()
                                                                                                                                                                                                      : sections[sidebarProvider.selectedIndex],
              //     Center(
              //   child: Text('Main Content'),
              // ),
            ),
          ],
        ),
      ),
    );
  }
}
