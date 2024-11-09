import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/home_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/sales_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/splash.dart';
import 'package:riviere/Modules/Sales%20Executive/stockTransferPending_Screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/floorListViewSection.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'Modules/Driver/StockTransferPendingScreen_ForDriver.dart';
import 'Modules/Driver/StockTransferScreen_ForDriver.dart';
import 'Modules/Driver/inventoryScreen_ForDriver.dart';
import 'Modules/Driver/reportsScreen_ForDriver.dart';
import 'Modules/Driver/salesDetailseScreen_ForDrivers.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'Modules/Sales Executive/Inventory_Screen.dart';
import 'Modules/Sales Executive/activity_Screen.dart';
import 'Modules/Sales Executive/corporateCustomers_Screen.dart';
import 'Modules/Sales Executive/customerDetails_Screen.dart';
import 'Modules/Sales Executive/customers_Screen.dart';
import 'Modules/Sales Executive/loginScreen.dart';
import 'Modules/Sales Executive/otpVerification_Screen.dart';
import 'Modules/Sales Executive/phoneOrder_Screen.dart';
import 'Modules/Sales Executive/reports_Screen.dart';
import 'Modules/Sales Executive/salesDetails_Screen.dart';
import 'Modules/Sales Executive/serviceAgreements_Screen.dart';
import 'Modules/Sales Executive/stockTransferApproved_Screen.dart';
import 'Modules/Sales Executive/stockTransfer_Screen.dart';
import 'Modules/Sales Executive/vehicleStatus_Screen.dart';
import 'Modules/Salesman/views/activityScreen/activityScreen.dart';
import 'Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'Modules/Salesman/views/salesScreen/salesScreen.dart';
import 'Providers/MainProvider.dart';

void main() {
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
        )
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
          // state is not lost during the reload. To reset the state, use hot
          // restart instead.
          //
          // This works for code too, not just values: Most code changes can be
          // tested with just a hot reload.
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        // home:  HomeScreen(),
        home: NavBarScreen(),
      ),
    );
  }
}

