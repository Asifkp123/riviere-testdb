import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/homeScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/notificationScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';



import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Cashier(Web)/Views/coupon_details_for_cashier.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/sales_by_cash_for_HC.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/sales_by_cash_for_all.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_recieved_amount_all.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_recieved_amount_screen.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_sales_amount_for_head_cashiers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/store manager (Web)/views/Inventory Report/inventory_report_for_smweb.dart';
import 'Modules/store manager (Web)/views/current_status_storemanager.dart';
import 'Modules/store manager (Web)/views/edit_moq_storeweb.dart';
import 'Modules/store manager (Web)/views/minimun_order_storeweb.dart';
import 'Modules/store manager (Web)/views/route_storeweb.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'Modules/store manager (Web)/views/Inventory Transfer/inventory_transfer_home_for_smweb.dart';
import 'Modules/store manager (Web)/views/store_operators_screen.dart';
import 'Providers/MainProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb)
    await {
      Firebase.initializeApp(
          options: FirebaseOptions(
              apiKey: "AIzaSyCCwfmwK2dbwiL7jh9fsMELEUCrd0ZI3HE",
              authDomain: "riviere-a1ff4.firebaseapp.com",
              projectId: "riviere-a1ff4",
              storageBucket: "riviere-a1ff4.firebasestorage.app",
              messagingSenderId: "286707382981",
              appId: "1:286707382981:web:7298337c5f310494ffceac",
              measurementId: "G-1QNGDN12YY"))
    };
  else {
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
        ), ChangeNotifierProvider(
          create: (context) => HeadCashierController(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerWebController(),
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
        home: SalesManagerNavBarScreen(),
        // home: NavBarScreen(),
        // home:  BottomNavigation(),
        // home: BottomNavigation(),
        // home: ServiceTechnicianHomeScreen(),
        // home: SplashScreen(),
        // home: BuildingSettings(),
      ),
    );
  }
}
