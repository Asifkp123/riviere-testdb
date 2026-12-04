import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/PriceRequest/price_request_screen_bm.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/companyAdjustmentDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/corporateCustomerDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/couponBookDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/maintananceChargeDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/penaltyDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCardDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCashDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCreditScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByOfflineCuponDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByOnlineDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/totalReceivedAmountScreenForFM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/totalSalesAmountDetailScreenForFM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/corporateCustomer/corporate_customer_detail_screen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/corporateCustomer/payment_history.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/creditsettlement_branch.dart';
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
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/profile/views/bm_profile_screen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/agentScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/dashboardScreen/dashboardScreenForCMR.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/widgets/sideBarForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/Product_wise_sales_Report.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/ReportScreen/ReportScreenBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/Route.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/homeScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Missing%20Adjustment/Missing%20Excess%20Tab.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/EnquiriesScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/RouteScreen_BM.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/Store%20Operators/Store%20Operators.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/Store%20Operators/Store%20Operators.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/branchRouteScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/currentStatusScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/inventoryReport/bm_inventory_report_screen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/newCustomer.dart';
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
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import '../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../../Finance Manager(Web)/views/DashboardScreen/widgets/statsGrids.dart';
import '../../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/corporate_customers_screen.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../Branch Controller/branchProvider.dart';
import '../../Branch Controller/creditSettlementProviderBM.dart';
import '../../Providers/branch_manager_provider.dart';
import '../sales/Provider/branchManager_sales_provider.dart';
import 'TodaySalesOverView.dart';

class DashboardScreenForBM extends StatefulWidget {
  String regionId;
  String phoneNumber;
  String regionName;
  DashboardScreenForBM({
    super.key,
    required this.regionId,
    required this.phoneNumber,
    required this.regionName,
  });
  @override
  State<DashboardScreenForBM> createState() => _DashboardScreenForBMState();
}

