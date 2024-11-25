import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/home_page.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/views/agentOverViewScreenTwo.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'Modules/Customer Care (Web)/views/active_customers_screen.dart';
import 'Modules/Customer Care (Web)/views/activities_custom_tab_care_web.dart';
import 'Modules/Customer Care (Web)/views/activity_logs_custom_tab_web_screen.dart';
import 'Modules/Customer Care (Web)/views/consumption_history_screen.dart';
import 'Modules/Customer Care (Web)/views/coupon_consumption_screen.dart';
import 'Modules/Customer Care (Web)/views/credit_history_screen.dart';
import 'Modules/Customer Care Manager(web)/views/activities_custom_tab_manager_web.dart';
import 'Modules/Driver/Transfer.dart';
import 'Modules/Driver/orderCancellation.dart';
import 'Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/salesDetailseScreen_ForDrivers.dart';
import 'Modules/Driver/views/stockTransferScreen/StockTransferPendingScreen_ForDriver.dart';
import 'Modules/Driver/views/stockTransferScreen/StockTransferScreen_ForDriver.dart';
import 'Modules/Driver/views/inventory/inventoryScreen_ForDriver.dart';
//import 'Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsScreen_ForDriver.dart';
//import 'Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/salesDetailseScreen_ForDrivers.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'Modules/Driver/TransferPreviewScreen.dart';
import 'Modules/Driver/stockTransferScreen.dart';
import 'Modules/Sales Executive/Inventory_Screen.dart';
import 'Modules/Sales Executive/activity_Screen.dart';
import 'Modules/Sales Executive/corporateCustomers_Screen.dart';
import 'Modules/Sales Executive/customerDetails_Screen.dart';
import 'Modules/Sales Executive/customers_Screen.dart';
import 'Modules/Sales Executive/loginScreen.dart';
import 'Modules/Sales Executive/otpVerification_Screen.dart';
import 'Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import 'Modules/Sales Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'Modules/Sales Executive/phoneOrder_Screen.dart';
import 'Modules/Sales Executive/views/salesReportScreen/reports_Screen.dart';
import 'Modules/Sales Executive/salesDetails_Screen.dart';
import 'Modules/Sales Executive/serviceAgreements_Screen.dart';
import 'Modules/Sales Executive/views/vehicleStatusScreen/vehicleStatus_Screen.dart';
import 'Modules/Salesman/pending_ordes_confirmation_screen.dart';
import 'Modules/Salesman/service_agreement_subscreen.dart';
import 'Modules/Salesman/service_screen.dart';
import 'Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
import 'Modules/Salesman/views/customerScreen/views/customerDetailsScreen/activityScreen_ForSalesman.dart';
import 'Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'Modules/Salesman/views/homeScreen/views/sales_details_screen.dart';
import 'Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'Modules/Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import 'Modules/Store Manager/views/Store Operators/views/storeOperatorDetail_storeManager/storeOperatorDetail_storeManager.dart';
import 'Modules/Store Manager/views/currentStatus/currentStatusScreen.dart';
import 'Modules/Store Manager/views/currentStatus/views/minimumOrderQuantityScreen.dart';
import 'Modules/Store Manager/views/Home Screen/view/routeScreen_storeManager.dart';
import 'Modules/Store Manager/views/navBar_storeOparator/navBar_StoreManager.dart';
import 'Modules/Store Manager/views/stockTransferScreen/stockTransferScreen_storeManager.dart';
// import 'Modules/Store Operator/stockTransfer3_ForStoreOperator.dart';
import 'Modules/Store Manager/views/Home Screen/route_screen.dart';
import 'Modules/Store Manager/views/Home Screen/view/Route_ForStoreManager.dart';
import 'Modules/Store Manager/views/Inventory/inventoryHome.dart';
import 'Modules/Store Manager/views/stockTransferScreen/view/StockTrandfer_StoreManager.dart';
import 'Modules/Store Manager/views/stockTransferScreen/view/stockTranscferWithContinue2_ForStoreManager.dart';
import 'Modules/Store Manager/views/stockTransferScreen/view/stockTransfer3_ForStoreManager.dart';
// import 'Modules/Store Operator/Route_ForStoreOperator.dart';
// import 'Modules/Store Operator/stockTranscferWithContinue2_ForStoreOperator.dart';
// import 'Modules/Store Operator/stockTransfer1_ForStoreOperator.dart';
// import 'Modules/Store Operator/stockTransfer3_ForStoreOperator.dart';
// import 'Modules/Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
// import 'Modules/Store Operator/views/routeHomeScreen/routeHomeScreen_storeOperator.dart';
// import 'Modules/Store Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'Modules/Store Operator/Route_ForStoreOperator.dart';
import 'Modules/Store Operator/stockTranscferWithContinue2_ForStoreOperator.dart';
import 'Modules/Store Operator/stockTransfer1_ForStoreOperator.dart';
import 'Modules/Store Operator/stockTransfer3_ForStoreOperator.dart';
import 'Modules/Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'Modules/Store Operator/views/routeHomeScreen/routeHomeScreen_storeOperator.dart';
import 'Modules/Store Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'Modules/Store Operator/views/stockTransferScreen/stockTransferApproved.dart';
import 'Modules/Store Operator/views/stockTransferScreen/stockTransferPending.dart';
import 'Modules/Store Operator/views/stockTransferScreen/stockTransterScreen.dart';
import 'Providers/MainProvider.dart';
import 'Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';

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
          create: (context) => MainProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerProvider(),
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
        home: CouponConsumptionScreen(),
        // home: RaiseTicketScreen(),
      ),
    );
  }
}
