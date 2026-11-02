import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/addRegionScreen/addRegionScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/PriceRequest/price_request_screen_gm.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/branchRouteScreen_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driver%20Toggle.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/New%20Customers/newCustomerScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/normalAndStaticToggle.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20Executive%20Toggle.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/dashboardSection.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statsGrids.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/finance_routes.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/finance_settlement_report.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/profile/controller/gm_profile_provider.dart';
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
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/Product_wise_sales_Report.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Missing%20Adjustment/Missing%20Excess%20Tab.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/routeScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ExistingCustomersGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/NewCustomers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/PendingTask.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ReportScreen/ReportScreenGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/othercallGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/EnquiriesScreen_GM.dart';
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
import 'package:riviere/Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'package:riviere/Modules/store manager (Web)/views/Inventory Report/inventory_report_for_smweb.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/storeOperatorScreen_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storecurrentstatus_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/addBuildingScreen/addBuildingScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/addRoutesScreen/addRoutesScreen.dart';

import 'package:riviere/Modules/General%20Manager(Web)/Views/profile/views/gm_profile_screen.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import '../../../Branch Manager (web)/Branch Controller/branchProvider.dart';
import '../../../Branch Manager (web)/views/HomeScreen/ReportScreen/ReportScreenBM.dart';
import '../../../Branch Manager (web)/views/Store/Store Operators/Store Operators.dart';
import '../../../Branch Manager (web)/views/Store/currentStatusScreen_BM.dart';
import '../../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../../Branch Manager (web)/views/sales/Sales Men/sales Men Toggle.dart';
import '../../../Branch Manager (web)/views/sales/customers/customersScreen_BM.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../../Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import '../../../Finance Manager(Web)/views/Corporate Customers/views/corporate_customers_screen.dart';
import '../../../Finance Manager(Web)/views/credit_settlement.dart';
import '../../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';

class DashboardScreenForGM extends StatefulWidget {
  const DashboardScreenForGM({super.key});

  @override
  State<DashboardScreenForGM> createState() => _DashboardScreenForGMState();
}

class _DashboardScreenForGMState extends State<DashboardScreenForGM> {
  DashboardScreenProviderForGM? _sidebarProvider;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _sidebarProvider =
          Provider.of<DashboardScreenProviderForGM>(context, listen: false);

