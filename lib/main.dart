import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/appbarWithblue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ExistingCustomer_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/AdvancedSearch.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/ExistingCustomer_Details.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/NewCustomer_Details.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activities_all_tab_screen_for_care.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activities_existingcustomer_tab_screen_for_care.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activity_logs_custom_tab_web_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activity_logs_ticketraised_tab_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/loginScreen_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/ExistingCustomerManager.dart';
import 'package:riviere/Modules/Driver/HomeScreen.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Sales%20Executive/splash.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/Phone%20Orders/create_phoneOrders.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/Phone%20Orders/phoneOrders_Customers.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/active_CustomerDeatails.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/CustomerDetails_salesmanSalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/CustomersSalesman_salesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/HomeScreen/SalesmanHomeScreen_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/PhoneOrderWithSearch.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/PhoneOrdersWithCreateOrderbtn.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/SalesmanWithThreeTab.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/VehicleStatus.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/phoneOrderslist.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/ActiveSalesman.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/drivers_main_screen.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/driver_phone_order.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/phone_orders.dart';
import 'package:riviere/Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/stockTranscferWithContinue2_ForStoreManager.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/StoreOperator_provider.dart';
import 'package:riviere/Modules/Store%20Operator/stockTranscferWithContinue2_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/routeHomeScreen_storeOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'dart:io' show Platform;
import 'Modules/SalesManager/views/Customers/views/Customer HomeScreen/homeScreen_Customers.dart';
import 'Modules/SalesManager/views/Routes/homeScreen/routes_homeScreen.dart';
import 'Modules/Store Manager/views/navBar_storeManager/navBar_StoreManager.dart';
import 'Modules/Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'Providers/MainProvider.dart';

void main()  async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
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
          create: (context) => Driver_provider(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreOperator_provider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          // This is the theme of your application.
          //
          // TRY THIS: Try running your application with "flutter run". You'll see
          // the application has a purple toolbar. Then, without quitting the app,
          // try changing the seedColor in the colorScheme below to Colors.green
          // and then invoke "hot reload" (save your changes or press the "hot
          // reload" button in a Flutter-supported IDE, or press "r" if you used
          // the command line to start the app).
          //
          // Notice that the counter didn't reset back to zero; the application
          // state is n+ot lost during the reload. To reset the state, use hot
          // restart instead.
          //
          // This works for code too, not just values: Most code changes can be
          // tested with just a hot reload.
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        // home: NavBarScreen_Driver(),
        home: stockTranscferWithContinue2_ForStoreOperator(),
      ),
    );
  }
}
