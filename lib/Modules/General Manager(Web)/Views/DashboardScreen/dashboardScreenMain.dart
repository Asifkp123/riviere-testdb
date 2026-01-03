import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/addRegionScreen/addRegionScreen.dart';

import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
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
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/payhist_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/settlementrep_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/techinnovationgen.dart';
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
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/HomeScreen/dashboardScreenGM.dart';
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
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/routescreenview_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/routestore_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/storeOperatorScreen_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storecurrentstatus_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/addBuildingScreen/addBuildingScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/addRoutesScreen/addRoutesScreen.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../Branch Manager (web)/views/HomeScreen/ReportScreen/ReportScreenBM.dart';
import '../../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';

class DashboardScreenForGM extends StatefulWidget {
  const DashboardScreenForGM({super.key});

  @override
  State<DashboardScreenForGM> createState() => _DashboardScreenForGMState();
}

class _DashboardScreenForGMState extends State<DashboardScreenForGM> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final sidebarProvider =
      Provider.of<DashboardScreenProviderForGM>(context, listen: false);

      sidebarProvider.addListener(_onSidebarIndexChangedGM);
    });
  }
  @override
  void dispose() {
    final sidebarProvider =
    Provider.of<DashboardScreenProviderForGM>(context, listen: false);
    sidebarProvider.removeListener(_onSidebarIndexChangedGM);
    super.dispose();
  }
  Future<void> _onSidebarIndexChangedGM() async {
    final sidebarProvider = Provider.of<DashboardScreenProviderForGM>(context, listen: false);
    final bmpsalero = Provider.of<BranchManagerSalesProvider>(context, listen: false);
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final custpro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    int index = sidebarProvider.selectedIndex;

    print("GM INDEX CLICKED : $index");

    switch (index) {

      case 0:
        bmpsalero.getDashBoardCountGM();
        break;

      case 1:
        adminPro.fetchRegionsFromFirestore();
        // custpro.getCoupenProducts();
        // adminPro.fetchStaffTypes();
        // adminPro.getAllProducts();
        // adminPro.fetchAllRegions();
        // adminPro.getRegionsForAdmin();
        // adminPro.getCustomerType();
        // adminPro.getProductCategories();
        // adminPro.getProductsPriceByCategory();
        // adminPro.getComplaintCategory();
        // adminPro.getAllOffers();
        // adminPro.getJobRollForAdmin();
        // adminPro.fetchRegions();
        // adminPro.getRouteDetails();
        // adminPro.getRegionsForAddRoute();
        // adminPro.getLocations();
        // adminPro.getSuppliers();
        // adminPro.getBuildings();
        // adminPro.getCustomerTypes();
        // adminPro.fetchJobRoles();
        // adminPro.getRegion();
        // adminPro.fetchAllPendingFOCForAdmin();
        // adminPro.fetchAllApprovedFOCForAdmin();
        // adminPro.fetchAndAddSalesExecutiveNames();
        // adminPro.fetchAndAddSalesExecutiveAndSalesmanNames();
        // adminPro.fetchAndAddSalesManNames();
        break;

      case 2:
      // ⚙ Normal & Static Screen
        print("➡ GM Normal & Static Screen Opened");
        break;

      case 3:
      // 👔 Sales Executive Toggle
        print("➡ GM Sales Executive Toggle Screen Opened");
        break;

      case 4:
      // 🧑‍🤝‍🧑 Salesmen Toggle
        print("➡ GM Salesmen Toggle Screen Opened");
        break;

      case 5:
      // 🚚 Driver Toggle
        print("➡ GM Driver Toggle Screen Opened");
        break;

      case 6:
      // 👥 Customers Toggle
        print("➡ GM Customers Toggle Screen Opened");
        break;

      case 7:
      // 🆕 New Customer Pending Screen
        print("➡ GM New Customer Screen (Pending) Opened");
        break;

      case 8:
      // 🎧 CRM Dashboard
        print("➡ GM CRM Dashboard Screen Opened");
        break;

      case 9:
      // 🎫 Tickets Raised
        print("➡ GM Tickets Raised Screen Opened");
        break;

      case 10:
      // ☎ Phone Order Screen
        print("➡ GM Phone Order Screen Opened");
        break;

      case 11:
      // 📄 Service Status Tabbar
        print("➡ GM Service Status Tab Bar Screen Opened");
        break;

      case 12:
      // 📍 Location Shifted Screen
        print("➡ GM Location Shifted Screen Opened");
        break;

      case 13:
      // 🆕 New Customer CRM
        print("➡ GM New Customer CRM Screen Opened");
        break;

      case 14:
      // 🏖 Customer on Vacation
        print("➡ GM Customer On Vacation Screen Opened");
        break;

      case 15:
      // ✂ Split Account
        print("➡ GM Split Account Screen Opened");
        break;

      case 16:
      // 📞 Other Call CRM
        print("➡ GM Other Calls Screen Opened");
        break;

      case 17:
      // 👨‍👩‍👧 Existing Customers
        print("➡ GM Existing Customers Screen Opened");
        break;

      case 18:
      // 📝 Pending Task
        print("➡ GM Pending Task Screen Opened");
        break;

      case 19:
      // 🧑‍💼 Agent Main
        print("➡ GM Agent Main Screen Opened");
        break;

      case 20:
      // 🧾 Accounts Dashboard
        print("➡ GM Accounts Dashboard Screen Opened");
        break;

      case 21:
      // 💰 Head Cashiers Home
        print("➡ GM Head Cashier Home Screen Opened");
        break;

      case 22:
      // 🧮 Settlement Report
        print("➡ GM Settlement Report Screen Opened");
        break;

      case 23:
      // 💳 Credit Settlement
        print("➡ GM Credit Settlement Screen Opened");
        break;

      case 24:
      // 🏦 Corporate Customer General
        print("➡ GM Corporate Customer Screen Opened");
        break;

      case 25:
      // 🏬 Store Current Status
        print("➡ GM Store Current Status Screen Opened");
        break;

      case 26:
      // 🚚 Route Store
        print("➡ GM Route Store Screen Opened");
        break;

      case 27:
      // 📦 Inventory Report
        print("➡ GM Inventory Report Screen Opened");
        break;

      case 28:
      // 🧑‍🔧 Store Operator Screen
        print("➡ GM Store Operator Screen Opened");
        break;

      case 29:
      // 🏢 Add Building Screen
        print("➡ GM Add Building Screen Opened");
        break;

      case 30:
      // 🛣 Add Routes Screen
        print("➡ GM Add Routes Screen Opened");
        break;

      case 31:
      // 🌍 Add Region Screen
        print("➡ GM Add Region Screen Opened");
        break;

      default:
        print("➡ GM Unknown Index");
        break;
    }
  }


  final List<Widget> sections = [
    DashboardScreen_GM(),
    ReportScreen_BM(),
    NormalAndStaticScreenGM(),
    SalesExecutiveToggleGm(),
    SalesMenToggleGm(),
    DriverToggleGm(),
    CustomersToggle_GM(),
    NewCustomerScreen_Gm(),
    DashboardScreen_CRMGM(),
    TicketsRaisedScreenCRMGM(),
    PhoneOrderScreenCRMGM(),
    ServiceStatusTabbarGM(userPhone: "999999"),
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
    AddBuildingScreen(),
    AddRoutesScreen(),
    AddRegionScreen(addedBy: ''),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForGM>(context);

    Widget getMainContent() {
      switch (sidebarProvider.selectedIndex) {

      /// 🔥 YOUR FULL EXISTING SWITCH BLOCK
      /// 👉 I DID NOT CHANGE ANYTHING BELOW

        case 0:
          if (sidebarProvider.showPhoneOrder == true)
            return PhoneOrderScreenCRMGM();
          if (sidebarProvider.showTotalRaisedTickets == true)
            return TicketsRaisedScreenCRMGM();
          if (sidebarProvider.showProductWiseSalesReport == true)
            return const ProductWiseSalesReportGM();
          if (sidebarProvider.showNewCustomer == true)
            return NewCustomersGM();
          if (sidebarProvider.showRouteDetail == true)
            return RouteScreenGM();
          if (sidebarProvider.showServiceAgreement == true)
            return ServiceAgreementForGM();
          if (sidebarProvider.showMissingAdjustment == true)
            return MissingAdjustmentTabbar();
          return sections[0];

        case 2:
          if (sidebarProvider.showProductWiseSalesReport == true)
            return const ProductWiseSalesReportGM();
          if (sidebarProvider.showNewCustomer == true)
            return NewCustomersGM();
          if (sidebarProvider.showServiceAgreement == true)
            return ServiceAgreementForGM();
          if (sidebarProvider.showMissingAdjustment == true)
            return MissingAdjustmentTabbar();
          if (sidebarProvider.showBuildSettingsScreen == true)
            return BuildSettingsScreenGM();
          if (sidebarProvider.showAddSalesExecutiveScreen == true)
            return AddSalesExecutiveScreen();
          if (sidebarProvider.showAddDriverScreen == true)
            return AddDriverScreen();
          if (sidebarProvider.showAddSalesManScreen == true)
            return AddSalesmanScreenGM();
          if (sidebarProvider.showRouteDetailForSales == true)
            return RouteDetailScreenForGM();
          return sections[2];

        case 3:
          if (sidebarProvider.showSalesExecutiveActive == true)
            return SalesExecutiveviewActiveView_GM();
          if (sidebarProvider.showSalesExecutiveVacation == true)
            return SalesExecutiveviewVacation_GM();
          if (sidebarProvider.showSalesExecutiveLeave == true)
            return SalesExecutiveviewLeave_GM();
          return sections[3];

        case 4:
          if (sidebarProvider.showSalesmanActive == true)
            return SalesMenActiveView_GM();
          if (sidebarProvider.showSalesmanVacation == true)
            return SalesMenVacationView_GM();
          if (sidebarProvider.showSalesmanLeave == true)
            return SalesMenLeaveView_GM();
          return sections[4];

        case 5:
          if (sidebarProvider.showDriverActive == true)
            return DriverActiveView_GM();
          if (sidebarProvider.showDriverVacation == true)
            return DriverVacationView_GM();
          if (sidebarProvider.showDriverLeave == true)
            return DriverLeaveView_GM();
          return sections[5];

        case 8:
          if (sidebarProvider.showTotalRaisedTicketsCRM == true)
            return TicketsRaisedScreenCRMGM();
          if (sidebarProvider.showAgentScreen == true)
            return AgentMainScreen_GM();
          if (sidebarProvider.showPhoneOrderCMR == true)
            return PhoneOrderScreenCRMGM();
          if (sidebarProvider.showLocationShifted == true)
            return LocationShiftedScreenCRMGM();
          if (sidebarProvider.showPendingTask == true)
            return pensingTaskGM();
          if (sidebarProvider.showNewCustomerCMR == true)
            return NewCustomerScreenCRMGM();
          if (sidebarProvider.showOtherCall == true)
            return othercallGM();
          if (sidebarProvider.showCustomerOnvacation == true)
            return CustomerOnVacationScreenCRMGM();
          if (sidebarProvider.showExistingCustomer == true)
            return existingcustomersGM();
          if (sidebarProvider.showSplitAccount == true)
            return SplitAccountScreenCRMGM();
          return sections[8];

        case 11:
          if (sidebarProvider.showReportScreen == true)
            return ServiceReportScreenCRMGM();
          return sections[11];

        case 20:
          if (sidebarProvider.showSalesByCard == true)
            return SalesByCardDetailScreenGM();
          if (sidebarProvider.showSalesByCash == true)
            return SalesByCashDetailScreenGM();
          if (sidebarProvider.showSalesByCreditDetailScreen == true)
            return SalesByCreditDetailScreenGM();
          if (sidebarProvider.showSalesByOnlineCouponDetailScreen == true)
            return SalesByOnlineDetailScreenGM();
          if (sidebarProvider.showCompanyAdjustmentDetailScreen == true)
            return CompanyAdjustmentDetailScreenGM();
          if (sidebarProvider.showPenaltyDetailScreen == true)
            return PenaltyDetailScreenGM();
          if (sidebarProvider.showSalesByOfflineCouponDetailScreen == true)
            return SalesByOfflineDetailScreenGM();
          if (sidebarProvider.showCorporateCustomersDetailScreen == true)
            return CorporateCustomerDetailScreenGM();
          if (sidebarProvider.showMaintenanceChargeDetailScreen == true)
            return MaintenanceChargeDetailScreenGM();
          if (sidebarProvider.showCouponBookSaleDetailScreen == true)
            return CouponBookSaleDetailScreenGM();
          if (sidebarProvider.showTotalSalesAmountDetailScreen == true)
            return TotalSalesAmountDetailScreenForGM();
          if (sidebarProvider.showTotalReceivedDetailScreen == true)
            return TotalRecievedAmountDetailScreenForGM();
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
            return const PayhistGen();
          if (sidebarProvider.showCorporateCustomer2DetailScreen == true)
            return Techinnovationgen();
          return sections[24];

        case 26:
          if (sidebarProvider.showRouteWiseStorageStatus == true)
            return RoutescreenviewGen();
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
            SidebarForGM(),
            sizedBoxWT10,
            Expanded(child: getMainContent()),
          ],
        ),
      ),
    );
  }
}
