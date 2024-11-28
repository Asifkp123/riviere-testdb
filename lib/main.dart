import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';

import 'Providers/MainProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => HomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => HomeScreenController(),
        ),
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
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: NavBarScreen(),
      ),
    );
  }
}
