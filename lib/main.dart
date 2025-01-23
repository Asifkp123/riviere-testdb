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
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/serviceAgreementControllers.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/Provider/saleReportScreenController_Driver.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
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

import 'Modules/Admin(web)/views/customersScreen/cusomerScreen.dart';
import 'Modules/Branch Manager (web)/Branch Controller/branchControllers.dart';
import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Customer App/Customer Controller/CustomerApp Controller.dart';
import 'Modules/Customer App/Customer Controller/subscriberController.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Home Screen/CouponPage/CouponPageLogInApp.dart';
import 'Modules/Driver/HomeScreen.dart';
import 'Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'Modules/General Manager(Web)/Controllers/generalcontroller.dart';
import 'Modules/General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import 'Modules/Sales Executive/views/navBar/bottumNavigation_Widget.dart';
import 'Modules/General Manager(Web)/Views/Accounts/Cashier.dart';
import 'Modules/General Manager(Web)/Views/Accounts/creditsettle_general.dart';
import 'Modules/General Manager(Web)/Views/Accounts/headCashiers.dart';
import 'Modules/General Manager(Web)/Views/Accounts/routegeneralweb.dart';
import 'Modules/General Manager(Web)/Views/CRM/newCustomerScreenCRM_GM.dart';
import 'Modules/General Manager(Web)/Views/DashboardScreen/dashboardScreenMain.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/HomeScreen/serviceAgreement/serviceAgreementForGM.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/Views/homeScreen.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/Views/productWiseSalesReport.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/Views/routeScreen.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/dashboradScreenForGM.dart';
import 'Modules/General Manager(Web)/Views/Home/ExistingCustomersGM.dart';
import 'Modules/General Manager(Web)/Views/Home/PendingTask.dart';
import 'Modules/General Manager(Web)/Views/Home/ReportScreen/salesReport_GM.dart';
import 'Modules/General Manager(Web)/Views/Home/othercallGM.dart';
import 'Modules/General Manager(Web)/Views/Sales/Customer/CustomerToggle.dart';
import 'Modules/General Manager(Web)/Views/Sales/Driver GM/Driver Toggle GM.dart';
import 'Modules/General Manager(Web)/Views/Sales/New Customer/NewCustomerScreen_GM.dart';
import 'Modules/General Manager(Web)/Views/Sales/Route/floorDetailsListGM.dart';
import 'Modules/General Manager(Web)/Views/Sales/Route/routeDetailScreenForGM.dart';
import 'Modules/Head Cashier/views/DashboardScreen/views/maintananceChargeDetailScreen.dart';
import 'Modules/Head Cashier/views/DashboardScreen/widgets/TableDataForMaintenanceChargeForHeadCashier.dart';
import 'Modules/Head Cashier/views/HeadCashier Routs/finance_routes.dart';
import 'Modules/General Manager(Web)/Views/Sales/Sales Exicutive GM/Sales Executive Toggle GM.dart';
import 'Modules/General Manager(Web)/Views/Sales/SalesMen GM/SalesMen Toggle GM.dart';
import 'Modules/Sales Executive/views/navBar/bottumNavigation_Widget.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsBottle.dart';
import 'Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/Service Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'Modules/Service Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'Modules/Service Technician/views/homeScreen/salesInProgressServiceDetails_Screen.dart';
import 'Modules/Service Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'Modules/Store Operator/Route_ForStoreOperator.dart';
import 'Modules/Store Operator/views/Inventory/inventoryStoreOperator.dart';
import 'Modules/Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'Modules/Store Operator/views/routeHomeScreen/routeHomeScreen_storeOperator.dart';
import 'Modules/Store Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'Modules/Store Operator/views/stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
import 'Modules/Store Operator/views/transferLog/stockTransferApproved.dart';
import 'Modules/Store Operator/views/transferLog/stockTransterScreen.dart';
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
        ChangeNotifierProvider(
          create: (context) => ServiceArgmntController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SubscriberController(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceArgmntController(),
        ),
        ChangeNotifierProvider(
          create: (context) => GeneralController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenControllerForGM(),
        ),
        ChangeNotifierProvider(
          create: (context) => LogInController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesControllerGM(),
        ),
        ChangeNotifierProvider(
          create: (context) => SideBarControllerForGM(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceAgreementControllerGM(),
        ),
        ChangeNotifierProvider(
          create: (context) => Createphoneorderscreencontroller(),
        ),
        ChangeNotifierProvider(
          create: (context) => DriverProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => SaleReportScreenController_Driver(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.0)),
            child: child!,
          );
        },
        // title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),

        // home: BottomNavigation(),
        // home: BottomNavigation(),
        // home: NavBarScreen_Driver(),
        home: NavBarScreen(),
        // home: CouponPageLogInApp(),
      ),
    );
  }
}
