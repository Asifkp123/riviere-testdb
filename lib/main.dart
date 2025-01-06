import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/crmController.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesController.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Service_Status/Service_Status_Tabbar.dart';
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


import 'Modules/Admin(web)/views/FOC RequestScreen/ApprovedFOCRequestsScreen.dart';
import 'Modules/Admin(web)/views/reportsScreen/reportsScreen.dart';
import 'Modules/Admin(web)/views/routes/floorDetailsList_widget/floorDetailsList_widget.dart';
// import 'Modules/Branch Manager (web)/Sales/Route/sales normalView.dart';
// import 'Modules/Branch Manager (web)/Sales/Sales Executives/sales Exicutive Toggle.dart';
import 'Modules/Branch Manager (web)/views/CRM/views/Phone_Orders.dart';
import 'Modules/Branch Manager (web)/views/CRM/views/Service_Status/ServiceStatus_Facility_CustomerDetails.dart';
import 'Modules/Branch Manager (web)/views/CRM/views/Service_Status/Service_Status_Facility.dart';
import 'Modules/Branch Manager (web)/views/CRM/views/Total_Raised_Tickets.dart';
// import 'Modules/Branch Manager (web)/views/Missing Adjustment/MissingPage.dart';
// import 'Modules/Branch Manager (web)/Sales/Create Routes/createRoutesScreen.dart';
// import 'Modules/Branch Manager (web)/Sales/New Customers/newCustomerScreen.dart';
//import 'Modules/Branch Manager (web)/Sales/Create Routes/createRoutesScreen.dart';
//import 'Modules/Branch Manager (web)/Sales/New Customers/newCustomerScreen.dart';
import 'Modules/Branch Manager (web)/views/newCustomer.dart';
import 'Modules/Branch Manager (web)/views/sales/Create Routes/createRoutesScreen.dart';
import 'Modules/Branch Manager (web)/views/sales/Sales Executives/sales Executive Toggle.dart';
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
import 'Modules/Branch Manager (web)/views/Missing Adjustment/Missing Excess Tab.dart';
import 'Modules/Branch Manager (web)/views/Product_wise_sales_Report.dart';
import 'Modules/Branch Manager (web)/views/Route.dart';
import 'Modules/Branch Manager (web)/views/homeScreen.dart';
import 'Modules/Branch Manager (web)/views/Missing Adjustment/service agreements.dart';
import 'Modules/Admin(web)/views/phoneOrders/phone_orders_home_for_admin.dart';
import 'Modules/Admin(web)/views/routes/building_settings_for_admin.dart';
import 'Modules/Admin(web)/views/routes/missing_adjustments_for_admin.dart';
import 'Modules/Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import 'Modules/Admin(web)/views/routes/route_home_screen_for_admin.dart';
import 'Modules/Admin(web)/views/routes/views_serviceAgreements/ServiceAgreementScreen_for_admin.dart';
import 'Modules/Admin(web)/views/routes/views_serviceAgreements/newServiceAgreements_for_admin.dart';
import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Customer Care (Web)/views/ExistingCustomer_Details.dart';
import 'Modules/Customer Care (Web)/views/activities_existingcustomer_tab_screen_for_care.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/Sales Executive/phoneOrder_Screen.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/Salesman/views/currentStatusScreen/couponBookReport.dart';
import 'Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'Modules/Salesman/views/customerScreen/views/customerDetailsScreen/phoneOrdersScreen_ForSalesman.dart';
import 'Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
import 'Modules/Salesman/views/homeScreen/views/phoneOrderScreen/service_screen_for_phone_orders.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/Service Technician/views/homeScreen/facilityInProgressServiceDetails_Screen.dart';
import 'Modules/Service Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'Modules/Service Technician/views/homeScreen/serviceTechnician_TabBar_Screen.dart';
import 'Modules/store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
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
          create: (context) => SalesController(),
        ),
        ChangeNotifierProvider(
          create: (context) => CRMController(),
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
        // home: Missingpage(),
        // home: HomeScreenForAdmin(),
        // home: MissingAdjustmentTabBar(),
        // home: (),
        // home: HomeScreenForAdmin(),
        // home: NavBarScreen(),
        // home:  BottomNavigation(),
        // home: BottomNavigation(),
        // home: ServiceTechnicianHomeScreen(),
        // home: SplashScreen(),
        // home: BuildingSettings(),
        // home: SalesByCardForCashier(),
        // home: Approvedfocrequestsscreen(),
        // home: ServiceScreenForPhoneOrders(),
        // home: PhoneOrderScreen(),
        // home: ServiceStatusTabbar(),
        // home: ServiceAgreementTabBar(),
        // home: NewCustomer(),
        // home: CreateRoutesScreen(),
        // home: ServiceAgreementTabBar(),
        // home: FacilityInProgressServiceDetailsScreen(),
        // home: ExistingCustomer_Details(),
        // home: InventoryscreenTabbar(),
        home: ServiceStatusTabbar(),
         // home: ServiceStatusCustomerDetails(),
        // home: ServiceTechnicianHomeScreen(),


      ),
    );
  }
}