      _sidebarProvider!.addListener(_onSidebarIndexChangedGM);
    });
  }

  @override
  void dispose() {
    _sidebarProvider?.removeListener(_onSidebarIndexChangedGM);
    super.dispose();
  }

  Future<void> _onSidebarIndexChangedGM() async {
    if (!mounted) return;
    if (_isProcessing) {
      print("⏭Already processing, skipping duplicate listener call");
      return;
    }

    _isProcessing = true;

    try {
      final sidebarProvider =
          Provider.of<DashboardScreenProviderForGM>(context, listen: false);
      final financeProvider =
          Provider.of<FinanaceManagerMainProvider>(context, listen: false);
      final financeProviderM =
          Provider.of<FinanceManagerProvider>(context, listen: false);
      final bmpsalero =
          Provider.of<BranchManagerSalesProvider>(context, listen: false);
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      final custpro =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      HeadCashierDashboardScreenProvider hcDash =
          Provider.of<HeadCashierDashboardScreenProvider>(context,
              listen: false);
      BranchManagerProvider branchProvider =
          Provider.of<BranchManagerProvider>(context, listen: false);
      BranchProvider branchController =
          Provider.of<BranchProvider>(context, listen: false);
      CustomerCareWebMainProvider provider =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      DashboardScreenProviderForAdmin provider2 =
          Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
      final mainpro = Provider.of<MainProvider>(context, listen: false);
      int index = sidebarProvider.selectedIndex;

      print("GM INDEX CLICKED : $index");

      switch (index) {
        case 0:
          DateTime day = DateTime.now();
          DateTime firstDate = DateTime(day.year, day.month, day.day);
          DateTime endDate = firstDate
              .add(const Duration(hours: 23, seconds: 59, minutes: 59));
          branchProvider.fetchManagerSalesReportGM(firstDate, endDate);
          branchProvider.fetchCurrentStockStatusGM();
          print("➡ Dashboard");
          break;

        case 1:
          print("➡ Reports");
          break;

        case 2:
          mainpro.fetchRegionsForGM();
          bmpsalero.searchQueryGM = '';
          bmpsalero.selectedRegionIdForRoute = 'all';
          bmpsalero.selectedRegionNameForRoute = 'All';
          bmpsalero.fetchRouteGM();
          print("➡ Normal & Static Screen");
          break;

        case 3:
          bmpsalero.searchQueryNew = '';
          bmpsalero.searchController.clear();
          branchController.updateSelectedSalesIndex(0);
          mainpro.fetchRegionsForGM();
          bmpsalero.getSalesExcecutiveCountGM();
          bmpsalero.getRegionWiseExcecutivesGM('ACTIVE');
          print("➡ Sales Executive Toggle");
          break;

        case 4:
          mainpro.fetchRegionsForGM();
          bmpsalero.salesManSearchQuery = '';
          bmpsalero.salesManSearchController.clear();
          bmpsalero.selectedRegionIdForSalesMan = 'all';
          bmpsalero.selectedRegionNameForSalesMan = 'All';
          bmpsalero.getSalesManCountGM();
          branchController.updateSelectedSalesmenBmIndex(0);
          bmpsalero.fetchBranchWiseSalesManGM('ACTIVE');
          print("➡ Salesmen Toggle");
          break;

        case 5:
          branchProvider.driverSearchQuery = '';
          branchProvider.driverSearchController.clear();
          mainpro.fetchRegionsForGM();
          bmpsalero.fetchRoutesByRegionGM();
          branchProvider.getDriverCountGM();
          // bmpsalero.getBranchAllNewCustomers('','');
          branchController.updateSelectedDriverBmIndex(0);
          branchProvider.getDriversForGM(statusType: "ACTIVE");
          print("➡ Driver Toggle");
          break;

        case 6:
          mainpro.fetchRegionsForGM();
          provider.selectedRegionIdForCustomerGM = 'all';
          provider.selectedRegionNameForCustomerGM = 'All';
          provider2.updateCustomerTab('Active Customers');
          provider.refreshBmViewCustomersGM('ACTIVE');
          print("➡ Customers Toggle");
          break;

        case 7:
          mainpro.fetchRegionsForGM();
          bmpsalero.fetchRoutesByRegionGMHome();
          bmpsalero.getBranchAllNewCustomersGMHome('', '');
          branchController.updateSelectedDriverBmIndex(0);
          print("➡ New Customer (Pending)");
          break;

        case 8:
          print("➡ CRM Dashboard");
          break;

        case 9:
          print("➡ Tickets Raised");
          break;

        case 10:
          print("➡ Phone Order");
          break;

        case 11:
          print("➡ Service Status Tabbar");
          break;

        case 12:
          print("➡ Location Shifted");
          break;

        case 13:
          print("➡ New Customer CRM");
          break;

        case 14:
          print("➡ Customer On Vacation");
          break;

        case 15:
          print("➡ Split Account");
          break;

        case 16:
          print("➡ Other Calls");
          break;

        case 17:
          print("➡ Existing Customers");
          break;

        case 18:
          print("➡ Pending Task");
          break;

        case 19:
          print("➡ Agent Main");
          break;

        // ---------- ACCOUNTS ----------

        case 20:
          print("➡ Accounts Dashboard start,,,,,,,,,,,,,,");
          financeProvider.resetRegionToAll();
          financeProviderM.resetTabToAll();
          DateTime day = DateTime.now();
          DateTime firstDate = DateTime(day.year, day.month, day.day);
          DateTime endDate = firstDate
              .add(const Duration(hours: 23, seconds: 59, minutes: 59));
          await financeProvider.fetchAllSalesCountAndAmounts(
            firstDate,
            endDate,
          );
          print("➡ Accounts Dashboard end,,,,,,,,,,,,,,");
          break;

        case 21:
          financeProvider.fetchRegions();
          financeProvider.getRouteDetails();
          financeProvider.fetchCashiersByJobRole();
          financeProvider.fetchJobRoles();
          financeProvider.resetRegionToAll();
          financeProvider.refreshSettlement();
          financeProvider.clearDateFilter();
          financeProviderM.resetTabToAll();
          financeProvider.fetchCashierSettlementReportFirestore(
              singleDate: null,
              regionId: "All",
              routeNo: '',
              staffJobRole: '',
              staffId: '',
              cashierId: '');
          print("➡ Settlement Report");
          break;

        case 22:
          financeProvider.fetchRegions();
          financeProvider.getRouteDetails();
          financeProvider.fetchCashiersByJobRole();
          financeProvider.fetchJobRoles();
          financeProvider.resetRegionToAll();
          financeProvider.refreshSettlement();
          financeProvider.clearDateFilter();
          financeProviderM.resetTabToAll();
          financeProvider.fetchCreditSettlementReportFirestore(
              singleDate: null,
              regionId: "All",
              routeNo: '',
              staffJobRole: '',
              staffId: '',
              cashierId: '');
          print("➡ Credit Settlement");
          break;

        case 23:
          print("➡ Corporate Customer");
          financeProvider.clearCreditCustomerDateFilter(context);
          break;

        // ---------- STORE ----------

        case 24:
          branchProvider.fetchCurrentStockStatusGM();
          print("➡ Store Current Status");
          break;

        case 25:
          mainpro.fetchRegionsForGM();
          branchProvider.fetchRoutesGM();
          print("➡ Route Store");
          break;

        case 26:
          final storeManagerWebProvider =
              Provider.of<StoreManagerWebProvider>(context, listen: false);
          storeManagerWebProvider.getAllProductsForCurrentReport();
          storeManagerWebProvider.getRegion();
          print("➡ Inventory Report");
          break;

        case 27:
          branchProvider.fetchStoreOperatorsGM();
          print("➡ Store Operator Screen");
          break;

        // ---------- REGION ADD ----------

        case 28:
          final generalProvider =
              Provider.of<GeneralProvider>(context, listen: false);
          generalProvider.initGmPriceRequests();
          print("➡ Price Request");
          break;

        case 29:
          print("➡ Add Routes Screen");
          break;

        case 30:
          print("➡ Add Region Screen");
          break;

        default:
          print("➡ Unknown Index");
          break;
      }
    } finally {
      _isProcessing = false;
    }
  }

  final List<Widget> sections = [
    const DashboardScreen_GM(),
    const ReportScreen_BM(userRole: 'General Manager'),
    NormalAndStaticGM(),
    const SalesExecutiveToggleGM(),
    SalesMenToggleGM(),
    DriverToggleGM(),
    const CustomersScreenGM(),
    const NewCustomerScreenGMHome(
      from: 'HOME',
    ),
    const DashboardScreen_CRMGM(),
    TicketsRaisedScreenCRMGM(),
    PhoneOrderScreenCRMGM(),
    const ServiceStatusTabbarGM(userPhone: "999999"),
    LocationShiftedScreenCRMGM(),
    NewCustomerScreenCRMGM(),
    CustomerOnVacationScreenCRMGM(),
    SplitAccountScreenCRMGM(),
    othercallGM(),
    existingcustomersGM(),
    pensingTaskGM(),
    const AgentMainScreen_GM(),
    const DashboardsectionGM(),
    const FinanceSettlementTabGM(),
    CreditSettlementGM(),
    CorporateCustomersScreengGM(
      staffId: "staffId" ?? '',
      jobRole: "jobRole" ?? '',
    ),
    const CurrentStatusScreenGM(),
    const BranchRouteScreenGM(),
    // InventoryReportTabGen(),
    const InventoryReportForSMWeb(isFromGm: true),
    StoreOperatorsScreenBranch(),
    const PriceRequestScreenGM(), // 28
    AddRoutesScreen(), // 29
    const AddRegionScreen(addedBy: ''), // 30
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForGM>(context);

    Widget getMainContent() {
      switch (sidebarProvider.selectedIndex) {
        case 0:
          if (sidebarProvider.showPhoneOrder == true)
            return PhoneOrderScreenCRMGM();
          if (sidebarProvider.showTotalRaisedTickets == true)
            return TicketsRaisedScreenCRMGM();
          if (sidebarProvider.showProductWiseSalesReport == true)
            return const ProductWiseSalesReportGMHome();
          if (sidebarProvider.showNewCustomer == true)
            return const NewCustomerScreenGMHome(
              from: 'HOME',
              fromBack: "gm",
            );
          if (sidebarProvider.showRouteDetail == true) return const RouteScreenGM();
          if (sidebarProvider.showServiceAgreement == true)
            return const ServiceStatusTabbarGM(
              userPhone: '9999999',
            );
          if (sidebarProvider.showMissingAdjustment == true)
            return const MissingAdjustmentAndExcessTabBarGmHome();
          if (sidebarProvider.showNewEnquiries == true)
            return const NewEnquiryScreenGM();
          return sections[0];

        case 2:
          if (sidebarProvider.showProductWiseSalesReport == true)
            return const ProductWiseSalesReportGMHome();
          if (sidebarProvider.showNewCustomer == true)
            return const NewCustomerScreenGMHome(
              from: 'HOME',
              fromBack: "gm",
            );
          if (sidebarProvider.showServiceAgreement == true)
            return const ServiceStatusTabbarGM(
              userPhone: '9999999',
            );
          if (sidebarProvider.showMissingAdjustment == true)
            return const MissingAdjustmentAndExcessTabBarGmHome();
          if (sidebarProvider.showBuildSettingsScreen == true)
            return const BuildSettingsScreenGM();
          if (sidebarProvider.showAddSalesExecutiveScreen == true)
            return const AddSalesExecutiveScreen();
          if (sidebarProvider.showAddDriverScreen == true)
            return const AddDriverScreen();
          if (sidebarProvider.showAddSalesManScreen == true)
            return const AddSalesmanScreenGM();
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
            return const AgentMainScreen_GM();
          if (sidebarProvider.showPhoneOrderCMR == true)
            return PhoneOrderScreenCRMGM();
          if (sidebarProvider.showLocationShifted == true)
            return LocationShiftedScreenCRMGM();
          if (sidebarProvider.showPendingTask == true) return pensingTaskGM();
          if (sidebarProvider.showNewCustomerCMR == true)
            return NewCustomerScreenCRMGM();
          if (sidebarProvider.showOtherCall == true) return othercallGM();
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

        case 28:
          return const PriceRequestScreenGM();

        case 30:
          return const GMProfileScreen();

        default:
          return sections[sidebarProvider.selectedIndex];
      }
    }

    return ChangeNotifierProvider<GMProfileProvider>(
      create: (context) => GMProfileProvider()..fetchProfile(context),
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SidebarForGM(),
              sizedBoxWT10,
              Expanded(child: getMainContent()),
            ],
          ),
        ),
      ),
    );
  }
}
