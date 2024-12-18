import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/corporate_customers_screen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/head_cashiers_home.dart';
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
import 'package:riviere/Providers/storeManagerProvider.dart';

import 'Modules/Cashier/Views/total_sales_amount_for_cashier.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/views/DashboardScreen/Views/sales_by_card_for_FM.dart';
import 'Modules/Finance Manager(Web)/views/DashboardScreen/dashboard.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/sales_by_cash_for_HC.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/sales_by_cash_for_all.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_recieved_amount_all.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_recieved_amount_screen.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_sales_amount_for_head_cashiers.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/SalesManager/views/Customers/views/Customer HomeScreen/homeScreen_Customers.dart';
import 'Modules/SalesManager/views/SalesManScreen/Views/HomeScreen/SalesmanHomeScreen_SalesManager.dart';
import 'Modules/SalesManager/views/SalesManScreen/Views/SalesmanWithThreeTab.dart';
import 'Modules/SalesManager/views/SalesManScreen/Widgets/LinearProgressIndicator.dart';

import 'Modules/SalesManager/views/homeScreen.dart/assignedToMe_Screen.dart';
import 'Modules/SalesManager/views/homeScreen.dart/home_screen.dart';
import 'Modules/SalesManager/views/homeScreen.dart/missing_excess_Adjustment_Screen.dart';
import 'Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'Modules/Sales Executive/splash.dart';
import 'Modules/SalesManager/views/salesExecutiveScreen/Customers/Customers_salesexecutive.dart';
import 'Modules/SalesManager/views/salesExecutiveScreen/salesExecutive_screen.dart';
import 'Modules/Salesman/views/homeScreen/widgets/service_request_orderlist.dart';
import 'Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/Service Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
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
        home:  const TotalSalesAmountForCashier(),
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