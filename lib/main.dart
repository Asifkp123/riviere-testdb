import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/appbarWithblue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/ExistingCustomer_Details.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/NewCustomer_Details.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/loginScreen_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/home_page.dart';
import 'package:riviere/Modules/Driver/HomeScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/splash.dart';
import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/editMOQScreen.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'Modules/Customer Care Manager(web)/views/Pending tasks/pending_task_homeScreen.dart';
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
import 'Modules/SalesManager/views/drivers/drivers_main_screen.dart';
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
import 'Modules/SalesManager/views/Customers/views/homeScreen.dart';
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

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => MainProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerProvider(),
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CustomersHomeScreen(),
        home: DriversMainScreen(),
      ),
    );
  }
}

class SwitchDemo extends StatefulWidget {
  @override
  _SwitchDemoState createState() => _SwitchDemoState();
}

class _SwitchDemoState extends State<SwitchDemo> {
  // State of the toggle
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isSwitched = !isSwitched;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        width: 60,
        height: 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSwitched ? blue3F9D : Colors.grey,
        ),
        child: AnimatedAlign(
          duration: Duration(milliseconds: 300),
          alignment: isSwitched ? Alignment.centerRight : Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
