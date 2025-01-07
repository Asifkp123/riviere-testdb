import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/crmController.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesController.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/homeScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/notificationScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/inventoryScreenController.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';

import 'Modules/Admin(web)/views/reportsScreen/reportsScreen.dart';
import 'Modules/Admin(web)/views/routes/floorDetailsList_widget/floorDetailsList_widget.dart';
import 'Modules/Branch Manager (web)/views/Customer Care Manager/customer DetailsScreen.dart';
import 'Modules/Branch Manager (web)/views/Missing Adjustment/Widgets/MissingList.dart';
//import 'Modules/Branch Manager (web)/Sales/Create Routes/createRoutesScreen.dart';
//import 'Modules/Branch Manager (web)/Sales/New Customers/newCustomerScreen.dart';
import 'Modules/Branch Manager (web)/views/Store/Store Operators/Store Operators.dart';
import 'Modules/Branch Manager (web)/views/newCustomer.dart';
import 'Modules/Branch Manager (web)/views/sales/Route/normalAndStaticToggle.dart';
import 'Modules/Branch Manager (web)/views/sales/Sales Executives/sales Executive Toggle.dart';
import 'Modules/Branch Manager (web)/views/sales/Sales Men/sales MenView_Active.dart';
import 'Modules/Branch Manager (web)/views/sales/sales Report for Sales Exicutive/sales Report TabBars For Sales Exicutive.dart';
import 'Modules/Branch Manager (web)/views/serviceAgreement_tabBar.dart';
import 'Modules/Branch Manager (web)/views/serviceAgreement_with_lost.dart';
import 'Modules/Branch Manager (web)/views/serviceAgreement_with_return.dart';
import 'Modules/Branch Manager (web)/views/serviceAgreements_with_new.dart';
import 'Modules/Branch Manager (web)/views/store/inventoryReport/inventoryScreen_All.dart';
import 'Modules/Branch Manager (web)/views/store/inventoryReport/inventoryScreen_inventoryOut.dart';
import 'Modules/Branch Manager (web)/views/store/inventoryReport/inventoryScreen_inventory_In.dart';
import 'Modules/Branch Manager (web)/views/store/inventoryReport/inventoryScreen_tabBar.dart';
import 'Modules/Admin(web)/views/routes/missing_adjustments_for_admin.dart';
import 'Modules/Branch Manager (web)/Branch Controller/branchControllers.dart';
import 'Modules/Branch Manager (web)/views/Accounts/creditsettlement_branch.dart';
import 'Modules/Branch Manager (web)/views/Accounts/routescreen_branch.dart';
import 'Modules/Branch Manager (web)/views/Accounts/salesbycard_accounts.dart';
import 'Modules/Branch Manager (web)/views/Accounts/settlementreport_branch.dart';
import 'Modules/Branch Manager (web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'Modules/Branch Manager (web)/views/customer_detailsscreen.dart';
import 'Modules/Branch Manager (web)/views/Missing Adjustment/Missing Excess Tab.dart';
import 'Modules/Branch Manager (web)/views/HomeScreen/Product_wise_sales_Report.dart';
import 'Modules/Branch Manager (web)/views/HomeScreen/Route.dart';
import 'Modules/Branch Manager (web)/views/HomeScreen/homeScreen.dart';
import 'Modules/Admin(web)/views/phoneOrders/phone_orders_home_for_admin.dart';
import 'Modules/Admin(web)/views/routes/building_settings_for_admin.dart';
import 'Modules/Admin(web)/views/routes/missing_adjustments_for_admin.dart';
import 'Modules/Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import 'Modules/Admin(web)/views/routes/route_home_screen_for_admin.dart';
import 'Modules/Admin(web)/views/routes/views_serviceAgreements/ServiceAgreementScreen_for_admin.dart';
import 'Modules/Admin(web)/views/routes/views_serviceAgreements/newServiceAgreements_for_admin.dart';
import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Cashier(Web)/Views/cashier_routesearchscreen.dart';
import 'Modules/Cashier(Web)/Views/cashier_settlementreport.dart';
import 'Modules/Cashier(Web)/Views/credit_settlement_screen.dart';
import 'Modules/Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import 'Modules/Customer App/views/Customer Controller/CustomerApp Controller.dart';
import 'Modules/Customer App/views/Home Screen/View/Bottom NavigationBar.dart';
import 'Modules/Customer Care (Web)/views/ExistingCustomer_Details.dart';
import 'Modules/Customer Care (Web)/views/HomeScreen_CustomerCare.dart';
import 'Modules/Customer Care (Web)/views/active_customers_screen.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/Finance Manager(Web)/views/DashboardScreen/Views/salesByCardDetailScreen.dart';
import 'Modules/Finance Manager(Web)/views/credit_settlement.dart';
import 'Modules/Head Cashier/views/HeadCashier Routs/finance_routes.dart';
import 'Modules/Sales Executive/views/salesReportScreen/reportDashboard_Screen.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'Modules/store manager (Web)/views/currentStatusScreen/current_status_storemanager.dart';
import 'Modules/store manager (Web)/views/storeOperator/store_operators_screen.dart';
import 'Providers/MainProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    {
      Firebase.initializeApp(
          options: const FirebaseOptions(
              apiKey: "AIzaSyCCwfmwK2dbwiL7jh9fsMELEUCrd0ZI3HE",
              authDomain: "riviere-a1ff4.firebaseapp.com",
              projectId: "riviere-a1ff4",
              storageBucket: "riviere-a1ff4.firebasestorage.app",
              messagingSenderId: "286707382981",
              appId: "1:286707382981:web:7298337c5f310494ffceac",
              measurementId: "G-1QNGDN12YY"));
    }
  } else {
    Firebase.initializeApp();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => MainProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => Salesmanhomescreencontroller(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceAgreementController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SaleReportScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => PaginationScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => CustomerStatusScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => Customerdetailscreencontroller(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesExecutiveHomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesmanController_SalesManager(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesExecutiveScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => RouteProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceTechProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesManagerHomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DriverProviderForSalesManager(),
        ),
        ChangeNotifierProvider(
          create: (context) => NotificationScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => FinanceManagerController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => CashierControllers(),
        ),
        ChangeNotifierProvider(
          create: (context) => LoginScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => HeadCashierDashboardScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => HeadCashierController(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerWebController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenControllerForStoreManager(),
        ),
        ChangeNotifierProvider(
          create: (context) => InventoryScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => AdminController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenControllerForAdmin(),
        ),
        ChangeNotifierProvider(
          create: (context) => AdminWebController(),
        ),
        ChangeNotifierProvider(
          create: (context) => AdminControllerTwo(),
        ),
        ChangeNotifierProvider(
          create: (context) => HomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => BranchController(),
        ),
        ChangeNotifierProvider(
          create: (context) => InventoryControllers(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceAgreementController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenControllerForBM(),
        ),
        ChangeNotifierProvider(
          create: (context) => SideBarController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesController(),
        ),
        ChangeNotifierProvider(
          create: (context) => CRMController(),
        ),
        ChangeNotifierProvider(
          create: (context) => CustomerController(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        // home:  BottomNavigation(),
        // home: NavBarScreen(),
        // home: HomeScreenForAdmin(),
        // home: HomePage(),
        // home: TogglePage(),
        home: BottomNavigationBarForCustomerApp(),
        // home: HomeScreenForAdmin(),
        // home: SalesByCardDetailScreenBranch(),
        // home: NavBarScreen(),
        // home:  BottomNavigation(),
        // home: BottomNavigation(),
        // home: ServiceTechnicianHomeScreen(),
        // home: SplashScreen(),
        // home: BuildingSettings(),
        // home: SalesByCardForCashier(),
        // home: ServiceAgreementTabBar(),
        // home: NewCustomer(),

        // home: InventoryscreenTabbar(),
      ),
    );
  }
}