class _DashboardScreenForBMState extends State<DashboardScreenForBM> {
  DashboardScreenProviderForBM? _sidebarProvider;
  @override
  void initState() {
    super.initState();
    // Delay listening until provider is available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _sidebarProvider =
          Provider.of<DashboardScreenProviderForBM>(context, listen: false);
      _sidebarProvider!.addListener(_onSidebarIndexChanged);
    });
  }

  @override
  void dispose() {
    // final sidebarProvider = Provider.of<DashboardScreenProviderForBM>(context, listen: false);
    _sidebarProvider?.removeListener(_onSidebarIndexChanged);
    super.dispose();
  }

  Future<void> _onSidebarIndexChanged() async {
    if (!mounted) return;
    DashboardScreenProviderForBM sidebarProvider =
        Provider.of<DashboardScreenProviderForBM>(context, listen: false);
    BranchManagerProvider branchProvider =
        Provider.of<BranchManagerProvider>(context, listen: false);
    BranchManagerSalesProvider bmSalesProvider =
        Provider.of<BranchManagerSalesProvider>(context, listen: false);
    HeadCashierDashboardScreenProvider hcDash =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    BranchProvider branchController =
        Provider.of<BranchProvider>(context, listen: false);
    final mainProvider = Provider.of<MainProvider>(context, listen: false);
    final hc = Provider.of<HeadCashierMainProvider>(context, listen: false);
    final fmPro =
        Provider.of<FinanaceManagerMainProvider>(context, listen: false);
    // final branchController = Provider.of<BranchProvider>(context);
    int index = sidebarProvider.selectedIndex;
    print("index" + index.toString());

    switch (index) {
      case 0:
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate =
            firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
        branchProvider.fetchCurrentStockStatus(
          regionId: widget.regionId,
          regionName: widget.regionName,
        );
        branchProvider.fetchManagerSalesReport(
            widget.regionId, firstDate, endDate);
        bmSalesProvider.fetchProductSalesAmount(
            regionId: widget.regionId,
            regionName: widget.regionName,
            startDate: firstDate,
            endDate: endDate);
        bmSalesProvider.getDashBoardCountRegionWise(regionId: widget.regionId);
        break;
      case 2:
        bmSalesProvider.fetchRegionWiseAll();
        break;
      case 3:
        branchController.updateSelectedSalesIndex(0);
        bmSalesProvider.getSalesExcecutiveCount();
        bmSalesProvider.getRegionWiseExcecutives('ACTIVE');
        break;
      case 4:
        bmSalesProvider.getSalesManCount();
        branchController.updateSelectedSalesmenBmIndex(0);
        bmSalesProvider.fetchBranchWiseSalesMan('ACTIVE');
        break;
      case 5:
        bmSalesProvider.fetchRoutesByRegion();
        bmSalesProvider.getBranchAllNewCustomers('', '');
        branchController.updateSelectedDriverBmIndex(0);
        branchProvider.getDriversForBm(widget.regionId, statusType: "ACTIVE");
        break;

      case 6:
        CustomerCareWebMainProvider provider =
            Provider.of<CustomerCareWebMainProvider>(context, listen: false);
        DashboardScreenProviderForAdmin provider2 =
            Provider.of<DashboardScreenProviderForAdmin>(context,
                listen: false);

        provider2.updateCustomerTab('Active Customers');
        provider.refreshBmViewCustomers('ACTIVE');
        break;

      case 7:
        bmSalesProvider.fetchRoutesByRegion();
        bmSalesProvider.getBranchAllNewCustomers('', '');
        branchController.updateSelectedDriverBmIndex(0);
        break;

      case 9:
        branchProvider.clearDate('TICKET');
        branchProvider.fetchAllActivitiesTicketRaisedCount();
        branchProvider.fetchBranchInitalActivities('TICKET');
        break;
      case 10:
        branchProvider.clearDate('PHONEORDER');
        branchProvider.fetchAllActivitiesPhoneOrderCount();
        branchProvider.fetchBranchInitalActivities('PHONEORDER');
        break;
      case 12:
        branchProvider.clearDate('SHIFT_LOCATION');
        branchProvider.fetchAllActivitiesLocationShiftedCount();
        branchProvider.fetchBranchInitalActivities('SHIFT_LOCATION');
        break;
      case 14:
        print("entered to 14 index");

        branchProvider.refreshVacationCustomerReport(mainProvider);
        break;
      case 13:
        print(' FRUIFRFRFR  RKFRF ');
        branchProvider.clearDate('NEW CUSTOMER');
        branchProvider.fetchAllActivitiesNewCustomerCount();
        branchProvider.fetchBranchInitalActivities('NEW CUSTOMER');
        break;
      case 20:
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate =
            firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
        hcDash.updateDate(firstDate, endDate: endDate);
        print('jdddddddddddddddddddd ${widget.regionId} ');
        fmPro.fetchSalesCountAndAmountsByRegion(
            firstDate, endDate, widget.regionId);
        hcDash.fetchHeadCashierRoutesByRegionForCash(widget.regionName);
        hcDash.fetchExecutiveDetailsByRegionForCash(widget.regionName);
        hcDash.fetchSettlementCountForDateForCash(
            firstDate, endDate, widget.regionId, '');
        break;
      // case 21:
      //   DateTime day = DateTime.now();
      //   DateTime firstDate = DateTime(day.year, day.month, day.day);
      //   branchProvider.fetchHeadCashiers();
      //   branchProvider.clearSelectedCashier();
      //   // sidebarProvider.showHeadCashierInfoScreen = false;
      //   break;
      case 21:
        break;
      case 23:
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate =
            firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

        hc.fetchInitialCorporateCustomerBm(firstDate, endDate, widget.regionId);
        hc.clearFiltersForPaymentStatus();
        hc.clearSearchForCop();
        break;

      case 22:
      

        break;
      case 24:
        branchProvider.fetchCurrentStockStatus();
      case 25:
        branchProvider.fetchRoutesBm();
      case 27:
        branchProvider.fetchStoreOperators();
      case 26:
        branchProvider.getAllProductsForCurrentReport();
        branchProvider.fetchSalesExecutives();
        branchProvider.calculateTotalPages();
        branchProvider.calculateTotalPagesInventory('Inventory In');
        branchProvider.getInventoryInOutReports("Inventory In", page: 1, isInitial: true);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> sections = [
      HomeScreenForBranchManager(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      ReportScreen_BM(
        userRole: 'Branch Manager',
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      NormalAndStatic(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      SalesExecutiveToggle(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      SalesMenToggle(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      DriverToggle(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      CustomersScreenBm(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      NewCustomerScreen(
        from: 'HOME',
        regionId: widget.regionId,
        regionName: widget.regionName,
      ), //pending
      DashboardScreenForCMR(),
      TotalRaisedTickets(),
      PhoneOrders(),
      ServiceStatusTabbar(),
      LocationShiftedScreenBm(),

      /// to
      NewCustomerScreencrmBm(),
      CustomerOnVacationScreenBm(),
      SplitAccountscreencrmBm(),

      /// from
      othercallBM(), //pending
      existingcustomersBM(), //pending
      PendingTaskScreenCRMBM(),
      AgentScreen(),
      StatsGrid(
        fromWhere: "BM",
        selectedDate: DateTime.now(),
        selectedRegionId: widget.regionId,
        selectedRegionName:widget.regionName,
      ),
      // DashboardScreenForAccInBM(),
      // HeadCashierScreenBM(),
      SettlementreportBranch(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),

      /// settlement report
      // CreditSettlementScreen(fromWhere: "HOME",regionid: widget.regionId,),
      CreditsettlementBranch(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      CorporateCustomersScreenBm(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      CurrentStatusScreenBm(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ), //25
      BranchRouteScreenBm(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      BMInventoryReportScreen(
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),
      // StoreOperatorsScreenBranch(), //27
      const SizedBox(), //27
      PriceRequestScreenBM( //28
        regionId: widget.regionId,
        regionName: widget.regionName,
      ),

      // AddBuildingScreen(),
      // AddRoutesScreen(),
      // AddRegionScreen(),
    ];
    final sidebarProvider = Provider.of<DashboardScreenProviderForBM>(context);
    CustomerCareWebMainProvider custPro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    Widget getMainContent() {
      switch (sidebarProvider.selectedIndex) {
        case 0:
          if (sidebarProvider.showPhoneOrder == true) return PhoneOrders();
          if (sidebarProvider.showTodaysSalesOverview == true)
            return SalesOverviewBM(
              addedRegion: sidebarProvider.regionId ?? '',
            );
          if (sidebarProvider.showTotalRaisedTickets == true)
            return TotalRaisedTickets();
          if (sidebarProvider.showProductWiseSalesReport == true)
            return ProductWiseSalesReport(
              regionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionName: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName!
                  : widget.regionName,
              from: sidebarProvider.fromProduct ?? "",
              routeId: sidebarProvider.selectedRouteId ?? '',
              routeNumber: sidebarProvider.selectedRouteNumber ?? '',
            );
          if (sidebarProvider.showNewCustomer == true)
            return NewCustomer(
              userRole: 'Branch Manager',
              branchRegion: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName
                  : widget.regionName,
              branchRegionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId
                  : widget.regionId,
            );
          if (sidebarProvider.showRouteDetail == true) return RoutePage();
          if (sidebarProvider.showServiceAgreement == true)
            return ServiceAgreementTabBar(
              userPhone: widget.phoneNumber,
              userRegionId: widget.regionId,
              regionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionName: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName
                  : widget.regionName,
              routeNumber: sidebarProvider.selectedRouteNumber ?? '',
              from: sidebarProvider.fromServi ?? '',
            );
          if (sidebarProvider.showMissingAdjustment == true)
            return MissingAdjustmentAndExcessTabBar(
              routeId: sidebarProvider.selectedRouteId ?? '',
              regionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionName: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName
                  : widget.regionName,
              from: sidebarProvider.fromShortage ?? '',
            );
          if (sidebarProvider.newEnqu == true)
            return NewEnqueryScrennBM(
              addedRegion: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionName: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName
                  : widget.regionName,
            );
          return sections[0];
        case 2:
          if (sidebarProvider.showDriverActive == true)
            return DriverViewActive();
          if (sidebarProvider.showSalesmanActive == true)
            return SalesMenviewActive();
          if (sidebarProvider.showSalesExecutiveActive == true)
            return SalesExecutiveviewActive();
          if (sidebarProvider.showProductWiseSalesReport == true)
            return ProductWiseSalesReport(
              regionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionName: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName!
                  : widget.regionName,
              from: sidebarProvider.fromProduct ?? "",
              routeId: sidebarProvider.selectedRouteId ?? '',
              routeNumber: sidebarProvider.selectedRouteNumber ?? '',
            );
          if (sidebarProvider.showNewCustomer == true)
            return NewCustomer(
              userRole: 'Branch Manager',
              branchRegion: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName
                  : widget.regionName,
              branchRegionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId
                  : widget.regionId,
            );

          if (sidebarProvider.showServiceAgreement == true)
            return ServiceAgreementTabBar(
              userPhone: widget.phoneNumber,
              userRegionId: widget.regionId,
              regionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionName: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName
                  : widget.regionName,
              routeNumber: sidebarProvider.selectedRouteNumber ?? "",
              from: sidebarProvider.fromServi ?? '',
            );
          if (sidebarProvider.showMissingAdjustment == true)
            return MissingAdjustmentAndExcessTabBar(
              routeId: sidebarProvider.selectedRouteId ?? '',
              regionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionName: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName
                  : widget.regionName,
              from: sidebarProvider.fromShortage ?? '',
            );
          if (sidebarProvider.newEnqu == true)
            return NewEnqueryScrennBM(
              addedRegion: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionId: (sidebarProvider.selectedRegionId != null &&
                      sidebarProvider.selectedRegionId!.isNotEmpty)
                  ? sidebarProvider.selectedRegionId!
                  : widget.regionId,
              regionName: (sidebarProvider.selectedRegionName != null &&
                      sidebarProvider.selectedRegionName!.isNotEmpty)
                  ? sidebarProvider.selectedRegionName
                  : widget.regionName,
            );

          if (sidebarProvider.showBuildSettingsScreen == true)
            return BuildSettingsScreenGM();
          if (sidebarProvider.showAddSalesExecutiveScreen == true)
            return AddSalesExecutiveScreen();
          if (sidebarProvider.showAddDriverScreen == true)
            return AddDriverScreen();
          if (sidebarProvider.showAddSalesManScreen == true)
            return AddSalesmanScreenGM();

          if (sidebarProvider.showRouteDetailForSales == true)
            return RouteDetailScreenForBM(
              routeId: sidebarProvider.selectedRouteId,
              regionId: widget.regionId,
              routeNumber: sidebarProvider.selectedRouteNumber.toString(),
              regionName: sidebarProvider.selectedRegionName.toString(),
            );
          return sections[2];
        case 3:
          if (sidebarProvider.showSalesExecutiveActive == true)
            return SalesExecutiveviewActive(
              from: '',
            );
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
        // case 21:
        //   if (sidebarProvider.showHeadCashierTotalSalesScreen == true)
        //     return TotalSalesAmountForHeadCashiers();
        //   if (sidebarProvider.showHeadCashierTotalReceivedScreen == true)
        //     return TotalRecievedAmountAll();
        //   if (sidebarProvider.showSalesByCardHC == true)
        //     return SalesByCardDetailScreenHC();
        //   if (sidebarProvider.showSalesByCashHC == true)
        //     return SalesByCashDetailScreenHC();
        //   if (sidebarProvider.showSalesByCreditDetailScreenHC == true)
        //     return SalesByCreditDetailScreenHC();
        //   if (sidebarProvider.showSalesByOnlineCouponDetailScreenHC == true)
        //     return SalesByOnlineDetailScreenHC();
        //   if (sidebarProvider.showCompanyAdjustmentDetailScreenHC == true)
        //     return CompanyAdjustmentDetailScreenHC();
        //   if (sidebarProvider.showPenaltyDetailScreenHC == true)
        //     return PenaltyDetailScreenHC();
        //   if (sidebarProvider.showSalesByOfflineCouponDetailScreenHC == true)
        //     return SalesByOfflineDetailScreenHC();
        //   if (sidebarProvider.showCorporateCustomersDetailScreenHC == true)
        //     return CorporateCustomerDetailScreenHC();
        //   if (sidebarProvider.showMaintenanceChargeDetailScreenHC == true)
        //     return MaintenanceChargeDetailScreenHC();
        //   if (sidebarProvider.showCouponBookSaleDetailScreenHC == true)
        //     return CouponBookSaleDetailScreenHC();
        //   if (sidebarProvider.showHeadCashierInfoScreen == true)
        //     return HeadCashiersInfo(staff: sidebarProvider.selectedStaff!);
        //   return sections[21];
        case 23:
          if (sidebarProvider.showPaymentHistoryScreen == true)
            return const PaymentHistory();
          if (sidebarProvider.showCorporateCustomer2DetailScreen == true)
            return CorporateCustomer2DetailScreen();
          return sections[23];
        case 24:
          if (sidebarProvider.showRouteWiseStorageStatus == true)
            return CurrentStatusScreenBm(
              from: "route",
              regionId: widget.regionId,
              regionName: widget.regionName,
            );
          return sections[24];

        case 28:
          return PriceRequestScreenBM(
            regionId: widget.regionId,
            regionName: widget.regionName,
          );
        case 30:
          return const BMProfileScreen();
        // if (sidebarProvider.showSalesExecutiveCurrentStatus == true)
        //   return CurrentStatusScreenBm(from: "route",);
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
