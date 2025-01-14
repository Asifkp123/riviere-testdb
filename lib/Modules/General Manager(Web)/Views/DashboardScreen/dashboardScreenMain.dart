import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/dashboardTabScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/companyAdjustmentDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/corporateCustomerDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/couponBookDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/dashboardSection.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/maintananceChargeDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/penaltyDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/salesByCardDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/salesByCashDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/salesByCreditScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/salesByOfflineCuponDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/salesByOnlineDetailScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/totalReceivedAmountScreenForFM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/totalSalesAmountDetailScreenForFM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/corpcust_general.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/creditsettle_general.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/headCashiers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/head_cashiers_info.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/total_recieved_amount_all.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/total_sales_amount_for_head_cashiers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/companyAdjustmentDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/corporateCustomerDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/couponBookDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/maintananceChargeDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/penaltyDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/salesByCardDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/salesByCashDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/salesByCreditScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/salesByOfflineCuponDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/head_cashiers/widgets/salesByOnlineDetailScreenHC.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/settlementrep_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/AgentScreen%20GM/AgentMainScreen_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/DashBorardScreen_For_Crm_GM/View/DashBoard/dashboardScreen_CRMGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/Service_Status_Tabbar.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/view/serviceReportScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/customerOnVacationCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/locationShiftedScreenCRM_BM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/newCustomerScreenCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/phoneOrderScreenCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/splitAccountScreenCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/ticketsRaisedScreenCRM_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/DashboardScreen/widgets/sideBarForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/HomeScreen/dashboardScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/HomeScreen/serviceAgreement/serviceAgreementForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/MissingAdjustment/missingAdjustmentTabbar.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/productWiseSalesReport.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/routeScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ExistingCustomersGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/NewCustomers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/PendingTask.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ReportScreen/ReportScreenGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/othercallGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Customer/CustomerToggle.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Driver%20GM/Driver%20Toggle%20GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Driver%20GM/DriverViewActive_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Driver%20GM/DriverViewLeave_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Driver%20GM/DriverViewVacation_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/New%20Customer/NewCustomerScreen_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Route/addDriverScreenGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Route/addSalesExecutiveScreenGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Route/addSalesmanScreenGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Route/buildSettingsScreenGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Route/routeDetailScreenForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Sales%20Exicutive%20GM/Sales%20Executive%20Toggle%20GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Sales%20Exicutive%20GM/salesExecutive_View_Active_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Sales%20Exicutive%20GM/salesExecutive_View_Leave_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Sales%20Exicutive%20GM/salesExecutive_View_Vacation_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Sales%20Main/normalAndStaticToggle.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesMen%20GM/SalesMen%20Toggle%20GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesMen%20GM/SalesMenViewActive_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesMen%20GM/SalesMenViewLeave_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesMen%20GM/SalesMenViewVacation_GM.dart';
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
    NormalAndStaticScreenGM(),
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
    const DashboardScreenForAccInGM(),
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
                  ? PhoneOrderScreenCRMGM()
                  : sidebarProvider.showTotalRaisedTickets == true &&
                          sidebarProvider.selectedIndex == 0
                      ? TicketsRaisedScreenCRMGM()
                      // : sidebarProvider.showPhoneOrder == true &&
                      //         sidebarProvider.selectedIndex == 0
                      //     ? TotalSalesAmountDetailScreenForBM()
                      //     : sidebarProvider.showTotalSalesAmountDetailScreen == true &&
                      //             sidebarProvider.selectedIndex == 0
                      //         ? TotalSalesAmountDetailScreenForBM()
                      //         : sidebarProvider.showTotalReceivedDetailScreen == true &&
                      //                 sidebarProvider.selectedIndex == 0
                      //             ? TotalRecievedAmountDetailScreenForBM()
                      : sidebarProvider.showProductWiseSalesReport == true &&
                              sidebarProvider.selectedIndex == 0
                          ? const ProductWiseSalesReportGM()
                          : sidebarProvider.showNewCustomer == true &&
                                  sidebarProvider.selectedIndex == 0
                              ? NewCustomersGM()
                              : sidebarProvider.showRouteDetail == true &&
                                      sidebarProvider.selectedIndex == 0
                                  ? RouteScreenGM()
                                  : sidebarProvider.showServiceAgreement == true &&
                                          sidebarProvider.selectedIndex == 0
                                      ? ServiceAgreementForGM()
                                      : sidebarProvider.showMissingAdjustment ==
                                                  true &&
                                              sidebarProvider.selectedIndex == 0
                                          ? MissingAdjustmentTabbar()
                                          : sidebarProvider.showRouteDetail == true &&
                                                  sidebarProvider.selectedIndex ==
                                                      0
                                              ? RouteScreenGM()
                                              : sidebarProvider.showBuildSettingsScreen ==
                                                          true &&
                                                      sidebarProvider.selectedIndex ==
                                                          2
                                                  ? BuildSettingsScreenGM()
                                                  : sidebarProvider.showAddSalesExecutiveScreen ==
                                                              true &&
                                                          sidebarProvider.selectedIndex ==
                                                              2
                                                      ? AddSalesExecutiveScreen()
                                                      : sidebarProvider.showAddDriverScreen ==
                                                                  true &&
                                                              sidebarProvider
                                                                      .selectedIndex ==
                                                                  2
                                                          ? AddDriverScreen()
                                                          : sidebarProvider.showAddSalesManScreen ==
                                                                      true &&
                                                                  sidebarProvider.selectedIndex == 2
                                                              ? AddSalesmanScreenGM()
                                                              : sidebarProvider.showRouteDetailForSales == true && sidebarProvider.selectedIndex == 2
                                                                  ? RouteDetailScreenForGM()
                                                                  : sidebarProvider.showTotalRaisedTicketsCRM == true && sidebarProvider.selectedIndex == 8
                                                                      ? TicketsRaisedScreenCRMGM()
                                                                      : sidebarProvider.showAgentScreen == true && sidebarProvider.selectedIndex == 8
                                                                          ? AgentMainScreen_GM()
                                                                          : sidebarProvider.showPhoneOrderCMR == true && sidebarProvider.selectedIndex == 8
                                                                              ? PhoneOrderScreenCRMGM()
                                                                              : sidebarProvider.showLocationShifted == true && sidebarProvider.selectedIndex == 8
                                                                                  ? LocationShiftedScreenCRMGM()
                                                                                  : sidebarProvider.showPendingTask == true && sidebarProvider.selectedIndex == 8
                                                                                      ? pensingTaskGM()
                                                                                      : sidebarProvider.showNewCustomerCMR == true && sidebarProvider.selectedIndex == 8
                                                                                          ? NewCustomerScreenCRMGM()
                                                                                          : sidebarProvider.showOtherCall == true && sidebarProvider.selectedIndex == 8
                                                                                              ? othercallGM()
                                                                                              : sidebarProvider.showCustomerOnvacation == true && sidebarProvider.selectedIndex == 8
                                                                                                  ? CustomerOnVacationScreenCRMGM()
                                                                                                  : sidebarProvider.showExistingCustomer == true && sidebarProvider.selectedIndex == 8
                                                                                                      ? existingcustomersGM()
                                                                                                      : sidebarProvider.showSplitAccount == true && sidebarProvider.selectedIndex == 8
                                                                                                          ? SplitAccountScreenCRMGM()
                                                                                                          : sidebarProvider.showSalesExecutiveActive == true && sidebarProvider.selectedIndex == 3
                                                                                                              ? SalesExecutiveviewActiveView_GM()
                                                                                                              : sidebarProvider.showSalesExecutiveVacation == true && sidebarProvider.selectedIndex == 3
                                                                                                                  ? SalesExecutiveviewVacation_GM()
                                                                                                                  : sidebarProvider.showSalesExecutiveLeave == true && sidebarProvider.selectedIndex == 3
                                                                                                                      ? SalesExecutiveviewLeave_GM()
                                                                                                                      : sidebarProvider.showSalesmanActive == true && sidebarProvider.selectedIndex == 4
                                                                                                                          ? SalesMenActiveView_GM()
                                                                                                                          : sidebarProvider.showSalesmanVacation == true && sidebarProvider.selectedIndex == 4
                                                                                                                              ? SalesMenVacationView_GM()
                                                                                                                              : sidebarProvider.showSalesmanLeave == true && sidebarProvider.selectedIndex == 4
                                                                                                                                  ? SalesMenLeaveView_GM()
                                                                                                                                  : sidebarProvider.showDriverActive == true && sidebarProvider.selectedIndex == 5
                                                                                                                                      ? DriverActiveView_GM()
                                                                                                                                      : sidebarProvider.showDriverVacation == true && sidebarProvider.selectedIndex == 5
                                                                                                                                          ? DriverVacationView_GM()
                                                                                                                                          : sidebarProvider.showDriverLeave == true && sidebarProvider.selectedIndex == 5
                                                                                                                                              ? DriverLeaveView_GM()
                                                                                                                                              : sidebarProvider.showReportScreen == true && sidebarProvider.selectedIndex == 11
                                                                                                                                                  ? ServiceReportScreenCRMGM()
                                                                                                                                                                                          : sidebarProvider.showSalesByCard == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                              ? SalesByCardDetailScreenGM()
                                                                                                                                                                                              : sidebarProvider.showSalesByCash == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                  ? SalesByCashDetailScreenGM()
                                                                                                                                                                                                  : sidebarProvider.showSalesByCreditDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                      ? SalesByCreditDetailScreenGM()
                                                                                                                                                                                                      : sidebarProvider.showSalesByOnlineCouponDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                          ? SalesByOnlineDetailScreenGM()
                                                                                                                                                                                                          : sidebarProvider.showCompanyAdjustmentDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                              ? CompanyAdjustmentDetailScreenGM()
                                                                                                                                                                                                              : sidebarProvider.showPenaltyDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                                  ? PenaltyDetailScreenGM()
                                                                                                                                                                                                                  : sidebarProvider.showSalesByOfflineCouponDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                                      ? SalesByOfflineDetailScreenGM()
                                                                                                                                                                                                                      : sidebarProvider.showCorporateCustomersDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                                          ? CorporateCustomerDetailScreenGM()
                                                                                                                                                                                                                          : sidebarProvider.showMaintenanceChargeDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                                              ? MaintenanceChargeDetailScreenGM()
                                                                                                                                                                                                                              : sidebarProvider.showCouponBookSaleDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                                                  ? CouponBookSaleDetailScreenGM()
                                                                                                                                                                                                                                  : sidebarProvider.showTotalSalesAmountDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                                                      ? TotalSalesAmountDetailScreenForGM()
                                                                                                                                                                                                                                      : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 20
                                                                                                                                                                                                                                          ? TotalRecievedAmountDetailScreenForGM()
                                                                                                                                                                                                                                          : sidebarProvider.showHeadCashierTotalSalesScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                              ? TotalSalesAmountForHeadCashiers()
                                                                                                                                                                                                                                              : sidebarProvider.showHeadCashierTotalReceivedScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                  ? TotalRecievedAmountAll()
                                                                                                                                                                                                                                                  : sidebarProvider.showSalesByCardHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                      ? SalesByCardDetailScreenHC()
                                                                                                                                                                                                                                                      : sidebarProvider.showSalesByCashHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                          ? SalesByCashDetailScreenHC()
                                                                                                                                                                                                                                                          : sidebarProvider.showSalesByCreditDetailScreenHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                              ? SalesByCreditDetailScreenHC()
                                                                                                                                                                                                                                                              : sidebarProvider.showSalesByOnlineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                                  ? SalesByOnlineDetailScreenHC()
                                                                                                                                                                                                                                                                  : sidebarProvider.showCompanyAdjustmentDetailScreenHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                                      ? CompanyAdjustmentDetailScreenHC()
                                                                                                                                                                                                                                                                      : sidebarProvider.showPenaltyDetailScreenHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                                          ? PenaltyDetailScreenHC()
                                                                                                                                                                                                                                                                          : sidebarProvider.showSalesByOfflineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                                              ? SalesByOfflineDetailScreenHC()
                                                                                                                                                                                                                                                                              : sidebarProvider.showCorporateCustomersDetailScreenHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                                                  ? CorporateCustomerDetailScreenHC()
                                                                                                                                                                                                                                                                                  : sidebarProvider.showMaintenanceChargeDetailScreenHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                                                      ? MaintenanceChargeDetailScreenHC()
                                                                                                                                                                                                                                                                                      : sidebarProvider.showCouponBookSaleDetailScreenHC == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                                                          ? CouponBookSaleDetailScreenHC()
                                                                                                                                                                                                                                                                                          : sidebarProvider.showHeadCashierInfoScreen == true && sidebarProvider.selectedIndex == 21
                                                                                                                                                                                                                                                                                              ? HeadCashiersInfo()
                                                                                                                                                                                                                                                                                              // : sidebarProvider.showPaymentHistoryScreen == true && sidebarProvider.selectedIndex == 25
                                                                                                                                                                                                                                                                                              //     ? const PaymentHistory()
                                                                                                                                                                                                                                                                                              //     : sidebarProvider.showCorporateCustomer2DetailScreen == true && sidebarProvider.selectedIndex == 25
                                                                                                                                                                                                                                                                                              //         ? CorporateCustomer2DetailScreen()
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

