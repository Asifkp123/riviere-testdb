import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/loginScreen_CustomerCare.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/homeScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/HomeScreen/SalesmanHomeScreen_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/Reports/ReportForSalesman_ForSalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/SalesmanWithThreeTab.dart';
import 'package:riviere/Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'dart:io' show Platform;
import 'Modules/Customer Care Manager(web)/views/homePage.dart/views/agent_overview_screen.dart';
import 'Modules/Driver/Transfer.dart';
import 'Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'Modules/SalesManager/views/Customers/views/Customer HomeScreen/homeScreen_Customers.dart';
import 'Modules/SalesManager/views/Routes/homeScreen/routes_homeScreen.dart';
import 'Modules/SalesManager/views/SalesManScreen/Views/HomeScreen/SalesmanHomeScreen_SalesManager.dart';
import 'Modules/SalesManager/views/SalesManScreen/Views/SalesmanWithThreeTab.dart';
import 'Modules/SalesManager/views/SalesManScreen/Widgets/LinearProgressIndicator.dart';

import 'Modules/SalesManager/views/homeScreen.dart/assignedToMe_Screen.dart';
import 'Modules/SalesManager/views/homeScreen.dart/home_screen.dart';
import 'Modules/SalesManager/views/homeScreen.dart/missing_excess_Adjustment_Screen.dart';
import 'Modules/SalesManager/views/homeScreen.dart/productWiseSalesReport_Screen.dart';
import 'Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'Modules/Sales Executive/splash.dart';
import 'Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'Providers/MainProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),

        // home: const SplashScreen(),
        // home: const SalesManagerNavBarScreen(),
        home:SalesManagerNavBarScreen(),
        // home: NavBarScreen(),
      ),
    );
  }
}
